import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../controller/help_controller.dart';

class FailureSosView extends StatelessWidget {
  const FailureSosView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HelpController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            controller.vehicleNumberController.clear();
            controller.vehicleColourController.clear();
            Get.until(
              (route) => Get.currentRoute == '/SosView',
            );
          },
          child: const Icon(
            Icons.close,
          ),
        ),
      ),
      body: SizedBox(
        width: Get.width,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(sosFailure),
              const Gap(24),
              const Text(
                'User Not Registered',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              const Gap(24),
              Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                      text: 'Sorry, we cannot send the SOS to the vehicle ',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '${controller.vehicleNumberController.text}.',
                      style: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
