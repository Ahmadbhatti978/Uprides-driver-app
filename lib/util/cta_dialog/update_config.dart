import 'dart:io';
import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/features/splash/view/get_started.dart';
import 'package:bold_driver/util/cta_dialog/update_view.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../features/authentication/view/new_getstarted.dart';
import '../../features/splash/model/splash_settings_model.dart';
import 'update_dialog.dart'; // Your dialog file

Future<void> checkAppUpdate({
  required bool isDriver,
  required Settings settings,
}) async {
  PackageInfo packageInfo = await PackageInfo.fromPlatform();
  String currentVersion = packageInfo.version;
  bool isAndroid = Platform.isAndroid;

  // Select version & force update flag
  String? targetVersion;
  bool? forceUpdate;

  if (isDriver) {
    if (isAndroid) {
      targetVersion = settings.driverAndroidAppVersion;
      forceUpdate = settings.driverAndroidForceUpdate;
    } else {
      targetVersion = settings.driverIosAppVersion;
      forceUpdate = settings.driverIosForceUpdate;
    }
  } else {
    if (isAndroid) {
      targetVersion = settings.customerAndroidAppVersion;
      forceUpdate = settings.customerAndroidForceUpdate;
    } else {
      targetVersion = settings.customerIosAppVersion;
      forceUpdate = settings.customerIosForceUpdate;
    }
  }

  if (targetVersion == null) return;

  bool isOutdated = isVersionLower(currentVersion, targetVersion);

  print("isForceUpdate: $forceUpdate");
  print("isOutdated: $isOutdated");
  print("targetVersion: $targetVersion");
  print("currentVersion: $currentVersion");
  print("isAppUnderMaintenanceDriver: ${settings.isAppUnderMaintenanceDriver}");

  // If outdated or force update
  if (isOutdated) {
    if (kDebugMode) {
      // _checkMaintenance(settings);
      // return;
    }

    // bool isForceUpdate = true;
    bool isForceUpdate = forceUpdate ?? false;
    UpdateDialog.show(
        isForceUpdate: isForceUpdate,
        title: isForceUpdate ? "App Update Required!" : 'App Update Available',
        description: isForceUpdate
            ? 'To continue using the app, you need to install the latest version. Want to skip this step next time? Turn on auto-updates in your settings.'
            : 'A newer version ($targetVersion) is ready with improvements and bug fixes. Update now for the best experience.',
        onUpdate: () {
          if (Get.isDialogOpen ?? false) {
            Get.back(); // closes the top-most route (dialog/snackbar/bottomsheet)
          }
          Get.delete<SplashController>();
          Get.offAll(() => GetStarted());

          final url = isAndroid ? playStoreLink : appStoreLink;
          _openStore(url);
        },
        onLater: () {
          if (!isForceUpdate) {
            if (Get.isDialogOpen ?? false) {
              Get.back();
            }
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _checkMaintenance(settings);
            });
          }
        });
  } else {
    // If app is up-to-date → check maintenance
    _checkMaintenance(settings);
  }
}

void _checkMaintenance(Settings settings) {
  if (settings.isAppUnderMaintenanceDriver ?? false) {
    // You can also check maintenanceScheduledUntil here if needed
    Get.offAll(
      () => UpdateView(
          scheduledUntil: settings.maintenanceScheduledUntilDriver ?? ""),
    );
  }
}

bool isVersionLower(String current, String target) {
  List<int> currentParts =
      current.split('.').map((e) => int.tryParse(e) ?? 0).toList();
  List<int> targetParts =
      target.split('.').map((e) => int.tryParse(e) ?? 0).toList();

  int maxLength = currentParts.length > targetParts.length
      ? currentParts.length
      : targetParts.length;

  for (int i = 0; i < maxLength; i++) {
    int cur = i < currentParts.length ? currentParts[i] : 0;
    int tar = i < targetParts.length ? targetParts[i] : 0;

    if (cur < tar) return true; // Current is behind
    if (cur > tar) return false; // Current is ahead
  }
  return false; // They are equal
}

void _openStore(String url) {
  launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}
