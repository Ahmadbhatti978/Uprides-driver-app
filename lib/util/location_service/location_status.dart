enum LocationPermissionStatus {
  granted,
  denied,
}

class LocationStatus {
  final LocationPermissionStatus permissionStatus;
  final bool serviceEnabled;

  LocationStatus({required this.permissionStatus, required this.serviceEnabled});
}
