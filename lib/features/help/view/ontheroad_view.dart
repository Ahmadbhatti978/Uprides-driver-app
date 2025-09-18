import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OntheroadView extends StatelessWidget {
  const OntheroadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Driver Score'.tr),
      body: SingleChildScrollView(
        child: Container(
          padding:
              const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 32),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 240,
                  height: 120,
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage(ontheroad),
                  ),
                ),
              ),
              const Gap(8),
              Text(
                'Driver Score – What It Means'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontFamily: 'Red Hat Display',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 700.0),
                  ],
                ),
              ),
              const Gap(16),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          'Your Driver Score on UPrides is a reflection of your overall driving performance, consistency, and service quality. It’s designed to reward your hard work and help you grow with the platform.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '1. Why Your Driver Score Matters'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          '\nYour score influences:\nA. Your driver level\nB. The bonuses and benefits you receive\nC. Your visibility for special ride types (like Premium or Event rides)\nD. Your priority access to busy areas and promotions\nHigher scores unlock better perks. Lower scores may limit your access to rewards.\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n2. How It Works',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          '\nEvery ride you complete, every 5-star review, and every challenge you finish adds to your score. On the other hand, cancellations, complaints, and inactivity can reduce your score.\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n3. Monthly Score Cycle'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          '\nYour score resets on the 1st of every month, giving everyone a fresh opportunity to move up in levels and unlock new benefits.\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n4. What Affects Your Score'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Your driver score is based on:\nA. Number of rides you complete.\nB. Positive rider feedback (5-star ratings).\nC. Weekly ride challenge performance.\nD. Cancellations or complaints.\nE. How consistently you stay active.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '5. How to Protect Your Score'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\nStay active:'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          ' Drive regularly to avoid inactivity penalties.'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\nBe punctual:'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Arrive on time and complete trips professionally'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\nProvide great service:'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          ' Friendly interactions and clean vehicles goa long way'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\nAvoid cancellations'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: ' unless absolutely necessary\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n6. What You Get'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'The better your score, the better your driver level — and that means access to:\nA. Monthly cash bonuses\nB. Fuel discounts\nC. Priority ride requests\nD. Special driver features\nE. Invites to events and exclusive perks\nYour score is your journey. Drive well, grow your level, and unlock the best of UPrides.'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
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
              const Gap(80),
              FilledButton(
                onPressed: () {
                  Get.back();
                },
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.size.width, 56),
                ),
                child: Text('Close'.tr),
              )
            ],
          ),
        ),
      ),
    );
  }
}
