import 'dart:convert';
import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/organization_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

class NotificationService extends GetxController {
  //initialising firebase message plugin
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  //initialising firebase message plugin
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  //function to initialise flutter local notification plugin to show notifications for android when app is active
  void initLocalNotifications(
      BuildContext context, RemoteMessage message) async {
    var androidInitializationSettings =
        const AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    var initializationSetting = InitializationSettings(
        android: androidInitializationSettings,
        iOS: initializationSettingsDarwin);

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSetting,
      onDidReceiveNotificationResponse: (payload) {
        // handle interaction when app is active for android
        handleMessage(message);
      },
    );
  }

  void firebaseInit() {
    print('init hit');
    FirebaseMessaging.onMessage.listen((message) async {
      RemoteNotification? notification = message.notification;
      // _flutterLocalNotificationsPlugin.cancelAll();
      log("notifications title:${notification!.title}");
      log("notifications body:${notification.body ?? 'Empty'}");
      log('data:${message.data.toString() ?? 'Empty'}');

      initLocalNotifications(Get.context!, message);

      showNotification(Get.context!, message);
      if (message.data['payload'] != null) {
        var decodedPayload = json.decode(message.data['payload']);
        log('decoded notification is $decodedPayload');
        var decodedResponse = json.decode(decodedPayload);

        if (decodedResponse['type'] == 'INVITATION_REQUEST') {
          final controller = Get.isRegistered<HomeController>()
              ? Get.find<HomeController>()
              : Get.put(HomeController());

          if (controller.authenticationController.newDriverModel.value
                  .organizationId !=
              null) {
            return;
          }

          OrganizationDialog.show(
              Get.context!,
              decodedResponse['payload']['organization_name'],
              decodedResponse['payload']['invitation_id'],
              decodedResponse['payload']['organization_id']);
        } else if (decodedResponse['type'] == 'DRIVER_VEHICLE_ASSIGNMENT' ||
            decodedResponse['type'] == 'DRIVER_FLEET_LEFT' ||
            decodedResponse['type'] == 'DRIVER_STATUS_UPDATE') {
          try {
            debugPrint('✅ new notification type ===${decodedResponse['type']}');
            final controller = Get.find<HomeController>();
            await controller.authenticationController.getDriverInfo();
            await controller.getDriverCache();
          } on Exception catch (e) {}
        } else {
          try {
            String? rideId = decodedResponse['payload']['ride_id'];
            // ride id need to check payload
            // ride id compare with activeTripId
            // if not equal show ride request

            if (rideId != null) {
              final controller = Get.find<HomeController>();

              if (rideId != controller.activeTripId.value) {
                print("show with Notification");
                controller.showRideRequest(rideId);
              } else {
                print("show with Notification: Missed");
              }
            }
          } on Exception catch (e) {}
          //log('decoded ride is ${decodedResponse['payload']['ride_id']}');
        }
      }
    });
  }

  void requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      if (kDebugMode) {
        print('user granted permission');
      }
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      if (kDebugMode) {
        print('user granted provisional permission');
      }
    } else {
      //appsetting.AppSettings.openNotificationSettings();
      if (kDebugMode) {
        print('user denied permission');
      }
    }
  }

  // function to show visible notification when app is active
  Future<void> showNotification(
      BuildContext context, RemoteMessage message) async {
    AndroidNotificationChannel channel = AndroidNotificationChannel(
      message.notification!.android!.channelId.toString(),
      message.notification!.android!.channelId.toString(),
      importance: Importance.max,
      showBadge: true,
      playSound: true,
    );

    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      channel.id.toString(),
      channel.name.toString(),
      channelDescription: 'your channel description',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      ticker: 'ticker',
      sound: channel.sound,
    );

    const DarwinNotificationDetails darwinNotificationDetails =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      threadIdentifier: 'bolddriver',
    );

    NotificationDetails notificationDetails = NotificationDetails(
        android: androidNotificationDetails, iOS: darwinNotificationDetails);

    Future.delayed(Duration.zero, () {
      _flutterLocalNotificationsPlugin.show(
        0,
        message.notification!.title.toString(),
        message.notification!.body.toString(),
        notificationDetails,
      );
    });
  }

  //handle tap on notification when app is in background or terminated
  Future<void> setupInteractMessage() async {
    // when app is terminated
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    if (initialMessage != null) {
      handleMessage(initialMessage);
    }

    //when app ins background
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      handleMessage(event);
    });
  }

  static void handleMessage(RemoteMessage message) async {
    try {
      if (message.data['payload'] != null) {
        // First level decode (string to Map)
        final outerPayload = json.decode(message.data['payload']);

        log('Outer Payload: $outerPayload');

        // Now decode the nested payload string
        final innerPayload = json.decode(outerPayload);

        final controller = Get.find<HomeController>();

        if (innerPayload['type'] == 'RECEIVE_MESSAGE') {
          controller.conversationName.value =
              innerPayload['payload']['full_name'] ?? '';
          controller.conversationRecieverPic.value =
              innerPayload['payload']['profile_pic'] ?? '';
          controller.conversationId.value =
              innerPayload['payload']['conversation_id'] ?? '';
          controller.conversationRecieverId.value =
              innerPayload['payload']['sender'] ?? '';

          await controller.getOldMessages(
            innerPayload['payload']['conversation_id'],
            controller.page.value,
            controller.limit.value,
            'desc',
            true,
          );
        } else if (innerPayload['type'] == 'INVITATION_REQUEST') {
          final controller = Get.isRegistered<HomeController>()
              ? Get.find<HomeController>()
              : Get.put(HomeController());

          if (controller.authenticationController.newDriverModel.value
                  .organizationId !=
              null) {
            return;
          }

          OrganizationDialog.show(
              Get.context!,
              innerPayload['payload']['organization_name'],
              innerPayload['payload']['invitation_id'],
              innerPayload['payload']['organization_id']);
        } else if (innerPayload['type'] == 'DRIVER_VEHICLE_ASSIGNMENT' ||
            innerPayload['type'] == 'DRIVER_FLEET_LEFT' ||
            innerPayload['type'] == 'DRIVER_STATUS_UPDATE') {
          try {
            debugPrint('✅ new notification type ===${innerPayload['type']}');
            final controller = Get.find<HomeController>();
            await controller.authenticationController.getDriverInfo();
            await controller.getDriverCache();
          } on Exception catch (e) {}
        } else {
          try {
            final controller = Get.isRegistered<HomeController>()
                ? Get.find<HomeController>()
                : null;

            if (controller != null) {
              String? rideId = innerPayload['payload']['ride_id'] ?? "";

              if (rideId != null && rideId.isNotEmpty) {
                if (rideId != controller.activeTripId.value) {
                  print("show with Notification");
                  controller.showRideRequest(rideId);
                } else {
                  print("show with Notification: Missed");
                }
              }
            } else {
              final controller = Get.put(HomeController());
              String? rideId = innerPayload['payload']['ride_id'] ?? "";

              if (rideId != null && rideId.isNotEmpty) {
                if (rideId != controller.activeTripId.value) {
                  print("show with Notification");
                  controller.showRideRequest(rideId);
                } else {
                  print("show with Notification: Missed");
                }
              }
              print("HomeController not found");
            }
          } on Exception catch (e) {}
          log('clicked on function');
          // await controller.tripStatusApi(
          //     rideId: innerPayload['payload']['ride_id']);
        }
      }
    } catch (e, stacktrace) {
      log('Error while handling message: $e');
      log('Stacktrace: $stacktrace');
    }
  }

  Future forgroundMessage() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }
}
