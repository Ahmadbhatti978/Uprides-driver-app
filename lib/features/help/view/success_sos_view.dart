import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../controller/help_controller.dart';

class SuccessSosView extends StatelessWidget {
  const SuccessSosView({super.key});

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
              Image.asset(sosSuccess),
              const Gap(24),
              const Text(
                'SOS Sent successfully',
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
              Text(
                'We have send the SOS to the vehicle number :  ${controller.vehicleNumberController.text} for shifting their vehicle.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 14,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
