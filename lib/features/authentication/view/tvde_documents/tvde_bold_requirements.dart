import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/image_assets.dart';
import '../../controller/authentication_controller.dart';
import 'tvde_driver_certificate.dart';
import 'tvde_driver_license.dart';

class TvdeBoldRequirements extends StatelessWidget {
  const TvdeBoldRequirements({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      body: Padding(
        padding:
            const EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 30),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select the document to upload '.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    const Gap(8),
                    Text(
                      'Upload the original document copy (pdf accepted)'.tr,
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 15,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Obx(
                      () => rowItem(() {
                        if (authController
                            .tvdeDriverCertificateUploaded.value) {
                        } else {
                          Get.to(() => const TvdeDriverCertificate());
                        }
                      },
                          'TVDE Driver Certificate',
                          authController.tvdeDriverCertificateUploaded.value,
                          !authController.tvdeDriverCertificateUploaded.value),
                    ),
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    const Gap(24),
                    Obx(
                      () => rowItem(() {
                        if (authController.tvdeDriverlicenseUploaded.value) {
                        } else {
                          Get.to(() => const TvdeDriverLicense());
                        }
                      },
                          'Driving License',
                          authController.tvdeDriverlicenseUploaded.value,
                          !authController.tvdeDriverlicenseUploaded.value),
                    ),
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                  ],
                ),
              ),
            ),
            // FilledButton(
            //   onPressed: () {
            //     if (authController.tvdeDriverCertificateUploaded.value ==
            //             false ||
            //         authController.tvdeDriverlicenseUploaded.value == false) {
            //       showSnackBar(Get.context!, 'Kindly upload all documents');
            //     } else {
            //       Get.back();
            //     }
            //   },
            //   style: FilledButton.styleFrom(
            //     fixedSize: Size(Get.width, 56),
            //   ),
            //   child: const Text(
            //     'Continue',
            //     style: TextStyle(
            //       color: Colors.white,
            //       fontSize: 16,
            //       fontFamily: 'Red Hat Display',
            //       fontVariations: [
            //         FontVariation('wght', 700.0),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  InkWell rowItem(
      void Function()? onTap, String name, bool isVerified, bool showArrow) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name.tr,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: 'Red Hat Display',
              fontVariations: [
                FontVariation('wght', 600.0),
              ],
            ),
          ),
          Row(
            children: [
              isVerified
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: Image.asset(verifiedIcon),
                    )
                  : const SizedBox.shrink(),
              showArrow ? const Gap(8) : SizedBox.shrink(),
              showArrow
                  ? const Icon(Icons.arrow_forward_ios_rounded)
                  : SizedBox.shrink(),
            ],
          )
        ],
      ),
    );
  }
}
