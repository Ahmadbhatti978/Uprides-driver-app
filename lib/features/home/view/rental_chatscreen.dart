import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:bold_driver/features/home/controller/rentalwebsocketcontroller.dart';
import 'package:bold_driver/features/home/model/rental_conversation_model.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class RentalChatScreen extends StatelessWidget {
  const RentalChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RentalWebSocketController());
    String getInitials(String? fullName) {
      if (fullName == null || fullName.trim().isEmpty) return '';
      List<String> names =
          fullName.trim().split(' ').where((e) => e.isNotEmpty).toList();
      if (names.isEmpty) return '';
      if (names.length == 1) return names[0][0].toUpperCase();
      return (names[0][0] + names[1][0]).toUpperCase();
    }

    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        log('driver id is ${controller.homeController.authenticationController.newDriverModel.value.id}');
        Future.delayed(Duration(milliseconds: 500),
            controller.homeController.scrollToBottom);
      },
    );
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Image(
              image: AssetImage(appBarBackArrowTrans),
            ),
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color.fromRGBO(204, 204, 204, 1),
                    foregroundColor: Colors.white,
                    child: controller.homeController.conversationRecieverPic
                            .value.isEmpty
                        ? Text(
                            getInitials(controller
                                .homeController.conversationName.value),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: CachedNetworkImage(
                              imageUrl: controller
                                  .homeController.conversationRecieverPic.value,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Center(
                                child: Text(
                                  getInitials(controller
                                      .homeController.conversationName.value),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Center(
                                child: Text(
                                  getInitials(controller
                                      .homeController.conversationName.value),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                  ),
                  Obx(
                    () => Positioned(
                      bottom: 0.0,
                      right: 0.0,
                      child: Icon(Icons.circle,
                          color: controller.isOnline.value
                              ? Colors.green
                              : Colors.grey,
                          size: 12),
                    ),
                  ),
                ],
              ),
              const Gap(8),
              Text(
                controller.homeController.conversationName.value,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 700.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () => controller
                      .homeController.groupedRentalConversationList.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Container(
                          //   padding: EdgeInsets.symmetric(
                          //       horizontal: 16, vertical: 12),
                          //   decoration: ShapeDecoration(
                          //     color: const Color.fromRGBO(244, 176, 0, 0.12),
                          //     shape: RoundedRectangleBorder(
                          //         borderRadius: BorderRadius.circular(8)),
                          //   ),
                          //   child: Text(
                          //     'Note that your conversation is accessible to the BOLD app team. ',
                          //     style: TextStyle(
                          //       color: Colors.black,
                          //       fontSize: 14,
                          //       fontFamily: 'Red Hat Display',
                          //       fontVariations: [
                          //         FontVariation('wght', 400.0),
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          Gap(28),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            decoration: ShapeDecoration(
                              color: const Color.fromRGBO(244, 176, 0, 0.12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: Text(
                              'This conversation is visible to the Uprides support team.'
                                  .tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                            ),
                          ),
                          Gap(30),
                          Text(
                            'rental_name_text'.trParams({
                              'name': controller.homeController.conversationName
                                      .value.isNotEmpty
                                  ? controller
                                      .homeController.conversationName.value
                                  : 'Uprides',
                            }),
                            style: TextStyle(
                              color: const Color(0xFF777777),
                              fontSize: 12,
                              fontFamily: 'Red Hat Display',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                          ),
                          Gap(16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.max,
                            spacing: 12,
                            children: [
                              suggestedBubbles(
                                  controller, 'I\'m at the pickup point'.tr),
                              suggestedBubbles(
                                  controller, 'I tried calling you'.tr),
                              // suggestedBubbles(controller, 'I am here'),
                            ],
                          ),
                          Gap(9),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.max,
                            spacing: 12,
                            children: [
                              suggestedBubbles(controller,
                                  'I may need to cancel if delayed'.tr),
                              // suggestedBubbles(controller, 'Please call me'),
                              // suggestedBubbles(controller, 'I saw you'),
                            ],
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller:
                          controller.homeController.listingScrollController,
                      padding: const EdgeInsets.all(8.0),
                      itemCount: controller.homeController
                              .groupedRentalConversationList.length +
                          1,
                      itemBuilder: (context, index) {
                        if (index == 0 &&
                            controller
                                .homeController.isLoadingOldMessages.value) {
                          return Center(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        // Adjust index when accessing messages
                        final adjustedIndex = index -
                            (controller
                                    .homeController.isLoadingOldMessages.value
                                ? 1
                                : 0);

                        if (adjustedIndex < 0 ||
                            adjustedIndex >=
                                controller.homeController
                                    .groupedRentalConversationList.length) {
                          return SizedBox
                              .shrink(); // Prevents out-of-range error
                        }
                        final message = controller.homeController
                            .groupedRentalConversationList[adjustedIndex];

                        bool showDate = index == 0 ||
                            DateFormat('yyyy-MM-dd')
                                    .format(message.createdAt!) !=
                                DateFormat('yyyy-MM-dd').format(controller
                                    .homeController
                                    .groupedRentalConversationList[index - 1]
                                    .createdAt!);
                        String formatDate(DateTime date) {
                          final now = DateTime.now();
                          if (date.year == now.year &&
                              date.month == now.month &&
                              date.day == now.day) {
                            return 'Today'.tr;
                          } else {
                            return DateFormat('MMMM dd').format(date);
                          }
                        }

                        String formatTime(DateTime dateTime) {
                          return DateFormat('HH:mm').format(dateTime);
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (showDate)
                              Center(
                                child: Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 8.0),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6.0, vertical: 2.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    formatDate(message.createdAt!),
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 500.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ChatBubble(
                              message: message,
                              time: formatTime(message.createdAt!),
                              isSender: message.sender ==
                                  controller
                                      .homeController
                                      .authenticationController
                                      .newDriverModel
                                      .value
                                      .id,
                            ),
                          ],
                        );
                      },
                    ),
            ),
          ),
          ChatInputField(),
        ],
      ),
    );
  }

  GestureDetector suggestedBubbles(
      RentalWebSocketController controller, String text) {
    return GestureDetector(
      onTap: () {
        log('text is $text');
        if (controller.sendMessageLoader.value ||
            controller.attachmentUploadLoader.value) {
        } else {
          log('TIME IS ${DateTime.now().toIso8601String()}');
          controller.sendMessage({
            "conversation_id": controller.homeController.conversationId.value,
            "text": text,
            "sender": controller.homeController.authenticationController
                .newDriverModel.value.id,
            "receiver": controller.homeController.conversationRecieverId.value,
            "send_at": DateTime.now().toIso8601String(),
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: ShapeDecoration(
          color: const Color(0x2818C4B8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: Text(
          text.isEmpty ? 'How can i get the information' : text,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontFamily: 'Red Hat Display',
            fontVariations: [
              FontVariation('wght', 500.0),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> open(
    final String fileUrl, RentalWebSocketController rentalController) async {
  // Prevent multiple simultaneous downloads
  if (rentalController.isFileLoading.value == true) {
    debugPrint('ALREADY OPENING');
    return;
  }

  rentalController.isFileLoading.value = true;

  File? localFile;
  IOSink? fileSink;
  StreamSubscription? downloadSubscription;

  try {
    final Directory tempDir = Directory.systemTemp;
    final String tempPath = tempDir.path;
    final String fileName = fileUrl.split('/').last.isNotEmpty
        ? fileUrl.split('/').last
        : 'downloaded_file';
    final String localFilePath = '$tempPath/$fileName';
    localFile = File(localFilePath);
    fileSink = localFile.openWrite();

    final http.Request request = http.Request('GET', Uri.parse(fileUrl));
    final http.StreamedResponse response = await http.Client().send(request);

    log('Downloading $fileUrl to $localFilePath');

    if (response.statusCode == 200) {
      final Completer<void> completer = Completer<void>();
      downloadSubscription = response.stream.listen(
        (final List<int> chunk) {
          fileSink?.add(chunk);
        },
        onDone: () async {
          log('Download stream finished.');
          await fileSink?.flush();
          await fileSink?.close();
          fileSink = null;
          if (!completer.isCompleted) completer.complete();
        },
        onError: (final e) async {
          log('Download stream error: $e');
          await fileSink?.close();
          fileSink = null;
          if (!completer.isCompleted) completer.completeError(e);
        },
        cancelOnError: true,
      );

      await completer.future;
      downloadSubscription = null;

      log('File saved successfully: $localFilePath');

      final OpenResult result = await OpenFile.open(localFilePath);

      if (result.type == ResultType.done) {
        showSnackBar(Get.context!, 'File opened successfully.');
        // Future.delayed(const Duration(seconds: 3), () {
        //   showSnackBar(Get.context!, 'Ready to download again.');
        // });
      } else if (result.type == ResultType.noAppToOpen) {
        throw Exception('No application found to open this file type.');
      } else {
        throw Exception(
            'Could not open file: ${result.message} (Code: ${result.type})');
      }
    } else {
      await fileSink.close();
      fileSink = null;
      throw Exception('Download failed: Status code ${response.statusCode}');
    }
  } catch (e) {
    log('Error during process: $e');
    await fileSink?.close();
    fileSink = null;
    showSnackBar(Get.context!, 'Error: $e');
  } finally {
    rentalController.isFileLoading.value = false;
    await downloadSubscription?.cancel();
  }
}

class ChatBubble extends StatelessWidget {
  final bool isSender;
  final Result message;
  final String time;
  final bool showTranslate;
  final String? translateText;

  const ChatBubble({
    super.key,
    required this.isSender,
    required this.message,
    required this.time,
    this.showTranslate = false,
    this.translateText,
  });

  bool isImage(String url) {
    return url.endsWith(".png") ||
        url.endsWith(".jpg") ||
        url.endsWith(".jpeg") ||
        url.endsWith(".gif") ||
        url.endsWith(".webp") ||
        url.endsWith("bmp");
  }

  bool isPDF(String url) {
    return url.endsWith(".pdf");
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RentalWebSocketController>();
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          crossAxisAlignment:
              isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: Get.width / 2),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: isSender
                      ? const Color.fromRGBO(210, 237, 235, 1)
                      : Colors.white,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (message.attachment != null)
                      GestureDetector(
                        onTap: () {
                          debugPrint('pressed');
                          open(
                              message.attachment?.attachment ?? '', controller);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            width: 150,
                            height: 120,
                            child: isImage(message.attachment!.attachment ?? '')
                                ? Image.network(
                                    message.attachment!.attachment ?? '',
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                    height: double.infinity,
                                  )
                                : isPDF(message.attachment!.attachment ?? '')
                                    ? Container(
                                        alignment: Alignment.center,
                                        child: SfPdfViewer.network(
                                            message.attachment!.attachment ??
                                                ''),
                                      )
                                    : Container(
                                        color: Colors.grey[300],
                                        alignment: Alignment.center,
                                        child: Text("Unsupported file"),
                                      ),
                          ),
                        ),
                      ),
                    if (message.attachment != null) Gap(10),
                    Text(
                      message.text ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                      softWrap: true,
                    ),
                  ],
                ),
              ),
            ),
            if (showTranslate && translateText != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton.icon(
                    icon: const Icon(Icons.g_translate, size: 14),
                    label: Text(
                      translateText!,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF777777),
                        color: Color(0xFF777777),
                        fontSize: 10,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    onPressed: () {},
                  ),
                  Text(
                    time,
                    style: const TextStyle(fontSize: 10),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class ChatInputField extends StatelessWidget {
  const ChatInputField({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RentalWebSocketController());
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Obx(
                () => TextField(
                  // onTapOutside: (event) {
                  //   FocusScope.of(context).unfocus();
                  // },
                  readOnly:
                      controller.attachmentFile.value == null ? false : true,
                  controller: controller.messageController,
                  decoration: InputDecoration(
                    suffixIcon: controller.attachmentFile.value != null
                        ? Padding(
                            padding: const EdgeInsets.only(right: 10.0),
                            child: GestureDetector(
                              onTap: () async {
                                if (controller.attachmentUploadLoader.value ||
                                    controller.sendMessageLoader.value) {
                                } else {
                                  controller.attachmentFile.value = null;
                                  controller.attachmentFile.refresh();
                                  controller.messageController.clear();
                                }
                              },
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: Transform.rotate(
                                      angle: 0.8,
                                      child: Icon(
                                        Icons.attach_file,
                                        color: Color(0xff777777),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Container(
                                      padding: EdgeInsets.all(4),
                                      decoration: ShapeDecoration(
                                        shape: CircleBorder(),
                                        color: Colors.black,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        size: 8,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : GestureDetector(
                            onTap: () async {
                              if (controller.attachmentUploadLoader.value ||
                                  controller.sendMessageLoader.value) {
                              } else {
                                controller.attachmentFile.value =
                                    await dialogImageOption(Get.context!,
                                        allowedExtensions: [
                                      'pdf',
                                    ]);
                                controller.messageController.text = controller
                                    .attachmentFile.value!.path
                                    .split('/')
                                    .last;
                                controller.attachmentFile.refresh();
                              }
                            },
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: Transform.rotate(
                                angle: 0.8,
                                child: Icon(
                                  Icons.attach_file,
                                  color: Color(0xff777777),
                                ),
                              ),
                            ),
                          ),
                    hintText: "Ok",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () async {
                if (controller.sendMessageLoader.value ||
                    controller.attachmentUploadLoader.value) {
                } else if (controller.messageController.text.isEmpty) {
                  showSnackBar(Get.context!, 'Please enter a message');
                } else {
                  if (controller.attachmentFile.value != null) {
                    await controller.uploadAttachments(
                      pic: controller.attachmentFile.value,
                      apiParameter: 'attachment',
                      payload: {
                        'conversation_id':
                            controller.homeController.conversationId.value,
                        'attachment_type': 'DOCUMENT',
                      },
                    ).then(
                      (value) {
                        controller.sendMessage({
                          "conversation_id":
                              controller.homeController.conversationId.value,
                          "text": controller.attachmentFile.value!.path
                              .split('/')
                              .last,
                          "attachment": controller.attachmentData.value.id,
                          "sender": controller.homeController
                              .authenticationController.newDriverModel.value.id,
                          "receiver": controller
                              .homeController.conversationRecieverId.value,
                          "send_at": DateTime.now().toUtc().toIso8601String(),
                        });
                      },
                    );
                  } else {
                    log('TIME IS ${DateTime.now().toIso8601String()}');
                    controller.sendMessage({
                      "conversation_id":
                          controller.homeController.conversationId.value,
                      "text": controller.messageController.text,
                      "sender": controller.homeController
                          .authenticationController.newDriverModel.value.id,
                      "receiver": controller
                          .homeController.conversationRecieverId.value,
                      "send_at": DateTime.now().toUtc().toIso8601String(),
                    });
                  }
                }
              },
              child: const CircleAvatar(
                backgroundColor:
                    Color.fromRGBO(24, 196, 184, 1), // Set your green color
                child: Icon(
                  Icons.send,
                  color: Colors.white, // Icon color
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
