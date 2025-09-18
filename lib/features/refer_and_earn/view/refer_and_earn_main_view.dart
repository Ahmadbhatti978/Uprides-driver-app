import 'package:bold_driver/features/refer_and_earn/view/refer_a_friend.dart';
import 'package:bold_driver/features/refer_and_earn/view/referral_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ReferAndEarnMainView extends StatelessWidget {
  const ReferAndEarnMainView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Refer & Earn'.tr),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildRowTile('Refer a friend', Icons.arrow_forward_ios_rounded, () {
              Get.to(() => const ReferAFriendView());
            }),
            Gap(8),
            buildRowTile('Enter referral code', Icons.arrow_forward_ios_rounded,
                () {
              Get.to(() => const ReferralView());
            }),
          ],
        ),
      ),
    );
  }

  GestureDetector buildRowTile(
      String title, IconData icon, void Function()? onTapped) {
    return GestureDetector(
      onTap: onTapped,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F3F3),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title.tr,
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 600),
                ],
              ),
            ),
            Icon(
              icon,
              size: 24,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
