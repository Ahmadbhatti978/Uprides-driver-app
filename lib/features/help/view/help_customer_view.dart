import 'package:bold_driver/features/help/controller/help_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intercom_flutter/intercom_flutter.dart';

class HelpCustomerView extends StatelessWidget {
  const HelpCustomerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HelpController>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(
        title: 'Help'.tr,
      ),
      body: Padding(
        padding:
            EdgeInsetsGeometry.only(top: 2, left: 16, right: 16, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Help with a customer'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(16),
                    Image.asset(helpCustomerImage),
                    Gap(32),
                    Text(
                      '🔐 Important Information Regarding Customer Privacy'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    Gap(11),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'As a valued driver on our platform, your safety and success matter to us. While you\'re out on the road, situations may arise where you need additional information about a customer.\nTo protect user privacy, we maintain strict confidentiality and do not share any personal  customer details (such as their phone number, address, or identity documents).\nThank you for helping us uphold the trust that makes our platform safe and reliable.\n\n'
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
                            text:
                                '⚠️ Common Issues Drivers May Face Before or During a Ride\n'
                                    .tr,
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
                                'We understand that unexpected challenges can occur. Here are some examples of issues drivers might face before or during the trip:\n\n'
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
                            text: '🚘 Before the Ride:\n'.tr,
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
                                '📍 Customer is not at the pickup location.\n📞 Customer is unresponsive or unreachable via app chat/call.\n⏳ Customer is delaying the start of the trip beyond the waiting time.\n❌ Customer cancels repeatedly or at the last moment.\n'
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
                            text: '\n',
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
                            text: '🛣️ During the Ride:\n'.tr,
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
                                '📍 Customer requests unscheduled stops or off-route detours.\n🗣️ Rude, aggressive, or inappropriate behavior from the customer.\n💳 Customer questions the fare or requests a change in payment method.\n🪪 Customer asks for personal driver information or makes you uncomfortable.\n'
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
                            text:
                                'If you experience any of these issues, do not confront the customer directly. Instead, let us help.\n\n'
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
                            text: '🤝 Need Help?\n'.tr,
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
                                'We’re here for you — anytime you need support.\n'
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
                            text:
                                '📲 Reach out via the in-app Help section\n📞 Call us at [Support Number]\n'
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
                            text:
                                '\nOur support team is trained to handle all types of situations and will guide you step-by-step.\n'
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
                            text: '\n🙏 Thank You\n'.tr,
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
                                'Your professionalism and care help build a safe and respectful platform for all users. We appreciate your continued commitment and excellent service.\n👉 For more articles and tips on driver safety, '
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
                            text: 'click here'.tr,
                            style: TextStyle(
                              color: const Color(0xFF18C4B8),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Gap(50),
                    GestureDetector(
                      onTap: () async {
                        try {
                          final userEmail = controller
                              .homeController
                              .authenticationController
                              .newDriverModel
                              .value
                              .email;
                          // Check if user is logged in and has email
                          if (userEmail != null && userEmail.isNotEmpty) {
                            // Register identified user with email
                            await Intercom.instance.loginIdentifiedUser(
                              email: userEmail,
                            );
                          } else {
                            // Register unidentified user if no email available
                            await Intercom.instance.loginUnidentifiedUser();
                          }

                          // Display the messenger
                          await Intercom.instance.displayMessenger();
                        } catch (e) {
                          print('Error with Intercom: $e');
                          // Fallback to unidentified user if there's an error
                          try {
                            await Intercom.instance.loginUnidentifiedUser();
                            await Intercom.instance.displayMessenger();
                          } catch (fallbackError) {
                            print('Fallback Intercom error: $fallbackError');
                          }
                        }
                      },
                      child: DottedBorder(
                        dashPattern: [10, 10],
                        color: Color.fromRGBO(221, 221, 221, 1),
                        padding: EdgeInsets.all(8),
                        child: Row(
                          children: [
                            Image.asset(helpCustomerImageSupport),
                            Gap(16),
                            Flexible(
                              child: Text(
                                'Tap to connect Uprides Support'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 700.0),
                                  ],
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gap(40),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Or, you can also reach us out over mail at '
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
                            text: 'support@Uprides.eu',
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
