import 'dart:convert';
import 'dart:developer';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:bold_driver/features/authentication/model/driver_model.dart';

class AuthLocalRepo {
  static late final GetStorage storage;
  AuthenticationController authenticationController =
      Get.put(AuthenticationController());

  init() async {
    await GetStorage.init(); // Initialize GetStorage
    storage = GetStorage(); // Create an instance of GetStorage
    await getUser();
  }

  getUser() {
    final String? jsonString = storage.read<String>('driverRecord');
    log(jsonString ?? 'No Local Data');
    if (jsonString != null) {
      var decodedResponse = jsonDecode(jsonString);
      DriverModel driverModel = DriverModel.fromJson(decodedResponse);
      authenticationController.driverModel.value = driverModel;
      authenticationController.driverModel.refresh();
    }
  }

  static saveModel(DriverModel model) {
    String jsonString = jsonEncode(model.toJson());
    storage.write('driverRecord', jsonString);
  }

  static saveModelString(String model) async {
    storage.write('driverRecord', model);
  }

  removeUser() async {
    storage.erase(); // Erase all data
    storage.remove('driverRecord'); // Specifically remove driverRecord
  }
}
