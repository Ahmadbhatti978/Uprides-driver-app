import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RideCancellationView extends StatelessWidget {
  const RideCancellationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(
        title: 'Help'.tr,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cancellation Policy'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    Gap(16),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '1. Free Cancellation Window'.tr,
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
                            text: '\nStandard Rides: '.tr,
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
                                'Riders may cancel without charge within 2 minutes of Driver acceptance. The countdown timer is displayed in-app immediately after a Driver confirms.'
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
                            text: '\nPre-Booked Rides:'.tr,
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
                                ' Riders scheduling in advance have a 15-minute free cancellation window after assignment (or as shown in-app for that booking).\n'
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
                            text: '\n2. When Cancellation Fees Apply'.tr,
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
                                '\nA cancellation fee will be charged if:\n'.tr,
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
                            text: '1. Rider Cancels After Grace Period:'.tr,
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
                                ' You cancel after the free window has closed (timer shown in-app).'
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
                            text: '\n2. Rider Rejects the Ride:'.tr,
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
                                ' You explicitly reject or refuse the ride after the Driver has accepted your request.'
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
                            text: '\n3. No-Show:'.tr,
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
                                ' You fail to board within 5 minutes of the Driver notifying arrival at pick-up.\n'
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
                            text: '\nWhy a Fee?\n'.tr,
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
                                'Compensates the Driver for time, fuel and opportunity costs incurred in traveling to your pick-up.\n'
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
                            text: '\n3. How You’ll See the Fee\n'.tr,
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
                            text: 'In-App Display:'.tr,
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
                                ' When a cancellation fee applies, the exact amount will be displayed for your confirmation before the cancellation is final.\n'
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
                            text: 'Receipt:'.tr,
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
                                ' Your trip receipt (in-app or by email) will show the fee, its type (cancellation or no-show) and how it was calculated.\n'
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
                            text: '\n4. Waivers & Exceptions\n'.tr,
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
                                'You will not be charged a cancellation fee if:\n'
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
                            text: '\nDriver Delay: '.tr,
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
                                'The Driver’s ETA exceeds the in-app estimate by more than 5 minutes, or GPS shows them moving away from your pick-up point.'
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
                            text: '\nDriver Cancellation: '.tr,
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
                            text: 'The Driver cancels before you do.'.tr,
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
                            text: '\nTechnical Error:'.tr,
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
                                ' App or payment-authorization failures prevent completion.\nTo dispute an erroneous charge, go to Help > Trip Issues > I was charged a cancellation fee in-app, or email '
                                    .tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Open Sans',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: 'support@uprides.eu'.tr,
                            style: TextStyle(
                              color: const Color(0xFF18C4B8),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 700.0),
                              ],
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xFF18C4B8),
                            ),
                          ),
                          TextSpan(
                            text: 'within 14 days of the trip.\n'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Open Sans',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          TextSpan(
                            text: '\n5. Driver Cancellations & No-Shows\n'.tr,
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
                            text: 'Driver-Initiated Cancellation:'.tr,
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
                                ' No fee is charged to you if the Driver cancels before arrival.'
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
                            text: '\nDriver No-Show:'.tr,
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
                                ' No fee applies if the Driver does not arrive within 5 minutes of ETA and then cancels. While UPrides isn’t liable for unilateral Driver cancellations, we’ll help you rebook promptly.\n'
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
                            text: '\n6. Waiting Time Charges\n'.tr,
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
                                'If you require the Driver to wait after arrival notification (for example, you’re delayed boarding), a waiting-time charge may apply at the rate shown in-app. You’ll see the applicable per-minute rate before confirming any wait.\n'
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
                            text: '\n7. Pre-Booked & Group Rides\n'.tr,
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
                            text: 'Advance Cancellation:'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Open Sans',
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' For scheduled rides, cancel at least 1 hour before pick-up (or as shown in-app) to avoid fees. \n'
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
                            text: 'Group Bookings:'.tr,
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
                                ' Any applicable cancellation fee is charged per booking (not per passenger).For any questions or further assistance, contact our Support team via the in-app Help Center or at '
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
                            text: 'support@uprides.eu.'.tr,
                            style: TextStyle(
                              color: const Color(0xFF18C4B8),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                              decoration: TextDecoration.underline,
                              decorationColor: const Color(0xFF18C4B8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(30),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                Get.back();
              },
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                fixedSize: Size(Get.width, 56),
              ),
              child: Text(
                'Close'.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Red Hat Display',
                  fontWeight: FontWeight.w400,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
