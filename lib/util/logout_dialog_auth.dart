import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../features/authentication/controller/authentication_controller.dart';

class LogoutDialogAuth extends StatelessWidget {
  const LogoutDialogAuth({super.key});

  static void show(
    BuildContext context,
  ) {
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
        content: LogoutDialogAuth(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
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
          'Leave sign-up?'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontFamily: 'Red Hat Display',
            fontVariations: [
              FontVariation('wght', 600.0),
            ],
          ),
        ),
        Gap(4),
        Text(
          'Going back now will sign you out and you’ll have to start over.'.tr,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF777777),
            fontSize: 14,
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
              onPressed: () {
                Get.back();
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                'Stay'.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 500.0),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                authController.storageBox.remove('authToken');
                authController.storageBox.remove('onCameraScreen');
                authController.storageBox.remove('imageUploaded');
                authController.storageBox.remove('TVDE_DRIVER_CERTIFICATE');
                authController.storageBox.remove('DRIVING_LICENSE_FRONT');
                authController.storageBox.remove('DRIVING_LICENSE_BACK');
                authController.storageBox.remove('PROOF_OF_IDENTITY_FRONT');
                authController.storageBox.remove('PROOF_OF_IDENTITY_BACK');
                authController.storageBox.remove('CRIMINAL_RECORD');
                authController.logOutWithTokenExpire();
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
                'Sign out'.tr,
                style: TextStyle(
                  color: const Color(0xFF18C4B8),
                  fontSize: 16,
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
