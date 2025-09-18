import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OrganizationDialog extends StatelessWidget {
  final String organizationName;
  final String invitationId;
  final String organizationId;

  static bool isDialogOpen = false;

  const OrganizationDialog({
    super.key,
    required this.organizationName,
    required this.invitationId,
    required this.organizationId,
  });

  static void show(BuildContext context, String organizationName,
      String invitationId, String organizationId) {
    if (isDialogOpen) {
      log('already dialog opened');
      return;
    }

    isDialogOpen = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding:
            const EdgeInsets.only(left: 16, right: 16, top: 34, bottom: 24),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: OrganizationDialog(
          organizationName: organizationName,
          invitationId: invitationId,
          organizationId: organizationId,
        ),
      ),
    ).then((value) {
      log('dialog closed');
      isDialogOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Centered image
        Image.asset(
          organizationImage, // Replace with your image asset path
          height: 66,
          width: 66,
        ),
        const Gap(16),
        // Text
        Text(
          '${organizationName.isEmpty ? 'ABC Company and Cabs Ltd' : organizationName} invite you to their fleet',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontFamily: 'Red Hat Display',
            fontWeight: FontWeight.w400,
          ),
        ),
        Gap(40),
        Column(
          children: [
            FilledButton(
              onPressed: () async {
                if (controller.acceptOrganizationLoader.value ||
                    controller.rejectOrganizationLoader.value) {
                  return;
                }
                await controller
                    .acceptOrganizationInvite(invitationId: invitationId)
                    .then((value) {
                  Get.back(closeOverlays: true);
                  controller.authenticationController
                      .getDriverInfo()
                      .then((value) {});
                });
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Obx(
                () => controller.acceptOrganizationLoader.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Accept'.tr,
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
            Gap(12),
            FilledButton(
              onPressed: () async {
                if (controller.rejectOrganizationLoader.value ||
                    controller.acceptOrganizationLoader.value) {
                  return;
                }
                await controller
                    .declineOrganizationInvite(invitationId: invitationId)
                    .then((value) {
                  Get.back();
                });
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
              child: Obx(
                () => controller.rejectOrganizationLoader.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colorx.primary,
                        ),
                      )
                    : Text(
                        'Deny'.tr,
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
            ),
          ],
        )
      ],
    );
  }
}
