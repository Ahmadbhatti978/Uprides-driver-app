import 'dart:convert';
import 'dart:developer';

import 'package:bold_driver/util/utils.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../../../util/api/api_helper.dart';
import '../../home/controller/home_controller.dart';

class HelpController extends GetxController {
  final homeController = Get.find<HomeController>();
  final messageController = TextEditingController();
  final vehicleNumberController = TextEditingController();
  final vehicleColourController = TextEditingController();
  var isLoadingVehicleInfo = false.obs;
  var isLoading = false.obs;
  final messages = <Map<String, dynamic>>[
    {'text': 'How can i get th information', 'isMe': false},
    {'text': 'Forgot password', 'isMe': false},
    {'text': 'How to use Bold Application', 'isMe': false},
    {'text': 'Please call me', 'isMe': false},
  ].obs;

  void sendMessage() async {
    if (messageController.text.trim().isNotEmpty) {
      var result = await sendSupportMessage(messageController.text);
      if (result == true) {
        messages.add({'text': messageController.text, 'isMe': true});
        messageController.clear();
      }
    } else {
      showGetxSnackBar('Error', 'Enter message to send');
    }
  }

  // for sending support message
  Future<bool> sendSupportMessage(String message,
      {bool isRefresh = false}) async {
    try {
      if (homeController.authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.post(
        path: "driver/bold-support",
        head: {
          'authorization':
              'Bearer ${homeController.authenticationController.driverModel.value.token}',
          'Content-Type': 'application/json',
        },
        payload: {
          "query": message,
        },
      );
      print('send message body ===${res.body.toString()}');
      print('send message code ===${res.statusCode.toString()}');
      if (res.statusCode == 201) {
        showGetxSnackBar('Success', 'Query submitted');
        return true;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh =
            await homeController.authenticationController.refreshTokenApi();
        if (refresh) {
          return await sendSupportMessage(message, isRefresh: true);
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      log('Error logging out ${e.toString()}');
      return false;
    }
  }

  // for sos api
  Future<String> getVehicleSosInfo({bool isRefresh = false}) async {
    try {
      if (homeController.authenticationController.accessToken.value.isEmpty) {
        return 'Fail';
      }
      isLoadingVehicleInfo.value = true;
      final res = await ClientService.post(
        path: "driver/sos",
        head: {
          'authorization':
              'Bearer ${homeController.authenticationController.driverModel.value.token}',
          'Content-Type': 'application/json',
        },
        payload: {
          "vin": vehicleNumberController.text,
          "color": vehicleColourController.text,
        },
      );
      log('sos vehicle body ===${res.body.toString()}');
      log('sos vehicle code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = json.decode(res.body);
        if (decodedResponse['message'].contains('Vehicle not found')) {
          return 'not found';
        } else {
          return 'found';
        }
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh =
            await homeController.authenticationController.refreshTokenApi();
        if (refresh) {
          return await getVehicleSosInfo(isRefresh: true);
        } else {
          return 'Fail';
        }
      } else {
        return 'Fail';
      }
    } catch (e) {
      log('Error logging out ${e.toString()}');
      return 'Fail';
    } finally {
      isLoadingVehicleInfo.value = false;
    }
  }
}
