import 'package:bold_driver/features/Intracity/view/createintercity_view.dart';
import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class IntercityView extends StatelessWidget {
  const IntercityView({super.key});

  @override
  Widget build(BuildContext context) {
    final intracityController = Get.put(IntracityController());
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                intercityImage,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 40,
                left: 16,
                child: GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: SvgPicture.asset(whiteBackArrow),
                ),
              ),
            ],
          ),
          const Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          intracityController.isCompleted.value = false;
                          intracityController.isCanceled.value = false;
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Upcoming',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: intracityController.isCompleted.value ==
                                            false &&
                                        intracityController.isCanceled.value ==
                                            false
                                    ? Colors.black
                                    : const Color(0xFF777777),
                                fontSize: 16,
                                fontFamily: 'Red Hat Display',
                                fontVariations: intracityController
                                                .isCompleted.value ==
                                            false &&
                                        intracityController.isCanceled.value ==
                                            false
                                    ? [
                                        const FontVariation('wght', 700.0),
                                      ]
                                    : [
                                        const FontVariation('wght', 400.0),
                                      ],
                              ),
                            ),
                            if (intracityController.isCompleted.value ==
                                    false &&
                                intracityController.isCanceled.value == false)
                              const Gap(2),
                            if (intracityController.isCompleted.value ==
                                    false &&
                                intracityController.isCanceled.value == false)
                              Container(
                                height: 2,
                                width: 70,
                                color: const Color.fromRGBO(24, 196, 184, 1),
                              ),
                          ],
                        ),
                      ),
                      const Gap(16),
                      GestureDetector(
                        onTap: () {
                          intracityController.isCompleted.value = true;
                          intracityController.isCanceled.value = false;
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Completed',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: intracityController.isCompleted.value ==
                                            true &&
                                        intracityController.isCanceled.value ==
                                            false
                                    ? Colors.black
                                    : const Color(0xFF777777),
                                fontSize: 16,
                                fontFamily: 'Red Hat Display',
                                fontVariations: intracityController
                                                .isCompleted.value ==
                                            true &&
                                        intracityController.isCanceled.value ==
                                            false
                                    ? [
                                        const FontVariation('wght', 700.0),
                                      ]
                                    : [
                                        const FontVariation('wght', 400.0),
                                      ],
                              ),
                            ),
                            if (intracityController.isCompleted.value == true &&
                                intracityController.isCanceled.value == false)
                              const Gap(2),
                            if (intracityController.isCompleted.value == true &&
                                intracityController.isCanceled.value == false)
                              Container(
                                height: 2,
                                width: 70,
                                color: const Color.fromRGBO(24, 196, 184, 1),
                              ),
                          ],
                        ),
                      ),
                      const Gap(16),
                      GestureDetector(
                        onTap: () {
                          intracityController.isCanceled.value = true;
                          intracityController.isCompleted.value = false;
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Cancelled',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: intracityController.isCompleted.value ==
                                            false &&
                                        intracityController.isCanceled.value ==
                                            true
                                    ? Colors.black
                                    : const Color(0xFF777777),
                                fontSize: 16,
                                fontFamily: 'Red Hat Display',
                                fontVariations: intracityController
                                                .isCompleted.value ==
                                            false &&
                                        intracityController.isCanceled.value ==
                                            true
                                    ? [
                                        const FontVariation('wght', 700.0),
                                      ]
                                    : [
                                        const FontVariation('wght', 400.0),
                                      ],
                              ),
                            ),
                            if (intracityController.isCompleted.value ==
                                    false &&
                                intracityController.isCanceled.value == true)
                              const Gap(2),
                            if (intracityController.isCompleted.value ==
                                    false &&
                                intracityController.isCanceled.value == true)
                              Container(
                                height: 2,
                                width: 70,
                                color: const Color.fromRGBO(24, 196, 184, 1),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(() => const CreateIntercityRide());
                  },
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color.fromRGBO(24, 196, 184, 1),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Obx(
          //   () => Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 8.0),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       crossAxisAlignment: CrossAxisAlignment.center,
          //       children: [
          //         Expanded(
          //           child: GestureDetector(
          //             onTap: () {
          //               intracityController.isCompleted.value = false;
          //             },
          //             child: Container(
          //               width: double.infinity,
          //               padding: const EdgeInsets.symmetric(
          //                 vertical: 15.0,
          //                 horizontal: 10.0,
          //               ),
          //               decoration: ShapeDecoration(
          //                 color: !intracityController.isCompleted.value
          //                     ? const Color(0xFF18C4B8)
          //                     : const Color(0xFFF3F3F3),
          //                 shape: const RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.only(
          //                     topLeft: Radius.circular(8),
          //                     bottomLeft: Radius.circular(8),
          //                   ),
          //                 ),
          //               ),
          //               child: Row(
          //                 mainAxisAlignment: MainAxisAlignment.center,
          //                 crossAxisAlignment: CrossAxisAlignment.center,
          //                 children: [
          //                   Flexible(
          //                     child: Text(
          //                       'Upcoming',
          //                       textAlign: TextAlign.center,
          //                       overflow: TextOverflow.ellipsis,
          //                       style: TextStyle(
          //                         color:
          //                             !intracityController.isCompleted.value
          //                                 ? const Color(0xFFF7F7F7)
          //                                 : const Color(0xFF777777),
          //                         fontSize: 18,
          //                         fontFamily: 'Red Hat Display',
          //                         fontVariations: const [
          //                           FontVariation('wght', 600.0),
          //                         ],
          //                       ),
          //                     ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //           ),
          //         ),
          //         Expanded(
          //           child: GestureDetector(
          //             onTap: () {
          //               intracityController.isCompleted.value = true;
          //             },
          //             child: Container(
          //               width: double.infinity,
          //               padding: const EdgeInsets.symmetric(
          //                 vertical: 15.0,
          //                 horizontal: 10.0,
          //               ),
          //               decoration: ShapeDecoration(
          //                 color: intracityController.isCompleted.value
          //                     ? const Color(0xFF18C4B8)
          //                     : const Color(0xFFF3F3F3),
          //                 shape: const RoundedRectangleBorder(
          //                   borderRadius: BorderRadius.only(
          //                     topRight: Radius.circular(8),
          //                     bottomRight: Radius.circular(8),
          //                   ),
          //                 ),
          //               ),
          //               child: Row(
          //                 mainAxisAlignment: MainAxisAlignment.center,
          //                 crossAxisAlignment: CrossAxisAlignment.center,
          //                 children: [
          //                   Flexible(
          //                     child: Text(
          //                       'Completed',
          //                       textAlign: TextAlign.center,
          //                       overflow: TextOverflow.ellipsis,
          //                       style: TextStyle(
          //                         color: intracityController.isCompleted.value
          //                             ? const Color(0xFFF7F7F7)
          //                             : const Color(0xFF777777),
          //                         fontSize: 18,
          //                         fontFamily: 'Red Hat Display',
          //                         fontVariations: const [
          //                           FontVariation('wght', 400.0),
          //                         ],
          //                       ),
          //                     ),
          //                   ),
          //                 ],
          //               ),
          //             ),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),
          const Gap(30),
          Container(
            height: Get.height * 0.65,
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 12.0,
            ),
            decoration: const ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              gradient: LinearGradient(
                // begin: Alignment(1.00, 0.00),
                // end: Alignment(-1, 0),
                colors: [
                  Color.fromRGBO(80, 201, 195, 0.5),
                  Color.fromRGBO(150, 222, 218, 0.5),
                ],
              ),
            ),
            child: Obx(
              () => intracityController.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Color.fromRGBO(24, 196, 184, 1),
                      ),
                    )
                  : intracityController.isCompleted.value == false &&
                          intracityController.isCanceled.value == true
                      ? intracityController
                              .canceledRidesData.value.ride!.isEmpty
                          ? const Center(
                              child: Text(
                                'No Rides Yet',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 700.0),
                                  ],
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: EdgeInsets.zero,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                height: 14,
                              ),
                              itemCount: intracityController
                                  .canceledRidesData.value.ride!.length,
                              // physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final rideInfo = intracityController
                                    .canceledRidesData.value.ride![index];
                                // DateTime dateTime =
                                //     DateTime.parse(rideInfo.dated!);

                                // String formattedDate =
                                //     "${dateTime.day} ${intracityController.getMonthString(dateTime.month)}";

                                String formattedDate = DateFormat('E, d MMM')
                                    .format(rideInfo.dated!);

                                // Format the time in AM/PM
                                String formattedTime = intracityController
                                    .formatTime(rideInfo.dated!);
                                String time = intracityController
                                    .convertMinutesToHoursAndMinutes(
                                        rideInfo.expectedDuration!);
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        // intracityController
                                        //     .selectedRide(rideInfo);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12.0,
                                          horizontal: 18,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF3F3F3),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'FROM',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        rideInfo.pickupAddress ??
                                                            'Lisbon',
                                                        // maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      const Text(
                                                        '2:30 pm',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 400.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const Gap(10),
                                                Expanded(
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          SvgPicture.asset(
                                                              pathImage),
                                                        ],
                                                      ),
                                                      const Gap(8),
                                                      Text(
                                                        time ?? '3h 43m',
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const Gap(10),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'TO',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        rideInfo.dropoffAddress ??
                                                            'Porto',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      const Text(
                                                        '2:30 pm',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 400.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const Gap(10),
                                            const Divider(
                                              color: Color(0xffDDDDDD),
                                            ),
                                            const Gap(23),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'Travel Date',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        formattedDate,
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'PASSENGERS',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        rideInfo.totalSeats
                                                                .toString() ??
                                                            '34',
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const Gap(10),
                                            const Divider(
                                              color: Color(0xffDDDDDD),
                                            ),
                                            const Gap(22),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'Distance',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        '${rideInfo.distanceInKms.toString()} Kms' ??
                                                            '102 Kms',
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'Ride Number',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF777777),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                      const Gap(4),
                                                      Text(
                                                        '#${rideInfo.id}' ??
                                                            'F12234',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            )
                      : intracityController.isCompleted.value == true &&
                              intracityController.isCanceled.value == false
                          ? intracityController
                                  .completedRidesData.value.ride!.isEmpty
                              ? const Center(
                                  child: Text(
                                    'No Rides Yet',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  padding: EdgeInsets.zero,
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(
                                    height: 14,
                                  ),
                                  itemCount: intracityController
                                      .completedRidesData.value.ride!.length,
                                  // physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final rideInfo = intracityController
                                        .completedRidesData.value.ride![index];
                                    DateTime dateTime =
                                        DateTime.parse(rideInfo.dated!);

                                    // String formattedDate =
                                    //     "${dateTime.day} ${intracityController.getMonthString(dateTime.month)}";

                                    String formattedDate =
                                        DateFormat('E, d MMM').format(dateTime);

                                    // Format the time in AM/PM
                                    String formattedTime = intracityController
                                        .formatTime(dateTime);
                                    String time = intracityController
                                        .convertMinutesToHoursAndMinutes(
                                            rideInfo.expectedDuration!);
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            intracityController
                                                .selectedRide(rideInfo);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12.0,
                                              horizontal: 18,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF3F3F3),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'FROM',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.pickupAddress ??
                                                                'Lisbon',
                                                            // maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          const Text(
                                                            '2:30 pm',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Gap(10),
                                                    Expanded(
                                                      child: Column(
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                  pathImage),
                                                            ],
                                                          ),
                                                          const Gap(8),
                                                          Text(
                                                            time ?? '3h 43m',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Gap(10),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'TO',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.dropoffAddress ??
                                                                'Porto',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          const Text(
                                                            '2:30 pm',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Gap(10),
                                                const Divider(
                                                  color: Color(0xffDDDDDD),
                                                ),
                                                const Gap(23),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Travel Date',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            formattedDate,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'PASSENGERS',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.totalSeats
                                                                    .toString() ??
                                                                '34',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Gap(10),
                                                const Divider(
                                                  color: Color(0xffDDDDDD),
                                                ),
                                                const Gap(22),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Distance',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            '${rideInfo.distanceInKms.toString()} Kms' ??
                                                                '102 Kms',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Ride Number',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            '#${rideInfo.id}' ??
                                                                'F12234',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                )
                          : intracityController
                                  .incomingRidesData.value.ride!.isEmpty
                              ? const Center(
                                  child: Text(
                                    'No Rides Yet',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  padding: EdgeInsets.zero,
                                  separatorBuilder: (context, index) =>
                                      const SizedBox(
                                    height: 14,
                                  ),
                                  itemCount: intracityController
                                      .incomingRidesData.value.ride!.length,
                                  // physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final rideInfo = intracityController
                                        .incomingRidesData.value.ride![index];
                                    DateTime dateTime =
                                        DateTime.parse(rideInfo.dated!);

                                    // String formattedDate =
                                    //     "${dateTime.day} ${intracityController.getMonthString(dateTime.month)}";

                                    String formattedDate =
                                        DateFormat('E, d MMM').format(dateTime);

                                    // Format the time in AM/PM
                                    String formattedTime = intracityController
                                        .formatTime(dateTime);
                                    String time = intracityController
                                        .convertMinutesToHoursAndMinutes(
                                            rideInfo.expectedDuration!);
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            intracityController
                                                .selectedRide(rideInfo);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 12.0,
                                              horizontal: 18,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF3F3F3),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'FROM',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.pickupAddress ??
                                                                'Lisbon',
                                                            // maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          const Text(
                                                            '2:30 pm',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Gap(10),
                                                    Expanded(
                                                      child: Column(
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              SvgPicture.asset(
                                                                  pathImage),
                                                            ],
                                                          ),
                                                          const Gap(8),
                                                          Text(
                                                            time ?? '3h 43m',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Gap(10),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'TO',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.dropoffAddress ??
                                                                'Porto',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          const Text(
                                                            '2:30 pm',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Gap(10),
                                                const Divider(
                                                  color: Color(0xffDDDDDD),
                                                ),
                                                const Gap(23),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Travel Date',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            formattedDate,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'PASSENGERS',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            rideInfo.totalSeats
                                                                    .toString() ??
                                                                '34',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Gap(10),
                                                const Divider(
                                                  color: Color(0xffDDDDDD),
                                                ),
                                                const Gap(22),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      flex: 2,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Distance',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            '${rideInfo.distanceInKms.toString()} Kms' ??
                                                                '102 Kms',
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Expanded(
                                                      flex: 1,
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            'Ride Number',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF777777),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          const Gap(4),
                                                          Text(
                                                            '#${rideInfo.id}' ??
                                                                'F12234',
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: const TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2;

    var maxWidth = 50.0;
    var dashWidth = 5.0;
    var dashSpace = 5.0;
    double startX = 0;

    while (startX < maxWidth) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
