import 'package:bold_driver/features/notifications/controller/notification_controller.dart';
import 'package:bold_driver/features/notifications/model/allnotifications_model.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AllNotificationView extends StatelessWidget {
  const AllNotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NotificationController>();
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 24.0,
          left: 16.0,
          right: 16.0,
        ),
        child: Obx(
          () {
            if (controller.isLoadingConversations.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (controller.groupedNotifications.isEmpty) {
              return Center(
                child: Text(
                  "No notifications available".tr,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }
            return ListView.builder(
              itemCount: controller.groupedNotifications.length,
              padding: EdgeInsets.zero,
              controller: controller.notificationScrollController,
              itemBuilder: (context, index) {
                final date =
                    controller.groupedNotifications.keys.elementAt(index);
                final notifications =
                    controller.groupedNotifications[date] ?? [];

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      date,
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    const Gap(16),
                    ...notifications.map((notification) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          notificationListTile(notification, controller),
                          if (controller.isLoadingMoreNotifications.value)
                            const Center(
                              child: CircularProgressIndicator(),
                            ),
                          const Gap(16),
                        ],
                      );
                    }),
                    Gap(20),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  GestureDetector notificationListTile(
      Datum notification, NotificationController controller) {
    final date = notification.createdAt;
    // i need only time from date
    final time = DateFormat('HH:mm a').format(date!.toLocal());
    return GestureDetector(
      onTap: () {
        controller.onNotificationTap(notification);
      },
      child: Container(
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: BorderSide(
              width: 1,
              color: const Color(0xFFEEEEEE),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(
            horizontal: 8.0,
            vertical: 10.0,
          ),
          leading: Container(
            width: 48,
            height: 48,
            decoration: ShapeDecoration(
              color: Colors.white,
              shape: OvalBorder(
                side: BorderSide(
                  width: 1,
                  color: const Color(0xFFEEEEEE),
                ),
              ),
            ),
            child: Icon(
              Icons.notifications,
              color: Colors.black,
              size: 24,
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                notification.title ??
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do ',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
              Gap(2),
              Text(
                time,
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
        ),
      ),
    );
  }
}
