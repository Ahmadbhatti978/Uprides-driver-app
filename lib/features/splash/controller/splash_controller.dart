import 'dart:async';
import 'dart:developer';

import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/controller/persona_controller.dart';
import 'package:bold_driver/features/authentication/view/new_getstarted.dart';
import 'package:bold_driver/features/authentication/view/persona_failure_view.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashController extends GetxController {
  final box = GetStorage();
  var searchQuery = ''.obs;
  var searchStart = false.obs;
  var authController = Get.find<AuthenticationController>();
  var languageSelect = Locale('en', 'US').obs;
  var languageList = [
    {'languageName': 'English', 'locale': Locale('en', 'US')},
    {'languageName': 'Português', 'locale': Locale('pt', 'PT')},
    // {'languageName': 'Español', 'locale': Locale('es', 'ES')},
    // {'languageName': 'Italiano', 'locale': Locale('it', 'IT')},
    // {'languageName': 'Deutsch', 'locale': Locale('de', 'DE')},
    // {'languageName': 'Français', 'locale': Locale('fr', 'FR')},
  ];

  @override
  void onInit() {
    Future.delayed(
      Duration.zero,
      () async {
        // TODO: API to check if user killed the app in between persona verification, we need to resume persona
        Locale deviceLocale = Get.deviceLocale ?? const Locale('en', 'US');
        var langData = box.read('lang');

        if (langData is Map &&
            langData['languageCode'] != null &&
            langData['countryCode'] != null) {
          languageSelect.value = Locale(
            langData['languageCode'] as String,
            langData['countryCode'] as String,
          );
        } else {
          languageSelect.value = deviceLocale;
        }

        languageSelect.refresh();
        log('language in cache == ${languageSelect.value}');
        Get.updateLocale(languageSelect.value);

        if (box.read('accessToken') != null) {
          log(':white_check_mark: Access token in cache == ${box.read('accessToken')}');
          authController.accessToken.value = box.read('accessToken');
          authController.accessToken.refresh();
          final infoSuccess = await authController.getDriverInfo();
          if (infoSuccess) {
            // Start all calls in parallel
            if (usePersona) {
              final results = await Future.wait([
                authController.getDriverSettingsApi(),
              ]);
              final settingsSuccess = results[0] as bool;
              if (settingsSuccess) {
                authController.startDriverInfoPolling();
                // Navigation handled by polling
              } else {
                if (!settingsSuccess) {
                  log(':x: Failed to get driver settings');
                }
              }
            } else {
              final results = await Future.wait([
                authController.getDriverDocuments(),
                authController.getDriverSettingsApi(),
              ]);
              final documentsSuccess = results[0] as bool;
              final settingsSuccess = results[1] as bool;
              if (settingsSuccess && documentsSuccess) {
                authController.startDriverInfoPolling();
                // Navigation handled by polling
              } else {
                if (!settingsSuccess) {
                  log(':x: Failed to get driver settings');
                }
                if (!documentsSuccess) {
                  log(':x: Failed to get driver documents');
                }
              }
            }
          } else {
            log(':x: Failed to get driver info');
          }
        } else if (box.read('authToken') != null) {
          log('authToken available ${box.read('authToken')}');
          authController.checkAuthTokenAndRedirect(box.read('authToken') ?? '');
        } else {

          Get.offAll(() => const NewGetstarted());
        }
        FlutterNativeSplash.remove();
      },
    );
    super.onInit();
  }

  void saveLanguage(Locale language) {
    box.write('lang', {
      'languageCode': language.languageCode,
      'countryCode': language.countryCode
    });
    searchQuery.value = '';
    Get.offAll(() => const NewGetstarted());
  }
}
