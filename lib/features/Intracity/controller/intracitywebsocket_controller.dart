import 'dart:developer';

import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import '../model/messages_model.dart';

class IntracitywebsocketController extends GetxController {
  IO.Socket? socket;
  IntracityController intracityController = Get.put(IntracityController());
  TextEditingController chatController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    connectWebSocket();
    scrollToBottom();
  }

  void scrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void appendMessageFromBackend(Map<String, dynamic> response) {
    try {
      // Extract the relevant fields from the backend response
      String chatId = response['chat_id'];
      Map<String, dynamic> messageData = response['message'];
      log('message is $messageData');
      // Parse the message data into a Message object
      Message newMessage = Message(
        id: messageData['_id'],
        datedOf: messageData['dated_of'],
        chat: chatId,
        message: messageData['message'],
        type: messageData['type'],
        sendedAt: messageData['sended_at'] != null
            ? DateTime.parse(messageData['sended_at'])
            : null,
        recievedAt: messageData['recieved_at'],
        seenAt: messageData['seen_at'],
        from: messageData['from'],
        to: messageData['to'],
        onEntityFrom: messageData['onEntityFrom'],
        onEntityTo: messageData['onEntityTo'],
        v: messageData['__v'],
      );

      // Find if the datedOf exists in your current list
      DateTime? messageDate = DateTime.tryParse(messageData['sended_at'] ?? '');
      if (messageDate != null) {
        log('message Date is $messageDate');
        MessagesModel? existingDateGroup = intracityController.messagesResponse
            .firstWhereOrNull((element) =>
                element.datedOf?.day == messageDate.day &&
                element.datedOf?.month == messageDate.month &&
                element.datedOf?.year == messageDate.year);

        if (existingDateGroup != null) {
          // If date group already exists, append the new message to that group
          existingDateGroup.messages?.add(newMessage);
        } else {
          // If date group does not exist, create a new group
          MessagesModel newGroup = MessagesModel(
            datedOf: messageDate,
            messages: [newMessage],
          );
          intracityController.messagesResponse.add(newGroup);
        }
      }

      // Refresh the list to trigger UI updates
      intracityController.messagesResponse.refresh();
    } catch (e) {
      print('Error parsing message from backend: $e');
    }
  }

  void connectWebSocket() {
    Map<String, dynamic> headers = {
      'authorization':
          '${intracityController.homeController.authenticationController.driverModel.value.token}',
      'entity': 'driver',
    };
    socket = IO.io(
      webSocketBaseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket']) // Use WebSocket transport
          .setExtraHeaders(headers) // Add headers to the handshake
          .build(),
    );

    socket!.onConnect((_) {
      print('socket connect');
    });

    socket!.on(
      'onUserMessage',
      (data) {
        log('data coming is $data');
        appendMessageFromBackend(data[0]);
        scrollToBottom();
      },
    );

    // Listen for generic errors
    socket!.on('error', (data) {
      log('error on chat is $data');
      showGetxSnackBar('Error', 'Socket Error: $data');
    });
  }

  void emitDriverMessage(String message, String to) {
    log('pressed');

    // Emit the message to the server
    socket!.emit('emitDriverMessage', {
      "message": message,
      "type": "text",
      "to": to,
    });

    // After emitting the message, optimistically append it to the messages list
    DateTime now = DateTime.now();

    // Create a new Message object
    Message newMessage = Message(
      id: '', // Set this as an empty string since it's a local optimistic update
      datedOf: now.toIso8601String(),
      chat: '', // You can add the actual chat ID if you have it
      message: message,
      type: 'text',
      sendedAt: now,
      recievedAt: null,
      seenAt: null,
      from: '66f6c1231f050bcf9570504b', // Sender ID (driver in this case)
      to: to, // Receiver ID (passed as parameter)
      onEntityFrom: 'driver', // Define the entity that sent the message
      onEntityTo: 'user', // Define the entity that received the message
      v: 0,
    );

    // Find if there's already a message group for today
    DateTime today = DateTime(now.year, now.month, now.day);
    MessagesModel? existingDateGroup =
        intracityController.messagesResponse.firstWhereOrNull(
      (element) =>
          element.datedOf?.day == today.day &&
          element.datedOf?.month == today.month &&
          element.datedOf?.year == today.year,
    );

    if (existingDateGroup != null) {
      // If a date group for today exists, append the new message
      existingDateGroup.messages?.add(newMessage);
    } else {
      // If no date group exists for today, create a new one
      MessagesModel newGroup = MessagesModel(
        datedOf: today,
        messages: [newMessage],
      );
      intracityController.messagesResponse.add(newGroup);
    }

    // Refresh the list to reflect the changes in the UI
    intracityController.messagesResponse.refresh();
    scrollToBottom();
  }

  @override
  void onClose() {
    super.onClose();
    log('disposed');
    socket?.off('onUserMessage');
    socket?.disconnect();
  }
}
