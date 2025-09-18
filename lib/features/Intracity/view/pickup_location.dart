import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PickupLocationScreen extends StatelessWidget {
  const PickupLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());
    return Scaffold(
      bottomSheet: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16.0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 5.0,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 12.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 56,
                      height: 4,
                      decoration: ShapeDecoration(
                        color: const Color(0xFFF3F3F3),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                  ),
                  const Gap(8),
                  const Text(
                    'Set your pick-up location',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 600.0),
                      ],
                    ),
                  ),
                  const Gap(2),
                  const Text(
                    'Drag the map to move the pin',
                    style: TextStyle(
                      color: Color(0xFF777777),
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                    ),
                  ),
                  const Gap(16),
                ],
              ),
            ),
            const Divider(),
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                top: 16.0,
                bottom: 25.0,
              ),
              child: Column(
                children: [
                  Obx(
                    () => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 10.0),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.place,
                          ),
                          const Gap(8),
                          Expanded(
                            child: Text(
                              controller.currentPickupAddress.value,
                              style: const TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 14,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Gap(21),
                  FilledButton(
                    onPressed: () {
                      Get.back();
                    },
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width, 53),
                    ),
                    child: const Text('Confirm'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 100.0),
        child: Stack(
          children: [
            Obx(
              () => GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: controller.currentPickupPosition.value,
                  zoom: 16.0,
                ),
                onMapCreated: controller.onMapPickupCreated,
                onCameraMove: (position) {
                  controller.updateMarkerPickoffPosition(position.target);
                },
                onCameraIdle: () async {
                  await controller.updatePickupAddress(
                      controller.currentPickupPosition.value);
                },
                // markers: {
                //   Marker(
                //     markerId: const MarkerId('pickup_marker'),
                //     position: controller.currentPickupPosition.value,
                //     draggable: true,
                //     onDragStart: (LatLng newPosition) {
                //       controller.updateMarkerPickoffPosition(newPosition);
                //       controller.pickupMapController
                //           ?.animateCamera(CameraUpdate.newLatLng(newPosition));
                //     },
                //     onDragEnd: (LatLng newPosition) {
                //       controller.updateMarkerPickoffPosition(newPosition);
                //       controller.pickupMapController
                //           ?.animateCamera(CameraUpdate.newLatLng(newPosition));
                //     },
                //   ),
                // },
              ),
            ),
            Center(
              child: SvgPicture.asset(mapPin),
            ),
            Positioned(
              left: 16,
              top: 50,
              child: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  width: 44,
                  height: 44,
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side:
                          const BorderSide(width: 1, color: Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(68),
                    ),
                  ),
                  child: SvgPicture.asset(iosbackarrow),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
