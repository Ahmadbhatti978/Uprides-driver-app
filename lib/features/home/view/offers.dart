import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: ScreensAppbar(title: 'Offers'.tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const Gap(24),
              Container(
                padding: const EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                  left: 20,
                  right: 8,
                ),
                width: double.infinity,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFF18C4B8),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x26000000),
                            blurRadius: 2,
                            offset: Offset(0, 2),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(8.0), // optional padding
                          child: SvgPicture.asset(
                            logo,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const Gap(10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Earn €200 by completing 65 rides'.tr,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                              color: Color(0xFF2A2A2A),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [FontVariation('wght', 600)],
                            ),
                          ),
                          Text(
                            'Valid till 30th October.'.tr,
                            style: TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 12,
                              fontFamily: 'Open Sans',
                              fontVariations: [FontVariation('wght', 400)],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Gap(16),
              Container(
                padding: const EdgeInsets.only(
                  top: 20,
                  bottom: 20,
                  left: 20,
                  right: 8,
                ),
                width: double.infinity,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFF18C4B8),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x26000000),
                            blurRadius: 2,
                            offset: Offset(0, 2),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Padding(
                          padding:
                              const EdgeInsets.all(8.0), // optional padding
                          child: SvgPicture.asset(
                            logo,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const Gap(10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Refer a driver, earn when they complete a ride'.tr,
                            style: TextStyle(
                              color: Color(0xFF2A2A2A),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [FontVariation('wght', 600)],
                            ),
                          ),
                          Text(
                            'Special Weekend Promo'.tr,
                            style: TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 12,
                              fontFamily: 'Open Sans',
                              fontVariations: [FontVariation('wght', 400)],
                            ),
                          ),
                        ],
                      ),
                    )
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
