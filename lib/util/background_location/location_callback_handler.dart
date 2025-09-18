// location_callback_handler.dart
import 'dart:convert';
import 'package:background_locator_2/background_locator.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:background_locator_2/location_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/home/controller/home_controller.dart';
import '../api/api_helper.dart';

DateTime? _lastApiCall;

@pragma('vm:entry-point')
void initCallback(Map<String, dynamic> params) {
  debugPrint('[Locator] initCallback with params: $params');
}

@pragma('vm:entry-point')
void disposeCallback() {
  debugPrint('[Locator] disposeCallback');
}

@pragma('vm:entry-point')
Future<void> callback(LocationDto locationDto) async {
  debugPrint('[Locator] Location update: ${locationDto.toString()}');
  final box = GetStorage();
  final timeout = box.read('timeoutInterval');
  int interval=timeout??10;
  print("timeoutInterval: $timeout");
  print("interval: $interval");

  final now = DateTime.now();
  if (_lastApiCall == null || now.difference(_lastApiCall!).inSeconds >= interval) {

    try {


      final prefs = await SharedPreferences.getInstance();
      final accessToken = prefs.getString('accessToken');
      final rideId = prefs.getString('rideId')??'';
      final payload = rideId.isNotEmpty
          ? {
        "ride_id": rideId,
        "longitude": locationDto.longitude,
        "latitude": locationDto.latitude,
        "location_timestamp":
        (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
        "location_unique_id": "0",
      }
          : {
        "longitude": locationDto.longitude,
        "latitude": locationDto.latitude,
        "location_timestamp":
        (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
        "location_unique_id": "0",
      };

      debugPrint('[Locator] Location sent in $interval sec: ${payload.toString()}');


      final res = await ClientService.put(
        path: "drivers/update-location",
        head: {
          "Authorization":
          "Bearer $accessToken",
          "Content-Type": "application/json",
        },
        payload: payload,
      );


      if (res.statusCode == 200) {

        debugPrint('[Locator] Location sent: 200');
      }else{
        debugPrint('[Locator] Location sent: ${res.statusCode}');
      }
      debugPrint('[Locator] Location sent: ${locationDto.toString()}');
    } catch (e) {
      debugPrint('[Locator] Error sending location: $e');
    }

    _lastApiCall = now;
  }
}

@pragma('vm:entry-point')
void notificationCallback() {
  debugPrint('[Locator] Notification tapped');
}
