import 'package:bold_driver/features/authentication/view/privacy_policy_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LegalView extends StatelessWidget {
  const LegalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Legal'.tr),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(),
            Gap(25),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                Get.to(() => PrivacyPolicyView(
                      url: 'https://www.uprides.eu/privacy',
                      title: 'Privacy Policy',
                    ));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Privacy Policy'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [FontVariation('wght', 500.0)],
                    ),
                  ),
                  Container(
                    width: 16,
                    height: 16,
                    child: Icon(
                      Icons.keyboard_arrow_right,
                      color: Color.fromRGBO(119, 119, 119, 1),
                    ),
                  ),
                ],
              ),
            ),
            Gap(25),
            Divider(),
            Gap(25),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                Get.to(() => PrivacyPolicyView(
                      url: 'https://www.uprides.eu/termsandcondition',
                      title: 'Terms & Conditions',
                    ));
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Terms & Conditions'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [FontVariation('wght', 500.0)],
                    ),
                  ),
                  Container(
                    width: 16,
                    height: 16,
                    child: Icon(
                      Icons.keyboard_arrow_right,
                      color: Color.fromRGBO(119, 119, 119, 1),
                    ),
                  ),
                ],
              ),
            ),
            Gap(25),
            Divider(),
          ],
        ),
      ),
    );
  }
}
