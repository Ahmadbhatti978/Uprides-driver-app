import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LeaveOrganizationDialog extends StatelessWidget {
  final String organizationName;
  final String organizationId;

  const LeaveOrganizationDialog({
    super.key,
    required this.organizationName,
    required this.organizationId,
  });

  static void show(
      BuildContext context, String organizationName, String organizationId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding:
            const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 24),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: LeaveOrganizationDialog(
          organizationName: organizationName,
          organizationId: organizationId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Centered image
        Center(
          child: Container(
            width: 44,
            height: 44,
            decoration: ShapeDecoration(
              color: const Color(0x28DD2025),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: Icon(
              Icons.info_outline,
              color: Color.fromRGBO(221, 32, 37, 1),
              size: 24,
            ),
          ),
        ),
        const Gap(8),
        // Text
        Text(
          'Leave ${organizationName.isEmpty ? 'ABC Company and Cabs Ltd' : organizationName}?',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontFamily: 'Red Hat Display',
            fontWeight: FontWeight.w600,
          ),
        ),
        Gap(4),
        Text(
          'If you leave this organisation, you’ll no longer be part of its fleet or assigned vehicles.  \nAre you sure you want to continue?'
              .tr,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF777777),
            fontSize: 12,
            fontFamily: 'Open',
            fontVariations: [
              FontVariation('wght', 400.0),
            ],
          ),
        ),
        Gap(20),
        Column(
          spacing: 12,
          children: [
            FilledButton(
              onPressed: () async {
                if (controller.leaveOrganizationVehicleLoading.value) {
                  return;
                }
                await controller.leaveOrganizationVehicle().then((value) {
                  if (value) {
                    Get.back();
                    Get.until((route) =>
                        route.settings.name == '/HomeBottomNavigationView');
                  }
                });
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Obx(
                () => controller.leaveOrganizationVehicleLoading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Confirm'.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
              ),
            ),
            FilledButton(
              onPressed: () async {
                Get.back();
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 40),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    color: const Color(0xFF18C4B8),
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                'Cancel'.tr,
                style: TextStyle(
                  color: const Color(0xFF18C4B8),
                  fontSize: 14,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
