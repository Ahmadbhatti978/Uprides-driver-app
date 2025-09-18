import 'dart:convert';
import 'dart:developer';

import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/home/view/organization_dialog.dart';
import 'package:bold_driver/features/notifications/model/allconversations_model.dart';
import 'package:bold_driver/features/notifications/model/allnotifications_model.dart'
    as notification_model;
import 'package:bold_driver/features/notifications/model/allnotifications_model.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class NotificationController extends GetxController {
  AuthenticationController authenticationController =
      Get.find<AuthenticationController>();
  Rx<AllConversationsModel> allConversations = AllConversationsModel().obs;
  RxMap<String, List<Result>> groupedMessages = RxMap<String, List<Result>>();
  RxBool isLoadingConversations = false.obs;
  RxBool isLoadingMoreNotifications = false.obs;
  RxInt currentPage = 1.obs;
  Rx<notification_model.NotificationModel> allNotifications =
      notification_model.NotificationModel().obs;
  RxMap<String, List<notification_model.Datum>> groupedNotifications =
      RxMap<String, List<notification_model.Datum>>();
  ScrollController notificationScrollController = ScrollController();

  @override
  void onInit() {
    getAllConversations();
    getAllNotifications();
    notificationScrollController.addListener(_scrollListener);
    super.onInit();
  }

  @override
  void onClose() {
    notificationScrollController.removeListener(_scrollListener);
    notificationScrollController.dispose();
    super.onClose();
  }

  void _scrollListener() {
    if (notificationScrollController.position.pixels ==
        notificationScrollController.position.maxScrollExtent) {
      log('scrolled to the bottom');
      if (allNotifications.value.hasNextPage ?? false) {
        currentPage.value++;
        loadMoreNotifications(currentPage.value);
      }
    }
  }

  Future<bool> loadMoreNotifications(int page) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }

      isLoadingMoreNotifications.value = true;

      final res = await ClientService.get(
        fullPath:
            '${notificationBaseUrl}notifications/fetch?page=$page&limit=10',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );

      var decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        allNotifications.value =
            notification_model.NotificationModel.fromJson(decodedResponse);
        allNotifications.refresh();
        // group by date base and add to a list
        final data = allNotifications.value.data;
        if (data != null) {
          // its replacing the existing data we need to add to the existing data
          groupedNotifications.value = {
            ...groupedNotifications,
            ...groupAndSortNotificationsByDate(data),
          };
          groupedNotifications.refresh();
        }
        return true;
      } else if (res.statusCode == 440 || res.statusCode == 401) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else {
        final message = decodedResponse['message'] ??
            'Something went wrong in getting all notifications';
        showSnackBar(Get.context!, message);
        return false;
      }
    } catch (e) {
      log('Error getting more notifications: ${e.toString()}');
      return false;
    } finally {
      isLoadingMoreNotifications.value = false;
    }
  }

  Future<bool> getAllNotifications() async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isLoadingConversations.value = true;

      final res = await ClientService.get(
        fullPath: '${notificationBaseUrl}notifications/fetch?page=1&limit=10',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );

      log('get all notifications body: ${res.body}');
      log('get all notifications status: ${res.statusCode}');

      var decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        allNotifications.value =
            notification_model.NotificationModel.fromJson(decodedResponse);
        allNotifications.refresh();
        // group by date base and add to a list
        final data = allNotifications.value.data;
        if (data != null) {
          groupedNotifications.value = groupAndSortNotificationsByDate(data);
          groupedNotifications.refresh();
        }
        return true;
      } else if (res.statusCode == 440 || res.statusCode == 401) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else {
        final message = decodedResponse['message'] ??
            'Something went wrong in getting all conversations';
        log('Error: $message');
        showSnackBar(Get.context!, message);
        return false;
      }
    } catch (e) {
      log('Error getting all notifications: ${e.toString()}');
      return false;
    } finally {
      isLoadingConversations.value = false;
    }
  }

  Map<String, List<notification_model.Datum>> groupAndSortNotificationsByDate(
      List<notification_model.Datum> notifications) {
    Map<String, List<notification_model.Datum>> groupedNotifications = {};

    for (var notification in notifications) {
      if (notification.createdAt != null) {
        String dateKey =
            DateFormat('dd MMMM, yyyy').format(notification.createdAt!);

        if (!groupedNotifications.containsKey(dateKey)) {
          groupedNotifications[dateKey] = [];
        }

        groupedNotifications[dateKey]!.add(notification);
      }
    }

    // Sort notifications within each date group (latest first)
    groupedNotifications.forEach((key, notifications) {
      notifications.sort((a, b) => b.createdAt!.compareTo(a.createdAt!));
    });

    return groupedNotifications;
  }

  Future<bool> getAllConversations() async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isLoadingConversations.value = true;

      final res = await ClientService.get(
        fullPath: '${chatBaseUrl}conversations/driver',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );

      log('get all conversations body: ${res.body}');
      log('get all conversations status: ${res.statusCode}');

      var decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        final data = decodedResponse['data'];
        if (data != null) {
          allConversations.value = AllConversationsModel.fromJson(data);
          allConversations.refresh();

          groupedMessages.value = groupAndSortMessagesByDate(
              allConversations.value.conversations?.results ?? []);
          groupedMessages.refresh();

          log('grouped messages length: ${groupedMessages.length}');
          return true;
        } else {
          log('Error: No data in response');
          showSnackBar(Get.context!, 'No conversations data received');
          return false;
        }
      } else if (res.statusCode == 440 || res.statusCode == 401) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else {
        final message = decodedResponse['message'] ??
            'Something went wrong in getting all conversations';
        log('Error: $message');
        showSnackBar(Get.context!, message);
        return false;
      }
    } catch (e) {
      log('Error getting all conversations: ${e.toString()}');
      return false;
    } finally {
      isLoadingConversations.value = false;
    }
  }

  Map<String, List<Result>> groupAndSortMessagesByDate(List<Result> messages) {
    Map<String, List<Result>> groupedMessages = {};

    for (var message in messages) {
      if (message.lastMessage?.createdAt != null) {
        // Format the date as 'yyyy-MM-dd' to group messages by date
        String dateKey =
            DateFormat('yyyy-MM-dd').format(message.lastMessage!.createdAt!);

        // If the date key doesn't exist, create a new list
        if (!groupedMessages.containsKey(dateKey)) {
          groupedMessages[dateKey] = [];
        }

        // Add the message to the respective date group
        groupedMessages[dateKey]!.add(message);
      }
    }

    // Sort messages within each date group (latest first)
    groupedMessages.forEach((key, messages) {
      messages.sort((a, b) =>
          b.lastMessage!.createdAt!.compareTo(a.lastMessage!.createdAt!));
    });

    // Sort date keys in descending order (latest date first)
    var sortedKeys = groupedMessages.keys.toList()
      ..sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));

    // Create a new sorted map
    Map<String, List<Result>> sortedGroupedMessages = {};
    for (var key in sortedKeys) {
      sortedGroupedMessages[key] = groupedMessages[key]!;
    }

    return sortedGroupedMessages;
  }

  void onNotificationTap(Datum notification) {
    log('pressed');
    if (notification.content != null) {
      // if content is a json object
      if (json.decode(notification.content!) is Map<String, dynamic>) {
        final data = json.decode(notification.content!);
        log('data: $data');
        if (data['type'] == 'INVITATION_REQUEST') {
          if (authenticationController.newDriverModel.value.organizationId !=
              null) {
            log('already in an organization');
            return;
          }
          OrganizationDialog.show(
              Get.context!,
              data['payload']['organization_name'],
              data['payload']['invitation_id'],
              data['payload']['organization_id']);
        }
      }
    }
  }
}
