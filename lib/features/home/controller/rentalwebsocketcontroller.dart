import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/model/rental_conversation_model.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as socket_io;

class RentalWebSocketController extends GetxController {
  socket_io.Socket? socket;
  final homeController = Get.find<HomeController>();
  TextEditingController messageController = TextEditingController();
  var isOnline = false.obs;
  Rx<File?> attachmentFile = Rx<File?>(null);
  var attachmentData = Attachment().obs;
  var sendMessageLoader = false.obs;
  var attachmentUploadLoader = false.obs;
  var isReconnecting = false.obs;
  var isFileLoading = false.obs;

  @override
  void onInit() {
    log('socket is connected: ${socket != null && socket!.connected}');
    connect();
    super.onInit();
  }

  @override
  void onClose() {
    log('disconnected');
    disconnect();
    super.onClose();
  }

  void disconnect() {
    socket!.disconnect();
    socket!.off('getMessage');
    socket!.off('getOnlineStatus');
    socket!.off('userStatusUpdate');
    socket!.off('messageSeen');
  }

  void connect() {
    socket = socket_io.io(
      chatWebSocketBaseUrl,
      socket_io.OptionBuilder().setTransports(['websocket']).setExtraHeaders({
        'authorization':
            'Bearer ${homeController.authenticationController.accessToken.value}'
      }).build(),
    );

    socket!.onConnect((_) {
      print('Connected to Socket.IO server');
    });

    socket!.onReconnect((_) async {
      print('Reconnecting to Socket.IO server');
      await homeController.getOldMessages(homeController.conversationId.value,
          homeController.page.value, homeController.limit.value, 'desc', true);
    });

    socket!.onDisconnect((_) {
      print('Disconnected to Socket.IO server');
      isOnline.value = false;
      isOnline.refresh();
    });

    messageSeen({'conversation_id': homeController.conversationId.value});

    socket!.on('userStatusUpdate', (data) {
      log('data of user status online is $data');
      if (data['online'] == true) {
        isOnline.value = true;
        isOnline.refresh();
      } else {
        isOnline.value = false;
        isOnline.refresh();
      }
    });

    socket!.emitWithAck(
      "getOnlineStatus",
      homeController.conversationRecieverId.value,
      ack: (response) {
        print("User ID: ${response['user_id']}, Online: ${response['online']}");
        if (response['online'] == true) {
          isOnline.value = true;
          isOnline.refresh();
        } else {
          isOnline.value = false;
          isOnline.refresh();
        }
      },
    );

    // Listen for incoming messages
    socket!.on('getMessage', (data) {
      print('New message received: $data');
      print('New message received: ${data['attachment']}');
      messageSeen({'conversation_id': homeController.conversationId.value});
      final DateTime? parsedDate = parseDateTime(data['send_at']);

      if (parsedDate != null) {
        // Convert the parsed DateTime to local time
        final DateTime localDateTime = parsedDate.toLocal();
        print('New message received (Local Time): $localDateTime');
      } else {
        print('Failed to parse date for new message.');
      }
      final value = Result(
        conversationId: data['conversation_id'],
        text: data['text'],
        sender: data['sender'],
        receiver: data['receiver'],
        createdAt: parsedDate,
        attachment: data['attachment'] != null
            ? Attachment.fromJson(data['attachment'])
            : null,
      );
      log('length of messages before adding ${homeController.groupedRentalConversationList.length}');
      log('length of messages before adding ${homeController.rentalConversationList.value.messages!.results!.length}');
      homeController.rentalConversationList.value.messages!.results!.add(value);
      homeController.groupedRentalConversationList.clear();
      final groupedMessages = homeController.groupMessagesByDate(
          homeController.rentalConversationList.value.messages!.results ?? []);

      groupedMessages.forEach((key, value) {
        homeController.groupedRentalConversationList.addAll(value);
      });
      homeController.groupedRentalConversationList
          .sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
      homeController.groupedRentalConversationList.refresh();
      log('length of messages after sorting ${homeController.groupedRentalConversationList.length}');
      log('length of messages after sorting ${homeController.rentalConversationList.value.messages!.results!.length}');
      Future.delayed(
          Duration(milliseconds: 500), homeController.scrollToBottom);
    });
  }

  DateTime? parseDateTime(dynamic date) {
    if (date is DateTime) return date.toUtc(); // Ensure it's UTC
    if (date is String) {
      try {
        return DateTime.parse(date).toUtc(); // Parse and convert to UTC
      } catch (e) {
        log('Invalid date format: $date');
      }
    }
    return null;
  }

  void sendMessage(Map<String, dynamic> messageData) {
    sendMessageLoader.value = true;
    log('message $messageData');
    log('message ${messageData['attachment']}');
    final DateTime? parsedDate = parseDateTime(messageData['send_at']);
    final result = Result(
      conversationId: messageData['conversation_id'],
      text: messageData['text'],
      sender: messageData['sender'],
      receiver: messageData['receiver'],
      createdAt: parsedDate,
      attachment:
          messageData['attachment'] != null ? attachmentData.value : null,
    );
    homeController.rentalConversationList.value.messages!.results!.add(result);
    homeController.groupedRentalConversationList.clear();
    final groupedMessages = homeController.groupMessagesByDate(
        homeController.rentalConversationList.value.messages!.results ?? []);

    groupedMessages.forEach((key, value) {
      homeController.groupedRentalConversationList.addAll(value);
    });
    homeController.groupedRentalConversationList
        .sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
    homeController.groupedRentalConversationList.refresh();
    socket!.emit('sendMessage', messageData);
    log('message send');

    messageController.clear();
    attachmentData.value = Attachment();
    attachmentData.refresh();
    attachmentFile.value = null;
    attachmentFile.refresh();
    Future.delayed(Duration(milliseconds: 500), homeController.scrollToBottom);
    sendMessageLoader.value = false;
  }

  void messageSeen(Map<String, dynamic> messageData) {
    socket!.emitWithAck(
      'messageSeen',
      messageData,
      ack: (response) {
        log('message seen $response');
      },
    );
  }

  Future<bool> uploadAttachments({
    File? pic,
    String? apiParameter,
    Map<String, dynamic>? payload,
  }) async {
    try {
      attachmentUploadLoader.value = true;
      final singleFile = http.MultipartFile(
        apiParameter!,
        pic!.readAsBytes().asStream(),
        pic.lengthSync(),
        filename: pic.path.split('/').last,
        contentType:
            MediaType('document', pic.path.split('.').last.toLowerCase()),
      );
      final res = await ClientService.multipartPost(
        fullPath: '${chatBaseUrl}attachments/driver',
        // path: "driver-documents/upload-document",
        head: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer ${homeController.authenticationController.accessToken.value}',
        },
        singleFile: singleFile,
        payload: payload,
      );
      log('upload attachment body ===${res.body.toString()}');
      log('upload attachment code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      log('upload attachment code ===${decodedResponse['data']['attachment']}');
      if (res.statusCode == 201) {
        attachmentData.value =
            Attachment.fromJson(decodedResponse['data']['attachment']);
        attachmentData.refresh();
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in uploading attachments');
        return false;
      }
    } catch (e) {
      log('Error uploading attachments${e.toString()}');
      return false;
    } finally {
      attachmentUploadLoader.value = false;
    }
  }
}
