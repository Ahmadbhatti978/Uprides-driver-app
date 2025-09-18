import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProfileRejectedView extends StatelessWidget {
  const ProfileRejectedView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 32.0, right: 32.0, bottom: 40.0),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(rejectionBanner),
                    Gap(24),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Your signup application was rejected due to the reason stated below. For more information please mail us your queries at '
                                    .tr,
                            style: TextStyle(
                              color: const Color(0xFF777777),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                          ),
                          TextSpan(
                            text: 'support@boldrides.com',
                            style: TextStyle(
                              color: const Color(0xFF777777),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Gap(50),
                    Text(
                      'Reason for rejection'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Open',
                        fontVariations: [FontVariation('wght', 600.0)],
                      ),
                    ),
                    Gap(20),
                    Text(
                      authController.newDriverModel.value.rejectedReason ??
                          'Reason for rejection',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [FontVariation('wght', 400.0)],
                      ),
                    )
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                authController.stopPolling();
                authController.logOutWithTokenExpire();
              },
              child: Text(
                'Signout'.tr,
                style: TextStyle(
                  color: Colors.black,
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
    );
  }
}
