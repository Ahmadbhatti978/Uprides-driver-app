import 'dart:developer';

import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/features/Intracity/view/canceldialog_view.dart';
import 'package:bold_driver/features/Intracity/view/qrscanner_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class IntercityDetailView extends StatelessWidget {
  const IntercityDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final intracityController = Get.put(IntracityController());

    String formattedDate = DateFormat('EEEE, MMM d')
        .format(intracityController.specificIntercityDetail.value.ride!.dated!);
    return Scaffold(
      appBar: ScreensAppbar(
          title:
              'Ride #${intracityController.specificIntercityDetail.value.ride!.id}'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(
                          () => Text.rich(
                            TextSpan(
                              children: [
                                const TextSpan(
                                  text: 'Passengers ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 600.0),
                                    ],
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      '(${intracityController.specificIntercityDetail.value.passengers!.length})',
                                  style: const TextStyle(
                                    color: Color(0xFF777777),
                                    fontSize: 20,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 400.0),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        intracityController.specificIntercityDetail.value.ride!
                                    .completed ==
                                true
                            ? const SizedBox.shrink()
                            : Obx(
                                () => GestureDetector(
                                  onTap: () {
                                    if (intracityController.isCanceling.value) {
                                    } else {
                                      showCancelDialog();
                                    }
                                  },
                                  child: intracityController.isCanceling.value
                                      ? const Padding(
                                          padding: EdgeInsets.only(right: 20.0),
                                          child: Center(
                                            child: CircularProgressIndicator(
                                              color: Color(0xFF18C4B8),
                                            ),
                                          ),
                                        )
                                      : const Text(
                                          'Cancel intercity',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0xFF18C4B8),
                                            fontSize: 16,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                ),
                              ),
                      ],
                    ),
                    const Gap(16),
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F3F3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            focusedBorder:
                                OutlineInputBorder(borderSide: BorderSide.none),
                            enabledBorder:
                                OutlineInputBorder(borderSide: BorderSide.none),
                            prefixIcon: Icon(
                              Icons.search,
                              size: 26,
                            ),
                            hintText: 'Search passenger',
                            hintStyle: TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                            suffixIcon: Padding(
                              padding: EdgeInsets.only(right: 10.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Filter',
                                    style: TextStyle(
                                      color: Color(0xFF086EE5),
                                      fontSize: 14,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(16),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              intracityController.specificIntercityDetail.value
                                      .ride!.pickupAddress ??
                                  'Lisbon',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ),
                          const Gap(24),
                          SvgPicture.asset(pathImage),
                          const Gap(24),
                          Flexible(
                            child: Text(
                              intracityController.specificIntercityDetail.value
                                      .ride!.dropoffAddress ??
                                  'Porto',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(4),
                    Text(
                      formattedDate ?? 'Thursday, Aug 1',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontWeight: FontWeight.w400,
                        height: 0,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(16),
              const Divider(
                thickness: 1,
              ),
              const Gap(16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 24,
                              height: 24,
                              child: SvgPicture.asset(sortIcon),
                            ),
                            const Gap(4),
                            const Text(
                              'Sort by',
                              style: TextStyle(
                                color: Color(0xFF096EE6),
                                fontSize: 14,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            intracityController.result.value = '';
                            Get.to(() => const QRScannerView());
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Scan to onboard',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 11,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              const Gap(8),
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: SvgPicture.asset(qrIcon),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(24),
                    Obx(
                      () => intracityController
                              .specificIntercityDetail.value.passengers!.isEmpty
                          ? const Center(
                              child: Text(
                                'No passengers added yet',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF777777),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            )
                          : ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                height: 16.0,
                              ),
                              itemCount: intracityController
                                  .specificIntercityDetail
                                  .value
                                  .passengers!
                                  .length,
                              itemBuilder: (context, index) {
                                final riderDetail = intracityController
                                    .specificIntercityDetail
                                    .value
                                    .passengers![index];
                                return Container(
                                  decoration: ShapeDecoration(
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                        width: 1,
                                        color: Color(0xFF18C4B8),
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: Theme(
                                    data: Theme.of(context).copyWith(
                                      dividerColor: Colors
                                          .transparent, // Remove the divider
                                    ),
                                    child: ExpansionTile(
                                      // Remove the default divider
                                      tilePadding: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                        vertical: 16.0,
                                      ),
                                      // Customize the content when collapsed
                                      title: Row(
                                        children: [
                                          const CircleAvatar(
                                            radius: 24,
                                            backgroundImage: AssetImage(
                                              demoImage,
                                            ),
                                          ),
                                          const Gap(8), // Add spacing if needed
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                riderDetail.rider!.fullName ??
                                                    'Livia Bergson',
                                                textAlign: TextAlign.center,
                                                style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 600.0),
                                                  ],
                                                ),
                                              ),
                                              const Text(
                                                '@livia',
                                                style: TextStyle(
                                                  color: Color(0xFF777777),
                                                  fontSize: 14,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 400.0),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ), // Add your title
                                        ],
                                      ),
                                      children: [
                                        // Add your content when expanded
                                        // Padding(
                                        //   padding: EdgeInsets.s(16.0),
                                        //   child: Text('Expanded Content'),
                                        // ),
                                        Container(
                                          padding: const EdgeInsets.only(
                                            left: 16.0,
                                            right: 16.0,
                                            bottom: 16.0,
                                          ),
                                          width: double.infinity,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                    padding:
                                                        const EdgeInsets.only(
                                                      left: 12.0,
                                                      right: 9.0,
                                                      top: 11.0,
                                                      bottom: 11.0,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                          0xffEEE619),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8.0),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        const Text(
                                                          'Tap to board',
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  600.0),
                                                            ],
                                                          ),
                                                        ),
                                                        const Gap(22),
                                                        CustomPaint(
                                                          size: const Size(1,
                                                              40), // width, height of the dotted line
                                                          painter:
                                                              YellowDottedLinePainter(),
                                                        ),
                                                        const Gap(6),
                                                        const Icon(
                                                          Icons
                                                              .arrow_forward_ios,
                                                          size: 16,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  Row(
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () async {
                                                          log('pressed');
                                                          await intracityController
                                                              .initateChat(
                                                                  riderDetail
                                                                      .bookedBy!
                                                                      .id!);
                                                        },
                                                        child: Container(
                                                          width: 40,
                                                          height: 40,
                                                          decoration:
                                                              ShapeDecoration(
                                                            color: const Color(
                                                                0xFFEEEEEE),
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          888),
                                                            ),
                                                          ),
                                                          child: const Icon(
                                                            Icons
                                                                .message_outlined,
                                                            size: 22,
                                                          ),
                                                        ),
                                                      ),
                                                      const Gap(12),
                                                      GestureDetector(
                                                        onTap: () {},
                                                        child: Container(
                                                          width: 40,
                                                          height: 40,
                                                          decoration:
                                                              ShapeDecoration(
                                                            color: const Color(
                                                                0xFFEEEEEE),
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          888),
                                                            ),
                                                          ),
                                                          child: const Icon(
                                                            Icons.phone,
                                                            size: 22,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              const Gap(8),
                                              const Text(
                                                'Issue with passenger?',
                                                style: TextStyle(
                                                  color: Color(0xFF777777),
                                                  fontSize: 14,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 400.0),
                                                  ],
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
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

class GreyDottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0xffCFCFCF) // Color of the dotted line
      ..strokeWidth = 2;

    double dashHeight = 5, dashSpace = 3, startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class YellowDottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = const Color(0xffC7A126) // Color of the dotted line
      ..strokeWidth = 2;

    double dashHeight = 5, dashSpace = 3, startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
