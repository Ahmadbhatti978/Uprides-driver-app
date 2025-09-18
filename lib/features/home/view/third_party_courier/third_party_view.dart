import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/image_assets.dart';

class ThirdPartyView extends StatelessWidget {
  const ThirdPartyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(245, 245, 245, 1),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 25.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 230,
                          decoration: const ShapeDecoration(
                            image: DecorationImage(
                              image: AssetImage(thirdParty),
                              fit: BoxFit.fill,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(16),
                                bottomRight: Radius.circular(16),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 40,
                          left: 16,
                          child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Image.asset(appBarBackArrow),
                          ),
                        ),
                        Positioned(
                          left: 16,
                          right: 16,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 7),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15.48),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 60,
                                      decoration: const ShapeDecoration(
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              "https://via.placeholder.com/60x60"),
                                          fit: BoxFit.fill,
                                        ),
                                        shape: OvalBorder(),
                                      ),
                                    ),
                                    const Gap(6),
                                    const Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Emery Stanton',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          'Lisbon, portugal',
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      padding: const EdgeInsets.all(10),
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFEEEEEE),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(888),
                                        ),
                                      ),
                                      child: SvgPicture.asset(messageIcon),
                                    ),
                                    const Gap(16),
                                    Container(
                                      width: 40,
                                      height: 40,
                                      padding: const EdgeInsets.all(10),
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFFEEEEEE),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(888),
                                        ),
                                      ),
                                      child: SvgPicture.asset(
                                        phone,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 16, right: 16, top: 31, bottom: 25),
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.only(
                                top: 16, bottom: 16, left: 14, right: 2),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          pickupStart,
                                          width: 24,
                                          height: 24,
                                        ),
                                        const Gap(8),
                                        const Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Pick up',
                                              style: TextStyle(
                                                color: Color(0xFF999999),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                fontVariations: [
                                                  FontVariation('wght', 600.0),
                                                ],
                                              ),
                                            ),
                                            Text(
                                              '64, HI Street Road, New Delhi',
                                              style: TextStyle(
                                                color: Color(0xFF111111),
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 500.0),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    Image.asset(bikeImage)
                                  ],
                                ),
                                const Gap(16),
                                Row(
                                  children: [
                                    Image.asset(
                                      dropoffEnd,
                                      width: 24,
                                      height: 24,
                                    ),
                                    const Gap(8),
                                    const Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Drop off',
                                          style: TextStyle(
                                            color: Color(0xFF999999),
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          'New Delhi, Railway Station',
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 500.0),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Gap(12),
                          Container(
                            padding: const EdgeInsets.only(
                              top: 19,
                              left: 14,
                              right: 22,
                              bottom: 19,
                            ),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'What you are sending',
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                        Gap(2),
                                        Text(
                                          'Electronics/Gadgets',
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Receipient',
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                        Gap(2),
                                        Text(
                                          'Paul Pogba',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Gap(35),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Receipient contact number',
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                        Gap(1),
                                        Text(
                                          '08123456789',
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Fee',
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 12,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                        Gap(1),
                                        Text(
                                          '\$150',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Gap(15),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Product Image',
                                  style: TextStyle(
                                    color: Color(0xFF111111),
                                    fontSize: 16,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 400.0),
                                    ],
                                  ),
                                ),
                                const Gap(16),
                                SizedBox(
                                  height: 87,
                                  child: ListView.builder(
                                    itemCount: 3,
                                    scrollDirection: Axis.horizontal,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      return Container(
                                        width: 88,
                                        height: 87,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: ShapeDecoration(
                                          image: const DecorationImage(
                                            image: AssetImage(demoImage),
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Gap(19),
                          const Text(
                            'View Map Route',
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.black,
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        fixedSize: Size(Get.width, 51),
                        backgroundColor: const Color(0x0C086634),
                      ),
                      child: const Text(
                        'Deny',
                        style: TextStyle(
                          color: Color(0xFF18C4B8),
                          fontSize: 15.80,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Gap(17),
                  Expanded(
                    child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          fixedSize: Size(Get.width, 51),
                        ),
                        child: const Text(
                          'Accept',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15.80,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        )),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
