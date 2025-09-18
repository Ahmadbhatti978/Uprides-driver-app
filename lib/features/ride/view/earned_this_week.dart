import 'package:bold_driver/features/ride/controller/ride_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class EarnedThisWeek extends StatelessWidget {
  const EarnedThisWeek({super.key});

  @override
  Widget build(BuildContext context) {
    final rideController = Get.put(RideController());
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        rideController.limit.value = 10;
        rideController.page.value = 1;
        await rideController.getRideHistory(
            limit: rideController.limit.value,
            page: rideController.page.value,
            sortBy: rideController.sortBy.value,
            rideService:
                rideController.rideServiceType[rideController.filterText.value],
            status: rideController.selectedType.value == 'All'
                ? ''
                : rideController.selectedType.value == 'Completed'
                    ? 'COMPLETED'
                    : 'CANCELED');
      },
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(
        title: 'Previous rides'.tr,
        showBackArrow: false,
      ),
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   title: Text(
      //     'Previous rides'.tr,
      //     style: TextStyle(
      //       color: Colors.black,
      //       fontSize: 20,
      //       fontFamily: 'Red Hat Display',
      //       fontVariations: [
      //         FontVariation('wght', 700.0),
      //       ],
      //     ),
      //   ),
      //   centerTitle: true,
      //   surfaceTintColor: Colors.white,
      // ),
      body: Obx(
        () => rideController.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(
                  color: Color.fromRGBO(24, 196, 184, 1),
                ),
              )
            : SingleChildScrollView(
                controller: rideController.scrollController,
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 16.0,
                    left: 16.0,
                    right: 16.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      rideController.rideHistory.isEmpty
                          ? SizedBox.shrink()
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Recent Trip'.tr,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 400.0),
                                    ],
                                  ),
                                ),
                                Gap(32),
                                Container(
                                  height: 140,
                                  decoration: ShapeDecoration(
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                        width: 1,
                                        color: const Color(0xFFDDDDDD),
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: Obx(
                                    () => GoogleMap(
                                      onMapCreated: rideController
                                          .onMainMapCreated, // Initialize map controller
                                      initialCameraPosition: CameraPosition(
                                        target: rideController
                                            .mainCurrentPosition.value,
                                        zoom: 16.0,
                                      ),
                                      markers: rideController.mainMarkers,
                                      polylines: rideController.mainPolylines,
                                      compassEnabled: false,
                                      zoomControlsEnabled: false,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                      const Gap(24),
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () async {
                                rideController.selectedType.value = 'All';
                                rideController.selectedType.refresh();
                                rideController.rideHistory.clear();
                                rideController.rideHistory.refresh();
                                rideController.page.value = 1;
                                rideController.page.refresh();
                                rideController.limit.value = 10;
                                rideController.limit.refresh();
                                await rideController.getRideHistory(
                                    limit: rideController.limit.value,
                                    page: rideController.page.value,
                                    sortBy: rideController.sortBy.value,
                                    rideService: rideController.rideServiceType[
                                        rideController.filterText.value],
                                    status: rideController.selectedType.value ==
                                            'All'
                                        ? ''
                                        : rideController.selectedType.value ==
                                                'Completed'
                                            ? 'COMPLETED'
                                            : 'CANCELED');
                              },
                              child: _buildTabItem(
                                  'All',
                                  rideController.selectedType.value == 'All'
                                      ? true
                                      : false),
                            ),
                            Gap(16),
                            GestureDetector(
                              onTap: () async {
                                rideController.selectedType.value = 'Completed';
                                rideController.selectedType.refresh();
                                rideController.rideHistory.clear();
                                rideController.rideHistory.refresh();
                                rideController.page.value = 1;
                                rideController.page.refresh();
                                rideController.limit.value = 10;
                                rideController.limit.refresh();
                                await rideController.getRideHistory(
                                    limit: rideController.limit.value,
                                    page: rideController.page.value,
                                    sortBy: rideController.sortBy.value,
                                    rideService: rideController.rideServiceType[
                                        rideController.filterText.value],
                                    status: rideController.selectedType.value ==
                                            'All'
                                        ? ''
                                        : rideController.selectedType.value ==
                                                'Completed'
                                            ? 'COMPLETED'
                                            : 'CANCELED');
                              },
                              child: _buildTabItem(
                                  'Completed',
                                  rideController.selectedType.value ==
                                          'Completed'
                                      ? true
                                      : false),
                            ),
                            Gap(16),
                            GestureDetector(
                              onTap: () async {
                                rideController.selectedType.value = 'Cancelled';
                                rideController.selectedType.refresh();
                                rideController.rideHistory.clear();
                                rideController.rideHistory.refresh();
                                rideController.page.value = 1;
                                rideController.page.refresh();
                                rideController.limit.value = 10;
                                rideController.limit.refresh();
                                await rideController.getRideHistory(
                                    limit: rideController.limit.value,
                                    page: rideController.page.value,
                                    sortBy: rideController.sortBy.value,
                                    rideService: rideController.rideServiceType[
                                        rideController.filterText.value],
                                    status: rideController.selectedType.value ==
                                            'All'
                                        ? ''
                                        : rideController.selectedType.value ==
                                                'Completed'
                                            ? 'COMPLETED'
                                            : 'CANCELED');
                              },
                              child: _buildTabItem(
                                  'Cancelled',
                                  rideController.selectedType.value ==
                                          'Cancelled'
                                      ? true
                                      : false),
                            ),
                          ],
                        ),
                      ),
                      Gap(32),
                      rideController.rideHistory.isEmpty
                          ? Center(
                              child: Text(
                                'No rides available'.tr,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : Text(
                              'Trip history'.tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                            ),
                      Gap(24),
                      Obx(
                        () => ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: rideController.rideHistory.length,
                          itemBuilder: (context, index) {
                            final cabRide = rideController.rideHistory[index];
                            return GestureDetector(
                              onTap: () async {
                                await rideController.getSpecificRideDetail(
                                    rideId: cabRide.id);
                              },
                              child: Container(
                                padding: const EdgeInsets.only(
                                  left: 16,
                                  top: 16,
                                  bottom: 16,
                                  right: 10,
                                ),
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Start Column with dots and line
                                        Column(
                                          children: [
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.black,
                                              ),
                                            ),
                                            Container(
                                              width: 1,
                                              height: 30,
                                              color: Colors.black,
                                            ),
                                            Container(
                                              width: 8,
                                              height: 8,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),

                                        const Gap(8),

                                        // Address text column with Flexible width
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                cabRide.rideRequest
                                                        ?.pickupAddress ??
                                                    'Ruo do Engenheiro Carlos Bola 9, Aveiro 3810-702',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 14,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 600.0),
                                                  ],
                                                ),
                                              ),
                                              const Gap(12),
                                              Text(
                                                cabRide.rideRequest
                                                        ?.dropoffAddress ??
                                                    'Ruo do Engenheiro Carlos Bola 9, Aveiro 3810-702',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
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

                                        const Gap(6),

                                        // Price and arrow
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const Gap(8),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '€ ${cabRide.payToDriver?.toStringAsFixed(2) ?? "0.00"}',
                                                  style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16,
                                                    fontFamily:
                                                        'Red Hat Display',
                                                    fontVariations: <FontVariation>[
                                                      FontVariation(
                                                          'wght', 700.0),
                                                    ],
                                                  ),
                                                ),
                                                Gap(2),
                                                Text(
                                                  'Subscription'.tr,
                                                  style: TextStyle(
                                                    color:
                                                        const Color(0xFF777777),
                                                    fontSize: 10,
                                                    fontFamily: 'Open',
                                                    fontVariations: [
                                                      FontVariation(
                                                          'wght', 400.0),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const Gap(16),
                                            const Icon(
                                              Icons.arrow_forward_ios,
                                              size: 15,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.start,
                                    //   crossAxisAlignment:
                                    //       CrossAxisAlignment.center,
                                    //   children: [
                                    //     Row(
                                    //       mainAxisAlignment:
                                    //           MainAxisAlignment.start,
                                    //       children: [
                                    //         Column(
                                    //           children: [
                                    //             // Top dot
                                    //             Container(
                                    //               width: 8,
                                    //               height: 8,
                                    //               decoration:
                                    //                   const BoxDecoration(
                                    //                 shape: BoxShape.circle,
                                    //                 color: Colors.black,
                                    //               ),
                                    //             ),

                                    //             // Vertical line
                                    //             Container(
                                    //               width: 1,
                                    //               height:
                                    //                   30, // adjust height based on spacing
                                    //               color: Colors.black,
                                    //             ),

                                    //             // Bottom dot
                                    //             Container(
                                    //               width: 8,
                                    //               height: 8,
                                    //               decoration:
                                    //                   const BoxDecoration(
                                    //                 shape: BoxShape.circle,
                                    //                 color: Colors.black,
                                    //               ),
                                    //             ),
                                    //           ],
                                    //         ),
                                    //         Gap(8),
                                    //         Column(
                                    //           mainAxisAlignment:
                                    //               MainAxisAlignment.start,
                                    //           crossAxisAlignment:
                                    //               CrossAxisAlignment.start,
                                    //           children: [
                                    //             Text(
                                    //               cabRide.rideRequest
                                    //                       ?.pickupAddress ??
                                    //                   'Ruo do Engenheiro Carlos\nBola 9, Aveiro 3810-702',
                                    //               maxLines: 1,
                                    //               overflow:
                                    //                   TextOverflow.ellipsis,
                                    //               style: TextStyle(
                                    //                 color: Colors.black,
                                    //                 fontSize: 14,
                                    //                 fontFamily: 'Open',
                                    //                 fontVariations: [
                                    //                   FontVariation(
                                    //                       'wght', 600.0),
                                    //                 ],
                                    //               ),
                                    //             ),
                                    //             Gap(12),
                                    //             Text(
                                    //               cabRide.rideRequest
                                    //                       ?.dropoffAddress ??
                                    //                   'Ruo do Engenheiro Carlos\nBola 9, Aveiro 3810-702',
                                    //               maxLines: 1,
                                    //               overflow:
                                    //                   TextOverflow.ellipsis,
                                    //               style: TextStyle(
                                    //                 color: Colors.black,
                                    //                 fontSize: 14,
                                    //                 fontFamily: 'Open',
                                    //                 fontVariations: [
                                    //                   FontVariation(
                                    //                       'wght', 600.0),
                                    //                 ],
                                    //               ),
                                    //             ),
                                    //           ],
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     const Gap(6),
                                    //     Expanded(
                                    //       flex: 4,
                                    //       child: Row(
                                    //         mainAxisAlignment:
                                    //             MainAxisAlignment.end,
                                    //         crossAxisAlignment:
                                    //             CrossAxisAlignment.center,
                                    //         children: [
                                    //           const Gap(8),
                                    //           Flexible(
                                    //             child: Text(
                                    //               '${cabRide.payToDriver?.toStringAsFixed(2)} €' ??
                                    //                   '3.50 €',
                                    //               style: const TextStyle(
                                    //                 color: Colors.black,
                                    //                 fontSize: 16,
                                    //                 fontFamily:
                                    //                     'Red Hat Display',
                                    //                 fontVariations: <FontVariation>[
                                    //                   FontVariation(
                                    //                       'wght', 700.0)
                                    //                 ],
                                    //               ),
                                    //             ),
                                    //           ),
                                    //           const Gap(16),
                                    //           const Icon(
                                    //             Icons.arrow_forward_ios,
                                    //             size: 15,
                                    //           )
                                    //         ],
                                    //       ),
                                    //     ),
                                    //   ],
                                    // ),

                                    Gap(11),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Uprides ${cabRide.rideTypeId['name'] ?? 'Regular'}',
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
                                          rideController.formatDateTime(
                                                  cabRide.createdAt!) ??
                                              '28 Jun, 08:03',
                                          style: const TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 600.0)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Gap(11),
                                    Text(
                                      cabRide.status ?? 'Finished',
                                      style: TextStyle(
                                        color: cabRide.status?.toLowerCase() ==
                                                'completed'
                                            ? Colorx.primary
                                            : Color(0xffDD2025),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                    Gap(16),
                                    Divider(
                                      color: Color(0xffEEEEEE),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      rideController.isLoadingMore.value
                          ? const Gap(16)
                          : SizedBox.shrink(),
                      rideController.isLoadingMore.value
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Color.fromRGBO(24, 196, 184, 1),
                              ),
                            )
                          : SizedBox.shrink(),
                      const Gap(16),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildTabItem(String title, bool isSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.tr,
          overflow: TextOverflow.ellipsis,
          style: isSelected
              ? const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 700.0),
                  ],
                )
              : const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
        ),
        const Gap(4),
        if (isSelected)
          Container(
            height: 2,
            width: 24,
            color: const Color.fromRGBO(24, 196, 184, 1),
          ),
      ],
    );
  }
}
