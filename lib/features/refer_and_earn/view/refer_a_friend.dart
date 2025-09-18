import 'dart:io';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../util/utils.dart';

class ReferAFriendView extends StatefulWidget {
  const ReferAFriendView({super.key});

  @override
  State<ReferAFriendView> createState() => _ReferAFriendViewState();
}

class _ReferAFriendViewState extends State<ReferAFriendView> {
  bool isAppleSelected = false;
  final Color selectedColor = Color(0xFF18C4B8);

  @override
  void initState() {
    super.initState();

    isAppleSelected = Platform.isAndroid ? false : true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Invite a friend'.tr),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Drive More, Earn More – Refer Fellow Drivers!'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 900.0),
                    ],
                  ),
                ),
              ),
              Gap(30),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: SizedBox(
                  width: Get.width,
                  height: 43,
                  child: Row(
                    //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Google Button
                      Expanded(
                        flex: 1,
                        child: TextButton.icon(
                          onPressed: () {
                            setState(() {
                              isAppleSelected = false;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor:
                                isAppleSelected ? Colors.white : selectedColor,
                            foregroundColor:
                                isAppleSelected ? selectedColor : Colors.white,
                            side: BorderSide(color: selectedColor, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          icon: Image.asset(
                            'assets/images/google_qr.png',
                            height: 24,
                            color:
                                isAppleSelected ? selectedColor : Colors.white,
                          ),
                          label: Text('Google', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                      SizedBox(width: 16),
                      // Apple Button
                      Expanded(
                        flex: 1,
                        child: TextButton.icon(
                          onPressed: () {
                            setState(() {
                              isAppleSelected = true;
                            });
                          },
                          style: TextButton.styleFrom(
                            backgroundColor:
                                isAppleSelected ? selectedColor : Colors.white,
                            foregroundColor:
                                isAppleSelected ? Colors.white : selectedColor,
                            side: BorderSide(color: selectedColor, width: 1.5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          icon: Image.asset(
                            'assets/images/apple_qr.png',
                            height: 24,
                            color:
                                isAppleSelected ? Colors.white : selectedColor,
                          ),
                          label: Text('Apple', style: TextStyle(fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Center(
                child: isAppleSelected
                    ? QrImageView(
                        data: appStoreLink,
                        version: QrVersions.auto,
                        size: 400.0,
                        // gapless: true,
                        // embeddedImage: AssetImage('assets/images/apple_qr.png',),
                        // embeddedImageStyle: QrEmbeddedImageStyle(
                        //   size: Size(70, 70),
                        //   //color: Colors.amber,
                        // ),
                      )
                    : QrImageView(
                        data: playStoreLink,
                        version: QrVersions.auto,
                        size: 400.0,
                        // gapless: true,
                        // embeddedImage: AssetImage('assets/images/google_qr.png',),
                        //
                        // embeddedImageStyle: QrEmbeddedImageStyle(
                        //   size: Size(70, 70),
                        //   color:isAppleSelected? Colors.white:null,
                        // ),
                      ),
              ),

              // Text(
              //   'Refer a friend'.tr,
              //   style: TextStyle(
              //     color: Colors.black,
              //     fontSize: 18,
              //     fontFamily: 'Open',
              //     fontVariations: [
              //       FontVariation('wght', 600),
              //     ],
              //   ),
              // ),
              // Gap(8),
              // Text(
              //   'Refer 20 drivers to Uprides and earn €100 when they complete their first ride.'
              //       .tr,
              //   style: TextStyle(
              //     color: const Color(0xFF777777),
              //     fontSize: 14,
              //     fontFamily: 'Open',
              //     fontVariations: [
              //       FontVariation('wght', 400),
              //     ],
              //   ),
              // ),

              Gap(30),
              Text(
                'Invite via link'.tr,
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
                height: 56,
                padding:
                    EdgeInsets.only(left: 16, top: 16, bottom: 16, right: 5),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFFDDDDDD),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Text(
                    //   'Link'.tr,
                    //   style: TextStyle(
                    //     color: Colors.black,
                    //     fontSize: 14,
                    //     fontFamily: 'Open',
                    //     fontVariations: [
                    //       FontVariation('wght', 400),
                    //     ],
                    //   ),
                    // ),
                    // Gap(16),
                    Flexible(
                      child: Text(
                        Platform.isAndroid ? playStoreLink : appStoreLink,
                        //'http://Upridesapp.com/dwnload-referral/000000000000000000',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400),
                          ],
                        ),
                      ),
                    ),
                    Gap(16),
                    GestureDetector(
                        onTap: () {
                          copyDriverAppToClipboard(context);
                        },
                        child: Image.asset(copyIcon)),
                    Gap(8),
                    GestureDetector(
                        onTap: () {
                          shareDriverApp();
                        },
                        child: Icon(
                          Icons.share,
                          color: Colors.grey.shade700,
                        )),
                    Gap(8),
                  ],
                ),
              ),
              Gap(40),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector shareIconTile(
      String icon, String title, void Function()? onTapped, Color colorTile) {
    return GestureDetector(
      onTap: onTapped,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: colorTile,
              shape: BoxShape.circle,
            ),
            child: Image.asset(icon),
          ),
          Gap(8),
          Text(
            title,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Open',
              fontVariations: [
                FontVariation('wght', 600),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
