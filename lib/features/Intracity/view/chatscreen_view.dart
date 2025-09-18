import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/features/Intracity/controller/intracitywebsocket_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../util/image_assets.dart';

class ChatScreenView extends StatelessWidget {
  const ChatScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final intraCityController = Get.put(IntracityController());
    final intraCityWebController = Get.put(IntracitywebsocketController());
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
              // Navigator.pop(context);
            },
            child: const Image(
              image: AssetImage(appBarBackArrow),
            ),
          ),
        ),
        title: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Obx(
            () => Row(
              children: [
                const Stack(
                  children: [
                    CircleAvatar(
                      backgroundColor: Color.fromRGBO(204, 204, 204, 1),
                      foregroundColor: Colors.white,
                      child: Icon(Icons.person),
                    ),
                    Positioned(
                      bottom: 0.0,
                      right: 0.0,
                      child: Icon(Icons.circle, color: Colors.green, size: 12),
                    ),
                  ],
                ),
                const Gap(8),
                Text(
                  intraCityController
                          .initiateChatResponse.value.chat!.user!.fullName ??
                      'Livia Bergson',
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
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(
              () {
                // Ensure the list is scrolled to the bottom after data is added
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (intraCityWebController.scrollController.hasClients) {
                    intraCityWebController.scrollController.animateTo(
                      intraCityWebController
                          .scrollController.position.maxScrollExtent,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  }
                });
                return ListView.builder(
                  controller: intraCityWebController.scrollController,
                  padding: const EdgeInsets.all(8.0),
                  itemCount: intraCityController.messagesResponse.length,
                  itemBuilder: (context, dateIndex) {
                    String formatDate(DateTime date) {
                      final now = DateTime.now();
                      if (date.year == now.year &&
                          date.month == now.month &&
                          date.day == now.day) {
                        return 'Today';
                      } else {
                        return DateFormat('MMMM dd').format(date);
                      }
                    }

                    // Format the time in HH:mm format
                    String formatTime(DateTime dateTime) {
                      return DateFormat('HH:mm').format(dateTime);
                    }

                    final dateGroup =
                        intraCityController.messagesResponse[dateIndex];
                    final date = dateGroup.datedOf;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Date Header
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6.0,
                                vertical: 2.0,
                              ),
                              height: 16,
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4)),
                              ),
                              child: Text(
                                formatDate(date!), // Format the date header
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
                        ),

                        // Message Bubbles for this date group
                        Column(
                          children: List.generate(
                            dateGroup.messages!.length,
                            (messageIndex) {
                              final message = dateGroup.messages![messageIndex];
                              final sendedAt = message.sendedAt;
                              return ChatBubble(
                                message: message.message ?? '',
                                time: formatTime(sendedAt!),
                                isSender: message.onEntityFrom ==
                                    'driver', // Example condition
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          const ChatInputField(),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final bool isSender;
  final String message;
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

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
        child: Column(
          crossAxisAlignment:
              isSender ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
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
              child: Text(
                message,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 500.0),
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
    final intracitywebsocketController =
        Get.put(IntracitywebsocketController());
    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: intracitywebsocketController.chatController,
                decoration: InputDecoration(
                  hintText: "Ok",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
              ),
            ),
            const Gap(5),
            GestureDetector(
              onTap: () {
                FocusScope.of(context).unfocus();
                intracitywebsocketController.emitDriverMessage(
                    intracitywebsocketController.chatController.text,
                    intracitywebsocketController.intracityController
                        .initiateChatResponse.value.chat!.user!.id!);
                intracitywebsocketController.scrollToBottom();
                intracitywebsocketController.chatController.clear();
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
