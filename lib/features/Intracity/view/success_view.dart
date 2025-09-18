import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          bottom: 30,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Gap(120),
                      SvgPicture.asset(successtick),
                      const Gap(24),
                      const Text(
                        'Ride created successfully',
                        style: TextStyle(
                          color: Color(0xFF18C4B8),
                          fontSize: 20,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      const Gap(8),
                      const Text(
                        'Your Ride have been successfully submitted and is under review',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF111111),
                          fontSize: 14,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      // Gap(90),
                      // Text(
                      //   'Your Intercity ride is in review for:',
                      //   style: TextStyle(
                      //     color: Colors.black,
                      //     fontSize: 14,
                      //     fontFamily: 'Open',
                      //     fontVariations: [
                      //       FontVariation('wght', 400.0),
                      //     ],
                      //   ),
                      // ),
                      // Gap(16),
                      // Obx(
                      //   () => Text(
                      //     controller.formattedTime,
                      //     style: TextStyle(
                      //       color: Colors.black,
                      //       fontSize: 18,
                      //       fontFamily: 'Open',
                      //       fontVariations: [
                      //         FontVariation('wght', 700.0),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
