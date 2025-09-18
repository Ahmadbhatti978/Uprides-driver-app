import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ProfileBlockedView extends StatelessWidget {
  const ProfileBlockedView({super.key});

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
                  children: [
                    Image.asset(bannedProfile),
                    Gap(16),
                    Text(
                      'Your account has been Blocked'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Need help? \nContact us at '.tr,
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
                            text: 'support@upridesrides.eu',
                            style: TextStyle(
                              color: const Color(0xFF18C4B8),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xFF18C4B8),
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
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
