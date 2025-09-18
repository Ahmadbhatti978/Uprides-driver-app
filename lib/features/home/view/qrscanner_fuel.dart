import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

class QrscannerFuel extends StatelessWidget {
  const QrscannerFuel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      body: Padding(
        padding: const EdgeInsets.only(
          top: 24.0,
          left: 16.0,
          right: 16.0,
          bottom: 20.0,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12.0),
                      decoration: ShapeDecoration(
                        color: const Color(0xFFF3F3F3),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Column(
                        children: [
                          Text(
                            'Scan QR Code',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontFamily: 'Red Hat Display',
                              fontVariations: [
                                FontVariation('wght', 600.0),
                              ],
                            ),
                          ),
                          Gap(8),
                          Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor  ',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 300.0),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(60),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(horizontal: 36.0),
                    //   height: 300,
                    //   child: QRView(
                    //     key: controller.qrKey,
                    //     onQRViewCreated: controller.onQRViewCreated,
                    //   ),
                    // ),
                    const Gap(40),
                  ],
                ),
              ),
            ),
            Center(
              child: FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  fixedSize: const Size(0, 48),
                  backgroundColor: Colors.black,
                ),
                child: const Text(
                  'Scan',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 700.0),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
