import 'package:bold_driver/features/authentication/view/privacy_policy_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class AccountView extends StatefulWidget {
  const AccountView({super.key});

  @override
  State<AccountView> createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      appBar: const ScreensAppbar(title: 'Account'),
      // appBar: PreferredSize(
      //   preferredSize: const Size.fromHeight(kToolbarHeight),
      //   child: Align(
      //     alignment: Alignment.center,
      //     child: Padding(
      //       padding: const EdgeInsets.only(
      //         top: 52.0,
      //         left: 16.0,
      //       ),
      //       child: Row(
      //         children: [
      //           GestureDetector(
      //             onTap: () {
      //               Navigator.pop(context);
      //             },
      //             child: Container(
      //               width: 54,
      //               height: 54,
      //               padding: const EdgeInsets.all(12),
      //               decoration: ShapeDecoration(
      //                 color: Colors.white,
      //                 shape: RoundedRectangleBorder(
      //                   side: const BorderSide(
      //                       width: 1, color: Color(0xFFDDDDDD)),
      //                   borderRadius: BorderRadius.circular(68),
      //                 ),
      //               ),
      //               child: SvgPicture.asset(backArrow),
      //             ),
      //           ),
      //           const Spacer(),
      //           const Text(
      //             'Account',
      //             textAlign: TextAlign.center,
      //             style: TextStyle(
      //               color: Colors.black,
      //               fontSize: 20,
      //               fontFamily: 'Red Hat Display',
      //               fontVariations: <FontVariation>[
      //                 FontVariation('wght', 700.0)
      //               ],
      //             ),
      //           ),
      //           const Spacer(),
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.only(
            top: 32,
          ),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 74,
                          height: 36,
                          child: Image(
                            image: AssetImage(carprofile),
                          ),
                        ),
                        Gap(8),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Vehicles',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 700.0),
                                ],
                              ),
                            ),
                            Gap(1),
                            Text(
                              'Open Astra Sports Tourer',
                              style: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 14,
                                fontFamily: 'Open',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 400.0)
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: SvgPicture.asset(edit),
                    ),
                  ],
                ),
              ),
              const Gap(10),
              const Divider(),
              const Gap(24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(workspace),
                        ),
                        const Gap(8),
                        const Text(
                          'Workhub',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(document),
                        ),
                        const Gap(8),
                        const Text(
                          'Documents',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(paymentaccount),
                        ),
                        const Gap(8),
                        const Text(
                          'Payment',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(info),
                        ),
                        const Gap(8),
                        const Text(
                          'Manage Bank Account',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(edit),
                        ),
                        const Gap(8),
                        const Text(
                          'Edit Address',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(info),
                        ),
                        const Gap(8),
                        const Text(
                          'About',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(16),
                    InkWell(
                      onTap: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: SvgPicture.asset(privacy),
                          ),
                          const Gap(8),
                          const Text(
                            'Privacy',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: <FontVariation>[
                                FontVariation('wght', 400.0)
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 24,
                          height: 24,
                          child: SvgPicture.asset(setting),
                        ),
                        const Gap(8),
                        const Text(
                          'Setting',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 400.0)
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Gap(48),
              const Divider(),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Sign out',
                      style: TextStyle(
                        color: Color(0xFFDD2025),
                        fontSize: 20,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
