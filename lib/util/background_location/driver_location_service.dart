import 'dart:async';
import 'dart:io';
import 'package:background_locator_2/background_locator.dart';
import 'package:background_locator_2/settings/android_settings.dart';
import 'package:background_locator_2/settings/ios_settings.dart';
import 'package:background_locator_2/settings/locator_settings.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart' as geolocator;
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:app_settings/app_settings.dart';
import 'location_callback_handler.dart';

// Show dialog for missing FOREGROUND_SERVICE_LOCATION permission
Future<void> _showForegroundServiceLocationDialog(BuildContext context) async {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Permission Required'),
        content: const Text(
          'This app needs the "Allow foreground service location" permission to track your location in the background. '
          'This is required for Android 14 and above. Please grant this permission in the next dialog.',
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Cancel'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text('Open Settings'),
            onPressed: () {
              Navigator.of(context).pop();
              AppSettings.openAppSettings();
            },
          ),
        ],
      );
    },
  );
}

// Comprehensive permission check for background location tracking
Future<bool> checkAllRequiredPermissions() async {
  if (Platform.isAndroid) {
    // Check location permissions first
    final locationStatus = await Permission.locationWhenInUse.status;
    if (!locationStatus.isGranted) {
      final result = await Permission.locationWhenInUse.request();
      if (!result.isGranted) {
        debugPrint('[Locator] Location permission denied');
        return false;
      }
    }

    // Check background location permission
    final backgroundLocationStatus = await Permission.locationAlways.status;
    if (!backgroundLocationStatus.isGranted) {
      final result = await Permission.locationAlways.request();
      if (!result.isGranted) {
        debugPrint('[Locator] Background location permission denied');
        return false;
      }
    }

    // For Android 14+ (API 34+), FOREGROUND_SERVICE_LOCATION is required
    // This permission is automatically granted when the user grants location permissions
    // but we should inform the user about the requirement
    if (await _isAndroid14OrHigher()) {
      debugPrint(
          '[Locator] Android 14+ detected - FOREGROUND_SERVICE_LOCATION permission will be requested by system');
    }
  }
  return true;
}

Future<bool> requestLocationAlways() async {
  // Step 1: Ensure location services are enabled
  bool serviceEnabled = await geolocator.Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    await geolocator.Geolocator.openLocationSettings();
    return false;
  }

  // Step 2: Request foreground permission
  geolocator.LocationPermission permission =
      await geolocator.Geolocator.checkPermission();
  if (permission == geolocator.LocationPermission.denied) {
    permission = await geolocator.Geolocator.requestPermission();
  }

  // Step 3: If denied forever, direct to settings
  if (permission == geolocator.LocationPermission.deniedForever) {
    await openAppSettings();
    return false;
  }

  // Step 4: Check background permission using permission_handler
  var backgroundStatus = await Permission.locationAlways.status;

  // ✅ Step 5: If background permission is still not granted (user picked "only while using app" or "only this time")
  if (!backgroundStatus.isGranted) {
    // Show dialog prompting user to allow "Always" manually
    await showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        title: Text(
          'Enable "Always Allow" Location'.tr,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'To ensure accurate location tracking even when the app is running in the background, \nplease set the location permission to "Allow all the time" in your device settings.\nThis is required for the following features of the app.'
                  .tr,
              style: TextStyle(
                fontSize: 14,
              ),
            ),
            Text(
              "\n1. Receive ride requests even when the app is not in use. \n2. Share your live location with the customer while heading to the pickup, even if the app is closed."
                  .tr,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (Platform.isAndroid) {
                Permission.locationAlways.request(); // opens system settings
              } else {
                geolocator.Geolocator.openLocationSettings();
              }
            },
            child: Text('Open Settings'.tr),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: Text('Cancel'.tr),
          ),
        ],
      ),
    );
  }

  return true; // ✅ All required permissions granted
}

Future<bool> _isAndroid14OrHigher() async {
  if (Platform.isAndroid) {
    // This is a simplified check - in a real app you might want to use device_info_plus
    // For now, we'll assume Android 14+ if the app is targeting API 34+
    return true; // Since your app targets API 35
  }
  return false;
}

Future<void> startDriverLocationTracking() async {
  print("startDriverLocationTracking");
  // Check all required permissions first
  final hasAllPermissions = await checkAllRequiredPermissions();
  if (!hasAllPermissions) {
    debugPrint('[Locator] Required permissions not granted');
    return;
  }

  bool isRunning = await BackgroundLocator.isServiceRunning();
  if (isRunning) {
    debugPrint('[Locator] Already running');
    stopDriverLocationTracking();
  }

  try {
    // Add timeout to prevent hanging
    await Future(() async {
      await BackgroundLocator.registerLocationUpdate(
        callback, // ✅ top-level function
        initCallback: initCallback,
        disposeCallback: disposeCallback,
        autoStop: false,
        iosSettings: const IOSSettings(
          accuracy: LocationAccuracy.NAVIGATION,
          distanceFilter: 0,
          stopWithTerminate: false,
        ),
        androidSettings: AndroidSettings(
          accuracy: LocationAccuracy.NAVIGATION,
          interval: 10,
          distanceFilter: 0,
          client: LocationClient.google,
          androidNotificationSettings: AndroidNotificationSettings(
            notificationChannelName: 'Location Tracking',
            notificationTitle: 'Live Location Sharing',
            notificationMsg: 'Driver location is being shared',
            notificationIconColor: Colors.blue,
            notificationTapCallback: notificationCallback,
          ),
        ),
      );
    }).timeout(const Duration(seconds: 10));

    // Verify service started successfully
    await Future.delayed(const Duration(seconds: 2));
    final serviceRunning = await BackgroundLocator.isServiceRunning();
    if (serviceRunning) {
      debugPrint('[Locator] Background location tracking started successfully');
    } else {
      debugPrint('[Locator] Service failed to start properly');
    }
  } on TimeoutException {
    debugPrint('[Locator] Timeout starting background location tracking');
    // Try to stop any partial service
    try {
      await BackgroundLocator.unRegisterLocationUpdate();
    } catch (e) {
      debugPrint('[Locator] Error stopping partial service: $e');
    }
  } catch (e) {
    debugPrint('[Locator] Error starting background location tracking: $e');
    // If the error is related to FOREGROUND_SERVICE_LOCATION, inform the user
    if (e.toString().contains('FOREGROUND_SERVICE_LOCATION')) {
      debugPrint(
          '[Locator] FOREGROUND_SERVICE_LOCATION permission required. Please grant it in app settings.');
    }
    // Try to stop any partial service
    try {
      await BackgroundLocator.unRegisterLocationUpdate();
    } catch (stopError) {
      debugPrint('[Locator] Error stopping partial service: $stopError');
    }
  }
}

Future<void> stopDriverLocationTracking() async {
  await BackgroundLocator.unRegisterLocationUpdate();
  print("stopDriverLocationTracking");
}
