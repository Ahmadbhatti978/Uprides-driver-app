import 'dart:async';
import 'dart:io' show Platform;
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import 'location_banner.dart';
import 'location_status.dart';
import 'location_status_service.dart';

class LocationBannerWrapper extends StatefulWidget {
  final Widget child;

  const LocationBannerWrapper({super.key, required this.child});

  @override
  State<LocationBannerWrapper> createState() => _LocationBannerWrapperState();
}

class _LocationBannerWrapperState extends State<LocationBannerWrapper> {
  final locationService =
      LocationStatusService(); // Create once (e.g., via provider)

  // bool _showBanner = false;
  // StreamSubscription<ServiceStatus>? _serviceStatusSub;
  // Timer? _permissionCheckTimer;
  // bool serviceEnabled = false;
  // bool isLocationPermissionGranted = false;
  // @override
  // void initState() {
  //   super.initState();
  //   Future.delayed(Duration.zero, () async {
  //     await _handleLocationPermissions();
  //     _startMonitoring();
  //   });
  // }
  //
  // Future<void> _handleLocationPermissions() async {
  //   try {
  //     debugPrint("_handleLocationPermissions");
  //
  //     debugPrint("About to request locationWhenInUse");
  //     final status = await Geolocator.requestPermission();
  //     debugPrint("Requested locationWhenInUse: $status");
  //
  //     if (status == LocationPermission.denied||status == LocationPermission.deniedForever) {
  //       await Future.delayed(const Duration(seconds: 1));
  //       final alwaysStatus = await  Geolocator.requestPermission();
  //       debugPrint("Requested locationAlways: $alwaysStatus");
  //     }
  //
  //     await _updateBannerStatus();
  //   } catch (e, stack) {
  //     debugPrint("Error in _handleLocationPermissions: $e");
  //     debugPrint("Stack: $stack");
  //   }
  // }
  //
  // void _startMonitoring() async {
  //   await _updateBannerStatus();
  //
  //   _serviceStatusSub = Geolocator.getServiceStatusStream().listen((status) {
  //     debugPrint("ServiceStatus changed: $status");
  //     _updateBannerStatus();
  //   });
  //   _permissionCheckTimer = Timer.periodic(const Duration(seconds: 3), (_) {
  //     debugPrint("3 seconds time to check permission");
  //     _updateBannerStatus();
  //   });
  // }
  //
  // Future<void> _updateBannerStatus() async {
  //   final permissionStatus = await Geolocator.checkPermission();
  //   final permissionGranted = permissionStatus == LocationPermission.always||permissionStatus == LocationPermission.whileInUse;
  //
  //   // bool serviceEnabled = false;
  //
  //   try {
  //     serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   } catch (e) {
  //     debugPrint('Error checking location services: $e');
  //   }
  //
  //   final shouldShow = !permissionGranted || !serviceEnabled;
  //
  //   debugPrint(
  //     'Location status - permission: $permissionStatus, granted: $permissionGranted, service: $serviceEnabled, showBanner: $shouldShow',
  //   );
  //   setState(() {
  //     _showBanner = shouldShow;
  //     isLocationPermissionGranted=permissionGranted;
  //   });
  //   // if (_showBanner != shouldShow || isLocationPermissionGranted != permissionGranted) {
  //   //   // setState(() {
  //   //   //   _showBanner = shouldShow;
  //   //   //   isLocationPermissionGranted=permissionGranted;
  //   //   // });
  //   // }else{
  //   //   setState(() {
  //   //     _showBanner = shouldShow;
  //   //     isLocationPermissionGranted=permissionGranted;
  //   //   });
  //   // }
  // }
  // void openSystemLocationSettings() {
  //   if (Platform.isAndroid) {
  //     if (!isLocationPermissionGranted) {
  //       // Redirect to app settings to grant location permission
  //       AppSettings.openAppSettings();
  //     } else if (!serviceEnabled) {
  //       // Permission is granted, but location service is off
  //       AppSettings.openAppSettings(type: AppSettingsType.location);
  //     } else {
  //       // Fallback: open app settings
  //       AppSettings.openAppSettings();
  //     }
  //   } else if (Platform.isIOS) {
  //     // iOS: can only open app settings
  //     AppSettings.openAppSettings();
  //   }
  // }

  // @override
  // void dispose() {
  //   _serviceStatusSub?.cancel();
  //   _permissionCheckTimer?.cancel();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        StreamBuilder<LocationStatus>(
          stream: locationService.statusStream,
          builder: (context, snapshot) {
            final status = snapshot.data;

            if (status == null) {
              return const SizedBox(); // Loading or waiting
            }

            if (status.permissionStatus == LocationPermissionStatus.denied) {
              return LocationBanner(
                message: 'Location permission is denied. Please grant it.'.tr,
                openSystemLocationSettings: () {
                  Geolocator.openAppSettings();
                  //AppSettings.openAppSettings();
                },
              );
            }

            if (!status.serviceEnabled) {
              return LocationBanner(
                message: 'Location services are disabled. Please enable it.',
                openSystemLocationSettings: () {
                  Geolocator.openLocationSettings();
                  // AppSettings.openAppSettings(type: AppSettingsType.location);
                },
              );
            }

            return const SizedBox(); // All good, don't show any banner
          },
        )
      ],
    );
  }
}
