import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../utils.dart';

class ThirdPartyMapDialog extends StatelessWidget {
  final Coords origin;
  final Coords destination;

  const ThirdPartyMapDialog({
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
  Widget _buildMapButton(BuildContext context, AvailableMap map,Color? backgroundColor) {
    return InkWell(
      onTap: () => _launchMap(context, map.mapType),
      child: CircleAvatar(
        radius: 30,
        backgroundColor: backgroundColor??Colors.white,
        child: ClipOval(
          child: SvgPicture.asset(
            map.mapType==MapType.google?"assets/svg/google_map.svg":map.icon, // This is a path provided by map_launcher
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
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Stack(
              
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 30),
                
                  decoration: BoxDecoration(
                    color: Colors.white
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                
                    children: [

                      Text("Open route with".tr,style: TextStyle(
                        color: Colors.black87,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation(
                              'wght', 600.0),
                        ],
                      ),),
                
                      const SizedBox(height: 20,),
                
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (googleMap != null) _buildMapButton(context, googleMap,Color(0xffF0F3F6)),
                          if (googleMap != null) const SizedBox(height: 20),
                          const SizedBox(width: 30,),
                          _buildWazeButton(context), // Always show this
                        ],
                      ),
                    ],
                  ),
                ),
                
                Positioned(
                  top: 0,right: 0,
                  child: GestureDetector(
                    onTap: (){
                      if (Get.isDialogOpen ?? false) {
                        Get.back(); // safely closes dialog
                      }
                    },
                    child: Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(Icons.close,color: Colors.black, )),
                  )
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
