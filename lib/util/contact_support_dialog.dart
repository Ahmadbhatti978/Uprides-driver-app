import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intercom_flutter/intercom_flutter.dart';

class ContactSupportDialog extends StatelessWidget {
  final String? description;
  const ContactSupportDialog({super.key, this.description});

  static void show(
    BuildContext context,
    String description,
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
        content: ContactSupportDialog(description: description),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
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
          'Contact support'.tr,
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
          description ?? 'Description'.tr,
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
                try {
                  final userEmail = homeController
                      .authenticationController.newDriverModel.value.email;
                  // Check if user is logged in and has email
                  if (userEmail != null && userEmail.isNotEmpty) {
                    // Register identified user with email
                    await Intercom.instance.loginIdentifiedUser(
                      email: userEmail,
                    );
                  } else {
                    // Register unidentified user if no email available
                    await Intercom.instance.loginUnidentifiedUser();
                  }

                  // Display the messenger
                  await Intercom.instance.displayMessenger();
                } catch (e) {
                  print('Error with Intercom: $e');
                  // Fallback to unidentified user if there's an error
                  try {
                    await Intercom.instance.loginUnidentifiedUser();
                    await Intercom.instance.displayMessenger();
                  } catch (fallbackError) {
                    print('Fallback Intercom error: $fallbackError');
                  }
                }
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: Text(
                'Contact support'.tr,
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
