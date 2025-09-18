import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils.dart';

class MapButtons extends StatelessWidget {
  final Coords origin;
  final Coords destination;

  const MapButtons({
    super.key,
    required this.origin,
    required this.destination,
  });
  Future<void> openWazeNavigation(Coords destination) async {
    final lat = destination.latitude;
    final lng = destination.longitude;
    final url = Uri.parse('https://waze.com/ul?ll=$lat,$lng&navigate=yes');

    try {
      final launched = await launchUrl(url, mode: LaunchMode.externalApplication);

      if (!launched) {
        // If failed, open store page
        final storeUrl = Platform.isAndroid
            ? 'https://play.google.com/store/apps/details?id=com.waze'
            : 'https://apps.apple.com/app/id323229106';
        await launchUrl(Uri.parse(storeUrl));
      }
    } catch (e) {
      // Handle exception, e.g., no browser, etc.
      final storeUrl = Platform.isAndroid
          ? 'https://play.google.com/store/apps/details?id=com.waze'
          : 'https://apps.apple.com/app/id323229106';
      await launchUrl(Uri.parse(storeUrl));
    }
  }
  void _handleWazeTap(BuildContext context) async {
    final maps = await MapLauncher.installedMaps;
    final wazeMap = maps.firstWhereOrNull((map) => map.mapType == MapType.waze);

    if (wazeMap != null) {
      await wazeMap.showDirections(
        destination: destination,
        origin: origin,
        destinationTitle: 'Destination',
        originTitle: 'Origin',
      );
    } else {
      final lat = destination.latitude;
      final lng = destination.longitude;
      final url = Uri.parse('https://waze.com/ul?ll=$lat,$lng&navigate=yes');

      final launched = await launchUrl(url, mode: LaunchMode.externalApplication);
      if (!launched) {
        final storeUrl = Platform.isAndroid
            ? 'https://play.google.com/store/apps/details?id=com.waze'
            : 'https://apps.apple.com/app/id323229106';
        await launchUrl(Uri.parse(storeUrl));
      }
    }
  }

  Widget _buildWazeButton(BuildContext context) {
    return InkWell(
      onTap: () => _handleWazeTap(context),
      child: CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white,
        child: ClipOval(
          child: SvgPicture.asset(
            'assets/svg/waze.svg', // OR use the path from map_launcher if you extract it
            fit: BoxFit.cover,
            width: 60,
            height: 60,
          ),
        ),
      ),
    );
  }

  void _launchMap(BuildContext context, MapType type) async {
    final availableMaps = await MapLauncher.installedMaps;

    final selectedMap = availableMaps.firstWhereOrNull(
          (map) => map.mapType == type,
    );

    if (selectedMap != null) {
      await selectedMap.showDirections(
        destination: destination,
        origin: origin,
        destinationTitle: 'Destination',
        originTitle: 'Origin',
      );
    } else {
      showSnackBar(
        Get.context!,
        '${type.name} is not installed.'.tr,
      );
    }
  }

 // Widget _buildMapButton(BuildContext context, AvailableMap map) {
  //   return InkWell(
  //     onTap: () => _launchMap(context, map.mapType),
  //     child: CircleAvatar(
  //       radius: 30,
  //       backgroundColor: Colors.white,
  //       child: SizedBox(
  //         width: 30,
  //         height: 30,
  //         child: SvgPicture.asset(map.icon,fit: BoxFit.cover,), // uses map_launcher built-in icon
  //       ),
  //     ),
  //   );
  // }
  Widget _buildMapButton(BuildContext context, AvailableMap map) {
    return InkWell(
      onTap: () => _launchMap(context, map.mapType),
      child: CircleAvatar(
        radius: 30,
        backgroundColor: Colors.white,
        child: ClipOval(
          child: SvgPicture.asset(
            map.icon, // This is a path provided by map_launcher
            fit: BoxFit.cover,
            width:map.mapType==MapType.waze? 60: 50,  // match full circle size (2 * radius)
            height: map.mapType==MapType.waze? 60: 50,
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<AvailableMap>>(
      future: MapLauncher.installedMaps,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
        }

        final maps = snapshot.data!;
        final googleMap = maps.firstWhereOrNull(
              (map) => map.mapType == MapType.google,
        );
        final wazeMap = maps.firstWhereOrNull(
              (map) => map.mapType == MapType.waze,
        );
        return Column(
          children: [
            if (googleMap != null) _buildMapButton(context, googleMap),
            if (googleMap != null) const SizedBox(height: 20),
            _buildWazeButton(context), // Always show this
          ],
        );
        return Column(
          children: [
            if (googleMap != null) _buildMapButton(context, googleMap),
            if (googleMap != null) const SizedBox(height: 20),
            if (wazeMap != null) _buildMapButton(context, wazeMap),
            if (googleMap == null)
              const Text('Google Maps not installed'),
            if (wazeMap == null)
              const Text('Waze not installed'),
          ],
        );
      },
    );
  }
}
