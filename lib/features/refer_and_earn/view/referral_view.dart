import 'package:bold_driver/features/refer_and_earn/view/referral_success_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ReferralView extends StatelessWidget {
  const ReferralView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Referral'.tr),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(44),
                    Center(
                      child: Image.asset(referralImage),
                    ),
                    Gap(59),
                    Text(
                      'Enter referral code'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600),
                        ],
                      ),
                    ),
                    Gap(16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: ShapeDecoration(
                        color: const Color(0xFFF3F3F3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: TextField(
                        onTapOutside: (event) {
                          FocusScope.of(context).unfocus();
                        },
                        decoration: InputDecoration(
                          hintText: 'Enter referral code'.tr,
                          border: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          hintStyle: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Gap(16),
                    Text(
                      'Enter referral code to claim your reward'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400),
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
              onPressed: () {
                Get.to(() => const ReferralSuccessView());
              },
              child: Text('Continue'.tr),
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
