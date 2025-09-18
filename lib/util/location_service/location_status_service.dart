import 'dart:async';
import 'package:bold_driver/util/location_service/location_status.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:geolocator/geolocator.dart';

class LocationStatusService {
  final _controller = StreamController<LocationStatus>.broadcast();

  LocationStatusService() {
    _startMonitoring();
  }

  Stream<LocationStatus> get statusStream => _controller.stream;

  void _startMonitoring() async {
    // Emit initial state
    _emitCurrentStatus();

    // Monitor permission & service changes
    Timer.periodic(Duration(seconds: 2), (_) async {
      _emitCurrentStatus();
    });

    // Optional: listen to real-time service changes from geolocator
    Geolocator.getServiceStatusStream().listen((status) {
      _emitCurrentStatus();
    });
  }

  Future<void> _emitCurrentStatus() async {
    final permission = await Permission.locationWhenInUse.status;
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();

    final permissionStatus = permission.isGranted
        ? LocationPermissionStatus.granted
        : LocationPermissionStatus.denied;

    _controller.add(LocationStatus(
      permissionStatus: permissionStatus,
      serviceEnabled: serviceEnabled,
    ));
  }

  void dispose() {
    _controller.close();
  }
}
