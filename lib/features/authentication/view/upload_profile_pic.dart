import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/preview_image.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class UploadProfilePic extends StatelessWidget {
  const UploadProfilePic({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: ScreensAppbar(
        title: '',
        showLogoutDialog: !(Get.key.currentState?.canPop() ?? false),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 30,
          top: 20,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Gap(60),
                    Image.asset(uploadPic),
                    Gap(40),
                    Text(
                      'Take a profile photo'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(16),
                    Text(
                      'This helps riders recognize you. Use a clear photo with a plain background.'
                          .tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.width, 56),
                ),
                onPressed: () async {
                  await authController.checkImagePath().then(
                    (value) {
                      if (value) {
                        Get.to(() => const PreviewImageView());
                      }
                    },
                  );
                },
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                    ),
                    Gap(8),
                    Text(
                      'Open camera'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
