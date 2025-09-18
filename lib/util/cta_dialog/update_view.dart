import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/features/splash/view/get_started.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class UpdateView extends StatelessWidget {
  final String scheduledUntil;

  const UpdateView({super.key, required this.scheduledUntil});

  String _formatScheduledTime() {
    try {
      DateTime dateTime = DateTime.parse(scheduledUntil).toLocal();
      // Example: "4:00 PM" → you can adjust the format to include date if needed
      return DateFormat.jm().format(dateTime);
    } catch (e) {
      return ''; // fallback in case of parse error
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedTime = _formatScheduledTime();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(settingsImage),
            const Gap(48),
            Text(
              'We’re Updating Things!'.tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 700.0),
                ],
              ),
            ),
            const Gap(8),
            Text(
              formattedTime.isNotEmpty
                  ? 'update_timing_text'.trParams({
                      'time': formattedTime,
                    })
                  : 'We’re making some improvements to give you a smoother experience. Uprides will be back soon.'
                      .tr,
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
            const Gap(56),
            FilledButton(
              onPressed: () {
                Get.delete<SplashController>();
                Get.offAll(() => GetStarted());
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 56),
              ),
              child: Text(
                'Retry'.tr,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 700.0),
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
