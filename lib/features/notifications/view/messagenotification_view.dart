import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/notifications/controller/notification_controller.dart';
import 'package:bold_driver/features/notifications/model/allconversations_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MessagenotificationView extends StatelessWidget {
  const MessagenotificationView({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotificationController>();
    final homeController = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 20.0,
          left: 16.0,
          right: 16.0,
        ),
        child: Obx(
          () {
            if (controller.groupedMessages.isEmpty) {
              return Center(
                child: Text(
                  "No conversations available".tr,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }
            return ListView.builder(
              itemCount: controller.groupedMessages.length,
              itemBuilder: (context, index) {
                String getInitials(String? fullName) {
                  if (fullName == null || fullName.trim().isEmpty) return "";

                  List<String> names = fullName.trim().split(" ");
                  if (names.length == 1) {
                    return names[0][0].toUpperCase();
                  }
                  return "${names[0][0]}${names.last[0]}".toUpperCase();
                }

                String formatDate(String dateStr) {
                  try {
                    DateTime date = DateTime.parse(dateStr);
                    DateTime now = DateTime.now();
                    DateTime yesterday = now.subtract(Duration(days: 1));

                    if (date.year == yesterday.year &&
                        date.month == yesterday.month &&
                        date.day == yesterday.day) {
                      return "Yesterday".tr;
                    }

                    return DateFormat("dd MMMM, yyyy").format(date);
                  } catch (e) {
                    return dateStr;
                  }
                }

                String formatTime(DateTime dateTime) {
                  return DateFormat('hh:mma').format(dateTime.toLocal());
                }

                String dateKey =
                    controller.groupedMessages.keys.toList()[index];
                List<Result> messages = controller.groupedMessages[dateKey]!;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        formatDate(dateKey),
                        style: TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 14,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      Gap(16),
                      ...messages.map(
                        (msg) => GestureDetector(
                          onTap: () async {
                            log('id is ${msg.lastMessage!.conversationId}');
                            homeController.conversationName.value =
                                msg.user?.fullName ?? 'No Username';
                            homeController.conversationId.value =
                                msg.lastMessage!.conversationId!;
                            homeController.conversationRecieverPic.value =
                                msg.user?.profilePic ?? '';
                            homeController.conversationRecieverId.value =
                                msg.members!.firstWhere((id) =>
                                    id !=
                                    homeController.authenticationController
                                        .newDriverModel.value.id);
                            await homeController.getOldMessages(
                                msg.lastMessage!.conversationId!,
                                homeController.page.value,
                                homeController.limit.value,
                                'desc',
                                true);
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.only(
                                left: 9.0,
                                right: 14.0,
                                top: 10.0,
                                bottom: 10.0,
                              ),
                              leading: CircleAvatar(
                                backgroundColor:
                                    (msg.user?.profilePic != null &&
                                            msg.user!.profilePic!.isNotEmpty)
                                        ? Colors.transparent
                                        : Color(0xff18C4B8),
                                child: (msg.user?.profilePic != null &&
                                        msg.user!.profilePic!.isNotEmpty)
                                    ? ClipOval(
                                        child: Image.network(
                                          msg.user!.profilePic!,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: double.infinity,
                                        ),
                                      )
                                    : Text(
                                        getInitials(
                                            msg.user?.fullName ?? 'N U'),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                              title: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          msg.lastMessage!.text ??
                                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do ',
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (msg.unreadCount != null &&
                                          msg.unreadCount!.containsKey(
                                              controller
                                                  .authenticationController
                                                  .newDriverModel
                                                  .value
                                                  .id) &&
                                          msg.unreadCount![controller
                                                  .authenticationController
                                                  .newDriverModel
                                                  .value
                                                  .id]! >
                                              0)
                                        Container(
                                          padding: EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: Color(0xff18C4B8),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Text(
                                            msg.unreadCount![controller
                                                    .authenticationController
                                                    .newDriverModel
                                                    .value
                                                    .id]!
                                                .toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  Gap(4),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        msg.user?.fullName ?? 'No Username',
                                        style: TextStyle(
                                          color: Color(0xFF666666),
                                          fontSize: 14,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 400.0),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        formatTime(msg.lastMessage!.createdAt!),
                                        style: TextStyle(
                                          color: Color(0xFF666666),
                                          fontSize: 14,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 400.0),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
