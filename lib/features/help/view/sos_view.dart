import 'package:bold_driver/features/help/view/sos_view_2.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SosView extends StatelessWidget {
  const SosView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(title: 'SOS'.tr),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 50.0,
          bottom: 25.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stuck in the parking?'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(8),
                    Text(
                      'Is your vehicle blocked by nearby vehicle?'.tr,
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    const Gap(40),
                    Image.asset(sosPage),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                Get.to(() => const SosView2());
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 53),
              ),
              child: Text('Continue'.tr),
            ),
          ],
        ),
      ),
    );
  }
}
