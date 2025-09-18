import 'dart:developer';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:bold_driver/features/auth/veiw/pages/campaign.dart';
import 'package:bold_driver/features/help/view/document_screen/documents_view.dart';
import 'package:bold_driver/features/help/view/organization_vehicle_list.dart';
import 'package:bold_driver/features/help/view/vehicle_detail_view.dart';
import 'package:bold_driver/features/home/view/cancel_dialog_reason.dart';
import 'package:bold_driver/features/home/view/legal_view.dart';
import 'package:bold_driver/features/profile/view/edit_profile.dart';
import 'package:bold_driver/features/notifications/view/notifications_view.dart';
import 'package:bold_driver/features/home/view/offers.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/slide_to_act_code.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get/get.dart';
import 'package:bold_driver/features/home/view/priority.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:linear_timer/linear_timer.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:pinput/pinput.dart';
import '../../../util/background_location/map_buttons.dart';
import '../../../util/background_location/third_party_map_dialog.dart';
import '../../../util/location_service/location_banner_wrapper.dart';
import '../../refer_and_earn/view/refer_a_friend.dart';
import 'assignedListingVehicle_view.dart';
import 'rentals_view.dart';
import 'package:bold_driver/features/home/model/organization_list_vehicle.dart'
    as organization;

class Home extends StatelessWidget {
  Home({super.key});

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Obx(
      () => LocationBannerWrapper(
        child: Scaffold(
          backgroundColor: controller.driverStatus.value == 'OFFLINE'
              ? const Color.fromRGBO(247, 247, 247, 1)
              : null,
          drawer: Drawer(
            shape: RoundedRectangleBorder(),
            backgroundColor: Colors.white,
            child: Padding(
              padding: const EdgeInsets.only(
                top: 60.0,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Row(
                              children: [
                                // Container(
                                //   width: 50,
                                //   height: 50,
                                //   decoration: ShapeDecoration(
                                //     shape: RoundedRectangleBorder(
                                //       side: BorderSide(
                                //         width: 2.08,
                                //         strokeAlign:
                                //             BorderSide.strokeAlignCenter,
                                //         color: Colors.white,
                                //       ),
                                //       borderRadius: BorderRadius.circular(46),
                                //     ),
                                //     shadows: [
                                //       BoxShadow(
                                //         color: Color(0x19000000),
                                //         blurRadius: 10.39,
                                //         offset: Offset(0, 5.20),
                                //         spreadRadius: 0,
                                //       ),
                                //     ],
                                //   ),
                                //   child: ClipOval(
                                //     child: controller
                                //                     .authenticationController
                                //                     .newDriverModel
                                //                     .value
                                //                     .profilePic !=
                                //                 null &&
                                //             controller
                                //                 .authenticationController
                                //                 .newDriverModel
                                //                 .value
                                //                 .profilePic!
                                //                 .isNotEmpty
                                //         ? CachedNetworkImage(
                                //             imageUrl: controller
                                //                 .authenticationController
                                //                 .newDriverModel
                                //                 .value
                                //                 .profilePic!,
                                //             fit: BoxFit.cover,
                                //             placeholder: (context, url) =>
                                //                 Image.asset(demoImage),
                                //             errorWidget:
                                //                 (context, url, error) =>
                                //                     Image.asset(demoImage),
                                //           )
                                //         : Image.asset(
                                //             demoImage,
                                //             // Show dummy image if profilePhoto is null or empty
                                //             fit: BoxFit.cover,
                                //           ),
                                //   ),
                                // ),
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(
                                        width: 2.08,
                                        strokeAlign:
                                            BorderSide.strokeAlignCenter,
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(46),
                                    ),
                                    shadows: const [
                                      BoxShadow(
                                        color: Color(0x19000000),
                                        blurRadius: 10.39,
                                        offset: Offset(0, 5.20),
                                        spreadRadius: 0,
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: Builder(
                                      builder: (context) {
                                        final profilePic = controller
                                            .authenticationController
                                            .newDriverModel
                                            .value
                                            .profilePic;
                                        final fullName = controller
                                                .authenticationController
                                                .newDriverModel
                                                .value
                                                .fullName ??
                                            '';

                                        // Extract initials
                                        final initials = fullName.isNotEmpty
                                            ? fullName
                                                .trim()
                                                .split(' ')
                                                .map((e) => e.isNotEmpty
                                                    ? e[0].toUpperCase()
                                                    : '')
                                                .take(2)
                                                .join()
                                            : '?';

                                        if (profilePic != null &&
                                            profilePic.isNotEmpty) {
                                          return CachedNetworkImage(
                                            imageUrl: profilePic,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                CircleAvatar(
                                              child: Text(
                                                initials,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    CircleAvatar(
                                              child: Text(
                                                initials,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          );
                                        } else {
                                          return CircleAvatar(
                                            child: Text(
                                              initials,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                                const Gap(8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller
                                              .authenticationController
                                              .newDriverModel
                                              .value
                                              .fullName
                                              ?.capitalize ??
                                          'Adam larkin',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                    const Gap(5),
                                    Container(
                                      height: 24,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8),
                                      decoration: ShapeDecoration(
                                        color: const Color(0x1E18C4B8),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Visibility(
                                            visible: controller
                                                    .authenticationController
                                                    .newDriverModel
                                                    .value
                                                    .ratingCount !=
                                                0,
                                            child: Row(
                                              children: [
                                                Text.rich(
                                                  TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: '⭐️',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 700.0),
                                                          ],
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: controller
                                                                .authenticationController
                                                                .newDriverModel
                                                                .value
                                                                .rating
                                                                ?.toStringAsFixed(
                                                                    1) ??
                                                            '0.0',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Gap(13),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 13,
                                            width: 13,
                                            child: Image.asset(greyGemBig),
                                          ),
                                          Gap(4),
                                          GestureDetector(
                                            onTap: () {
                                              Get.to(() => Priority());
                                            },
                                            child: Text(
                                              'Rookie'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 12,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 600.0),
                                                ],
                                              ),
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
                          const Gap(6),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.only(
                                  top: 30, bottom: 28, left: 12, right: 9.5),
                              clipBehavior: Clip.antiAlias,
                              decoration: ShapeDecoration(
                                gradient: RadialGradient(
                                  center: Alignment(1.04, -0.00),
                                  radius: 1.54,
                                  colors: [
                                    const Color.fromRGBO(24, 196, 184, 1),
                                    const Color.fromRGBO(24, 196, 184, 0.33),
                                  ],
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                shadows: [
                                  BoxShadow(
                                    color: Color(0x0F000000),
                                    blurRadius: 7.47,
                                    offset: Offset(0, 3.74),
                                    spreadRadius: -1.87,
                                  ),
                                  BoxShadow(
                                    color: Color(0x19000000),
                                    blurRadius: 11.21,
                                    offset: Offset(0, 7.47),
                                    spreadRadius: -1.87,
                                  )
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Something new is coming soon.'.tr,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Gap(12),
                                  Image.asset(fuelComingSoon),
                                ],
                              ),
                            ),
                            // TODO: commented out for later user fuel card
                            // child: Container(
                            //   padding: const EdgeInsets.symmetric(
                            //     horizontal: 12,
                            //     vertical: 15,
                            //   ),
                            //   clipBehavior: Clip.antiAlias,
                            //   decoration: ShapeDecoration(
                            //     gradient: const RadialGradient(
                            //       center: Alignment(0.71, 0.77),
                            //       radius: 0.33,
                            //       colors: [
                            //         Color(0x5418C4B8),
                            //         Color(0xFF18C4B8),
                            //       ],
                            //     ),
                            //     shape: RoundedRectangleBorder(
                            //       borderRadius: BorderRadius.circular(16),
                            //     ),
                            //     shadows: const [
                            //       BoxShadow(
                            //         color: Color(0x0F000000),
                            //         blurRadius: 7.47,
                            //         offset: Offset(0, 3.74),
                            //         spreadRadius: -1.87,
                            //       ),
                            //       BoxShadow(
                            //         color: Color(0x19000000),
                            //         blurRadius: 11.21,
                            //         offset: Offset(0, 7.47),
                            //         spreadRadius: -1.87,
                            //       )
                            //     ],
                            //   ),
                            //   child: Column(
                            //     children: [
                            //       Row(
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.spaceBetween,
                            //         children: [
                            //           Expanded(
                            //             flex: 3,
                            //             child: Text(
                            //               'BOLD Fuel'.tr,
                            //               overflow: TextOverflow.ellipsis,
                            //               style: TextStyle(
                            //                 color: Colors.white,
                            //                 fontSize: 20,
                            //                 fontFamily: 'Open',
                            //                 fontVariations: [
                            //                   FontVariation('wght', 700.0),
                            //                 ],
                            //               ),
                            //             ),
                            //           ),
                            //           Expanded(
                            //             flex: 2,
                            //             child: GestureDetector(
                            //               onTap: () async {
                            //                 if (controller.gettingInfo.value) {
                            //                 } else {
                            //                   await controller
                            //                       .getNearbyFuelStations()
                            //                       .then(
                            //                     (value) {
                            //                       if (value) {
                            //                         Get.back();
                            //                         Get.to(() =>
                            //                             const NearbyFuelstationView());
                            //                       } else {
                            //                         showGetxSnackBar('Error',
                            //                             'Failed to get nearby fuel stations');
                            //                       }
                            //                     },
                            //                   );
                            //                 }
                            //               },
                            //               child: Obx(
                            //                 () => Container(
                            //                   padding: const EdgeInsets.all(4),
                            //                   decoration: ShapeDecoration(
                            //                     color: Colors.white.withOpacity(
                            //                         0.30000001192092896),
                            //                     shape: RoundedRectangleBorder(
                            //                         borderRadius:
                            //                             BorderRadius.circular(8)),
                            //                   ),
                            //                   child: controller.gettingInfo.value
                            //                       ? const Center(
                            //                           child:
                            //                               CircularProgressIndicator(
                            //                             color: Colors.white,
                            //                           ),
                            //                         )
                            //                       : Row(
                            //                           children: [
                            //                             SvgPicture.asset(
                            //                                 fuelStation),
                            //                             const Gap(2),
                            //                             Flexible(
                            //                               child: Text(
                            //                                 'Fuel Stations'.tr,
                            //                                 overflow: TextOverflow
                            //                                     .ellipsis,
                            //                                 style: TextStyle(
                            //                                   color: Colors.black,
                            //                                   fontSize: 10,
                            //                                   fontFamily:
                            //                                       'Red Hat Display',
                            //                                   fontVariations: [
                            //                                     FontVariation(
                            //                                         'wght',
                            //                                         600.0),
                            //                                   ],
                            //                                 ),
                            //                               ),
                            //                             ),
                            //                           ],
                            //                         ),
                            //                 ),
                            //               ),
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //       const Gap(15),
                            //       const Row(
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.spaceBetween,
                            //         children: [
                            //           Row(
                            //             children: [
                            //               Text(
                            //                 '€',
                            //                 style: TextStyle(
                            //                   color: Colors.white,
                            //                   fontSize: 12,
                            //                 ),
                            //               ),
                            //               Gap(4),
                            //               Text(
                            //                 '22418.13',
                            //                 style: TextStyle(
                            //                   color: Colors.white,
                            //                   fontSize: 12,
                            //                   fontFamily: 'Open',
                            //                   fontVariations: [
                            //                     FontVariation('wght', 700.0),
                            //                   ],
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //           Row(
                            //             children: [
                            //               Text(
                            //                 '€',
                            //                 style: TextStyle(
                            //                   color: Colors.white,
                            //                   fontSize: 12,
                            //                 ),
                            //               ),
                            //               Gap(4),
                            //               Text(
                            //                 '22418.13',
                            //                 style: TextStyle(
                            //                   color: Colors.white,
                            //                   fontSize: 12,
                            //                   fontFamily: 'Open',
                            //                   fontVariations: [
                            //                     FontVariation('wght', 700.0),
                            //                   ],
                            //                 ),
                            //               ),
                            //             ],
                            //           ),
                            //         ],
                            //       ),
                            //       const Gap(5),
                            //       const LinearProgressIndicator(
                            //         value: 0.3,
                            //         color: Color.fromRGBO(0, 0, 114, 1),
                            //         backgroundColor: Colors.white,
                            //       ),
                            //       const Gap(5),
                            //       Row(
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.spaceBetween,
                            //         children: [
                            //           Text(
                            //             'Fuel Utilised'.tr,
                            //             style: TextStyle(
                            //               color: Colors.black,
                            //               fontSize: 12,
                            //               fontFamily: 'Open',
                            //               fontVariations: [
                            //                 FontVariation('wght', 600.0),
                            //               ],
                            //             ),
                            //           ),
                            //           Text(
                            //             'Total Fuel'.tr,
                            //             textAlign: TextAlign.center,
                            //             style: TextStyle(
                            //               color: Colors.black,
                            //               fontSize: 12,
                            //               fontFamily: 'Open',
                            //               fontVariations: [
                            //                 FontVariation('wght', 600.0),
                            //               ],
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //       const Gap(24),
                            //       Row(
                            //         mainAxisAlignment:
                            //             MainAxisAlignment.spaceBetween,
                            //         children: [
                            //           const Text(
                            //             'UNANIME PLANET ORG.',
                            //             style: TextStyle(
                            //               color: Colors.white,
                            //               fontSize: 12,
                            //               fontFamily: 'Open',
                            //               fontVariations: [
                            //                 FontVariation('wght', 700.0),
                            //               ],
                            //             ),
                            //           ),
                            //           GestureDetector(
                            //             onTap: () {
                            //               Get.back();
                            //               Get.to(() => const QrscannerFuel());
                            //             },
                            //             child: Container(
                            //               padding: const EdgeInsets.symmetric(
                            //                   horizontal: 7, vertical: 4),
                            //               // clipBehavior: Clip.antiAlias,
                            //               decoration: BoxDecoration(
                            //                 color: Colors.white
                            //                     .withOpacity(0.20000000298023224),
                            //                 borderRadius:
                            //                     BorderRadius.circular(4),
                            //               ),
                            //               child: Row(
                            //                 children: [
                            //                   SvgPicture.asset(scan),
                            //                   const Gap(4),
                            //                   const Text(
                            //                     '+ Add fuel',
                            //                     style: TextStyle(
                            //                       color: Colors.white,
                            //                       fontSize: 8,
                            //                       fontFamily: 'Red Hat Display',
                            //                       fontVariations: [
                            //                         FontVariation('wght', 700.0),
                            //                       ],
                            //                     ),
                            //                   ),
                            //                 ],
                            //               ),
                            //             ),
                            //           ),
                            //         ],
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ),
                          const Gap(32),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 16.0,
                              right: 16.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                drawerTile(() {
                                  Scaffold.of(context).closeDrawer();
                                  Get.to(() => const ReferAFriendView());
                                }, 'Invite a Friend', referAndEarn),
                                usePersona
                                    ? SizedBox.shrink()
                                    : Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Gap(10),
                                          Divider(),
                                          Gap(10),
                                          drawerTile(() {
                                            Get.back();
                                            Get.to(() => const DocumentsView());
                                          }, 'Documents', documentsIcon),
                                        ],
                                      ),

                                Obx(
                                  () => controller
                                              .authenticationController
                                              .newDriverModel
                                              .value
                                              .organizationId !=
                                          null
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Gap(10),
                                            Divider(),
                                            Gap(10),
                                            drawerTile(() async {
                                              Get.back();
                                              if (controller
                                                      .authenticationController
                                                      .newDriverModel
                                                      .value
                                                      .vehicleId ==
                                                  null) {
                                                controller
                                                    .organizationVehiclePage
                                                    .value = 1;
                                                controller
                                                    .organizationVehicleListData
                                                    .clear();
                                                controller
                                                        .selectedVehicleForRide
                                                        .value =
                                                    organization.Result();
                                                await controller
                                                    .getOrganizationVehicleList(
                                                        page: controller
                                                            .organizationVehiclePage
                                                            .value);
                                                Get.to(() =>
                                                    OrganizationVehicleList());
                                              } else {
                                                await controller.getVehicleInfo(
                                                    vehicleId: controller
                                                        .authenticationController
                                                        .newDriverModel
                                                        .value
                                                        .vehicleId
                                                        .toString());
                                                if (controller
                                                        .vehicleInfo
                                                        .value
                                                        .data
                                                        ?.assignmentDetails
                                                        ?.id ==
                                                    null) {
                                                  controller
                                                      .organizationVehiclePage
                                                      .value = 1;
                                                  controller
                                                      .organizationVehicleListData
                                                      .clear();
                                                  controller
                                                          .selectedVehicleForRide
                                                          .value =
                                                      organization.Result();
                                                  await controller
                                                      .getOrganizationVehicleList(
                                                          page: controller
                                                              .organizationVehiclePage
                                                              .value);
                                                  Get.to(() =>
                                                      OrganizationVehicleList());
                                                } else {
                                                  Get.to(() =>
                                                      const VehicleDetails());
                                                }
                                              }
                                            }, 'Manage Vehicles',
                                                manageVehicleIcon),
                                          ],
                                        )
                                      : SizedBox.shrink(),
                                ),
                                Gap(10),
                                Divider(),
                                Gap(10),
                                drawerTile(() {
                                  Get.back();
                                  Get.to(() => const CampaignView());
                                }, 'Promotions', promotionIcon),
                                Gap(10),
                                Divider(),
                                Gap(10),
                                drawerTile(() async {
                                  Get.back();
                                  controller.page.value = 1;
                                  controller.page.refresh();
                                  controller.selectedVehicleType.value = null;
                                  controller.selectedFuelType.value = null;
                                  controller.selectedSortOption.value = null;
                                  controller.selectedAreaOption.value = null;
                                  await Future.wait([
                                    controller.newGetRentalsListing(),
                                    controller.newGetAssignedVehicle(),
                                    controller.getListingsCities(),
                                    controller.getFuelTypesList(),
                                  ]).then((results) async {
                                    bool rentalsResult = results[0];
                                    bool assignedVehicleResult = results[1];
                                    bool listingsCitiesResult = results[2];

                                    if (rentalsResult &&
                                        assignedVehicleResult &&
                                        listingsCitiesResult) {
                                      final assignedVehicle =
                                          controller.newAssignedVehicle.value;
                                      if (assignedVehicle
                                                  .assignmentDetails?.id !=
                                              null &&
                                          controller
                                                  .authenticationController
                                                  .newDriverModel
                                                  .value
                                                  .vehicleId !=
                                              null) {
                                        Get.to(() =>
                                            const AssignedlistingvehicleView());
                                      } else {
                                        Get.to(() => const RentalsView());
                                      }
                                    } else {
                                      if (!rentalsResult) {
                                        print("Error getting rentals listing");
                                      }
                                      if (!assignedVehicleResult) {
                                        print("Error getting assigned vehicle");
                                      }
                                      if (!listingsCitiesResult) {
                                        print("Error getting listings cities");
                                      }
                                    }
                                  });
                                }, 'Vehicle Listings', vehicleListingIcon),
                                Gap(10),
                                Divider(),
                                Gap(10),
                                drawerTile(() {
                                  Get.back();
                                  Get.to(() => const LegalView());
                                }, 'Legal'.tr, legalIcon),
                                Gap(10),
                                Divider(),
                                Gap(10),
                                drawerTile(() {
                                  Get.back();
                                  Get.to(() => const EditProfileView());
                                }, 'Profile Settings', ''),
                                // GestureDetector(
                                //   onTap: () {
                                //     Get.back();
                                //     Get.to(() => const ReportIssueView());
                                //   },
                                //   child: Text(
                                //     'Report issue'.tr,
                                //     style: TextStyle(
                                //       color: Color(0xFF18C4B8),
                                //       fontSize: 12,
                                //       fontFamily: 'Red Hat Display',
                                //       decoration: TextDecoration.underline,
                                //       decorationColor: Color(0xFF18C4B8),
                                //       fontVariations: [
                                //         FontVariation('wght', 600.0),
                                //       ],
                                //     ),
                                //   ),
                                // )
                              ],
                            ),
                          ),
                          // const Spacer(),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      const Divider(),
                      Obx(
                        () => GestureDetector(
                          onTap: () async {
                            if (controller.logoutLoader.value) {
                              return; // Prevent multiple taps
                            }

                            controller.logoutLoader.value = true;
                            try {
                              if (controller.driverStatus.value == 'OFFLINE') {
                                controller.authenticationController
                                    .logOutWithTokenExpire();
                              } else if (controller.driverStatus.value ==
                                      'ONLINE' &&
                                  controller.activeTripId.value.isNotEmpty) {
                                Get.back();
                                controller.authenticationController
                                    .logOutWithTokenExpire();
                              } else {
                                Get.back();
                                await controller.putUpdateDriverStatus(
                                    longitude: controller
                                        .initialPosition.value.longitude,
                                    latitude: controller
                                        .initialPosition.value.latitude,
                                    online: false,
                                    showMessage: false,
                                    logout: true);
                                controller.authenticationController
                                    .logOutWithTokenExpire();
                              }
                            } finally {
                              controller.logoutLoader.value = false;
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 24,
                              left: 16,
                              right: 16,
                              bottom: 10,
                            ),
                            child: controller.logoutLoader.value
                                ? CircularProgressIndicator(
                                    color: Colors.black,
                                  )
                                : Row(
                                    children: [
                                      SvgPicture.asset(logout),
                                      const Gap(8),
                                      Text(
                                        'Logout'.tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: <FontVariation>[
                                            FontVariation('wght', 500.0),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          key: scaffoldKey,
          extendBodyBehindAppBar: true,
          extendBody: true,
          appBar: controller.driverStatus.value == 'OFFLINE'
              ? AppBar(
                  surfaceTintColor: Colors.white,
                  backgroundColor: Colors.white,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: GestureDetector(
                      onTap: () {
                        scaffoldKey.currentState?.openDrawer();
                      },
                      child: const Icon(Icons.menu),
                    ),
                  ),
                  centerTitle: true,
                  title: Text(
                    'UPrides',
                    style: TextStyle(
                      color: const Color(0xFF18C4B8),
                      fontSize: 24,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: GestureDetector(
                        onTap: () {
                          log('pressed');
                          controller.notificationController.currentPage.value =
                              1;
                          controller.notificationController.currentPage
                              .refresh();
                          controller.notificationController
                              .getAllNotifications();
                          controller.notificationController
                              .getAllConversations();
                          Get.to(() => const NotificationsView());
                        },
                        child: currentEnv == Environment.prod
                            ? SvgPicture.asset(notificationIcon)
                            : Badge(
                                backgroundColor:
                                    controller.isSocketConnected.value
                                        ? Colors.green
                                        : Colors.red,
                                child: SvgPicture.asset(notificationIcon),
                              ),
                      ),
                    ),
                  ],
                )
              : PreferredSize(
                  preferredSize: controller.isExpandedContainer.value
                      ? Size.fromHeight(Get.height / 2.4)
                      : const Size.fromHeight(kToolbarHeight),
                  child: Align(
                    alignment: controller.isExpandedContainer.value
                        ? Alignment.topCenter
                        : Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: controller.isExpandedContainer.value
                          ? Padding(
                              padding:
                                  const EdgeInsets.only(top: kToolbarHeight),
                              child: GestureDetector(
                                onTap: () {
                                  controller.isExpandedContainer.value =
                                      !controller.isExpandedContainer.value;
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 1200),
                                  curve: Curves.easeOutExpo,
                                  // height: Get.height / 3,
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(16),
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFF191919),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(24),
                                        topRight: Radius.circular(24),
                                        bottomLeft: Radius.circular(40),
                                        bottomRight: Radius.circular(40),
                                      ),
                                    ),
                                    shadows: [
                                      BoxShadow(
                                        color: Color(0x1E000000),
                                        blurRadius: 33,
                                        offset: Offset(4, 4),
                                        spreadRadius: 0,
                                      )
                                    ],
                                  ),
                                  child: controller.pagesLength.value == 1
                                      ? Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {},
                                                    child: Icon(
                                                      Icons
                                                          .keyboard_arrow_left_sharp,
                                                      color: Color.fromRGBO(
                                                          24, 196, 184, 0.4),
                                                      size: 32,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 6,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        'Yesterday’s earnings'
                                                            .tr,
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 20,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0),
                                                          ],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  Gap(12),
                                                  Center(
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 24,
                                                          vertical: 8),
                                                      decoration:
                                                          ShapeDecoration(
                                                        color: const Color(
                                                            0xFF18C4B8),
                                                        shape:
                                                            RoundedRectangleBorder(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(32),
                                                        ),
                                                      ),
                                                      child: Text(
                                                        '€ ${controller.homeDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(2) ?? '0.00'}',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 20,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 700),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Gap(12),
                                                  Center(
                                                    child: Text(
                                                      'Trip Highlights'.tr,
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 14,
                                                        fontFamily: 'Open',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 600),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Gap(12),
                                                  Row(
                                                    children: [
                                                      Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          SizedBox(
                                                            child:
                                                                CircularPercentIndicator(
                                                              lineWidth: 8,
                                                              reverse: true,
                                                              radius: 35.0,
                                                              percent: (controller
                                                                              .homeDriverAnalytics
                                                                              .value
                                                                              .data
                                                                              ?.weeklySummary
                                                                              ?.totalTrips
                                                                              ?.toDouble() ??
                                                                          0) >
                                                                      0
                                                                  ? (controller
                                                                              .homeDriverAnalytics
                                                                              .value
                                                                              .data
                                                                              ?.weeklySummary
                                                                              ?.totalAccepted ??
                                                                          0) /
                                                                      (controller
                                                                              .homeDriverAnalytics
                                                                              .value
                                                                              .data
                                                                              ?.weeklySummary
                                                                              ?.totalTrips ??
                                                                          0)
                                                                  : 0.0,
                                                              backgroundColor:
                                                                  const Color
                                                                      .fromRGBO(
                                                                      230,
                                                                      230,
                                                                      230,
                                                                      1),
                                                              progressColor:
                                                                  const Color
                                                                      .fromRGBO(
                                                                      24,
                                                                      196,
                                                                      184,
                                                                      1),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 45,
                                                            child: AutoSizeText(
                                                              controller.getWeeklyPerformanceRatingWithoutEmoji(
                                                                  controller
                                                                          .homeDriverAnalytics
                                                                          .value
                                                                          .data
                                                                          ?.weeklySummary
                                                                          ?.totalAccepted ??
                                                                      0,
                                                                  controller
                                                                          .homeDriverAnalytics
                                                                          .value
                                                                          .data
                                                                          ?.weeklySummary
                                                                          ?.totalTrips ??
                                                                      0),
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              maxLines: 1,
                                                              minFontSize: 6,
                                                              maxFontSize: 14,
                                                              style: TextStyle(
                                                                color: Colorx
                                                                    .primary,
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Open',
                                                                fontVariations: [
                                                                  FontVariation(
                                                                      'wght',
                                                                      700.0),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Gap(12),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            spacing: 16,
                                                            children: [
                                                              Text(
                                                                'Rides received'
                                                                    .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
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
                                                              Text(
                                                                '${controller.homeDriverAnalytics.value.data?.weeklySummary?.totalTrips ?? '00'}',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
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
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            spacing: 16,
                                                            children: [
                                                              Text(
                                                                'Rides accepted'
                                                                    .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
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
                                                              Text(
                                                                '${controller.homeDriverAnalytics.value.data?.weeklySummary?.totalAccepted ?? '00'}',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .white,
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
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                  Gap(2),
                                                  GestureDetector(
                                                    onTap: () {
                                                      controller.selectedIndex
                                                          .value = 1;
                                                      controller.selectedIndex
                                                          .refresh();
                                                    },
                                                    child: Center(
                                                      child: Text(
                                                        'View Summary'.tr,
                                                        style: TextStyle(
                                                          color: Color.fromRGBO(
                                                              24, 196, 184, 1),
                                                          fontSize: 12,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 400.0),
                                                          ],
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                          decorationColor:
                                                              Color.fromRGBO(24,
                                                                  196, 184, 1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () async {
                                                      log('Increment');
                                                      controller.homeFromDate
                                                              .value =
                                                          DateTime.now();
                                                      controller.homeFromDate
                                                          .refresh();
                                                      controller.homeToDate
                                                              .value =
                                                          DateTime.now();
                                                      controller.homeToDate
                                                          .refresh();
                                                      await controller
                                                          .getHomeDriverAnalytics(
                                                              controller
                                                                  .homeFromDate
                                                                  .value,
                                                              controller
                                                                  .homeToDate
                                                                  .value);
                                                      controller
                                                          .pagesLength.value++;
                                                      controller.pagesLength
                                                          .refresh();
                                                    },
                                                    child: Icon(
                                                      Icons
                                                          .keyboard_arrow_right_sharp,
                                                      color: Color.fromRGBO(
                                                          24, 196, 184, 1),
                                                      size: 32,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                      : controller.pagesLength.value == 2
                                          ? Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () async {
                                                          log('decrement');
                                                          controller
                                                              .homeFromDate
                                                              .value = DateTime
                                                                  .now()
                                                              .subtract(
                                                                  Duration(
                                                                      days: 1));
                                                          controller
                                                              .homeFromDate
                                                              .refresh();
                                                          controller.homeToDate
                                                              .value = DateTime
                                                                  .now()
                                                              .subtract(
                                                                  Duration(
                                                                      days: 1));
                                                          controller.homeToDate
                                                              .refresh();
                                                          await controller
                                                              .getHomeDriverAnalytics(
                                                                  controller
                                                                      .homeFromDate
                                                                      .value,
                                                                  controller
                                                                      .homeToDate
                                                                      .value);
                                                          controller.pagesLength
                                                              .value--;
                                                          controller.pagesLength
                                                              .refresh();
                                                        },
                                                        child: Icon(
                                                          Icons
                                                              .keyboard_arrow_left_sharp,
                                                          color: Color.fromRGBO(
                                                              24,
                                                              196,
                                                              184,
                                                              0.4),
                                                          size: 32,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 7,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text(
                                                            'Today’s earnings'
                                                                .tr,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 20,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      Gap(12),
                                                      Center(
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      24,
                                                                  vertical: 8),
                                                          decoration:
                                                              ShapeDecoration(
                                                            color:
                                                                Color.fromRGBO(
                                                                    24,
                                                                    196,
                                                                    184,
                                                                    1),
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          32),
                                                            ),
                                                          ),
                                                          child: Text(
                                                            '€ ${controller.homeDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(2) ?? '0.00'}',
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 20,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    700.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(14),
                                                      Center(
                                                        child: Text(
                                                          'completed_ride_appbar'
                                                              .trParams({
                                                            'ridesCount': (controller
                                                                        .homeDriverAnalytics
                                                                        .value
                                                                        .data
                                                                        ?.weeklySummary
                                                                        ?.totalCompleted ??
                                                                    0)
                                                                .toString(),
                                                          }),
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 18,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  400.0),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(16),
                                                      Center(
                                                        child: Text(
                                                          'Last Trip: +0 points'
                                                              .tr,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 18,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  400.0),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(15),
                                                      GestureDetector(
                                                        onTap: () {
                                                          controller
                                                              .selectedIndex
                                                              .value = 1;
                                                          controller
                                                              .selectedIndex
                                                              .refresh();
                                                        },
                                                        child: Center(
                                                          child: Text(
                                                            'View Summary'.tr,
                                                            style: TextStyle(
                                                              color: Color
                                                                  .fromRGBO(
                                                                      24,
                                                                      196,
                                                                      184,
                                                                      1),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  Color
                                                                      .fromRGBO(
                                                                          24,
                                                                          196,
                                                                          184,
                                                                          1),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          log('Increment');
                                                          controller.pagesLength
                                                              .value++;
                                                          controller.pagesLength
                                                              .refresh();
                                                        },
                                                        child: Icon(
                                                          Icons
                                                              .keyboard_arrow_right_sharp,
                                                          color: Color.fromRGBO(
                                                              24, 196, 184, 1),
                                                          size: 32,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          log('decrement');
                                                          controller.pagesLength
                                                              .value--;
                                                          controller.pagesLength
                                                              .refresh();
                                                        },
                                                        child: Icon(
                                                          Icons
                                                              .keyboard_arrow_left_sharp,
                                                          color: Color.fromRGBO(
                                                              24,
                                                              196,
                                                              184,
                                                              0.4),
                                                          size: 32,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 6,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Container(
                                                            padding: EdgeInsets
                                                                .symmetric(
                                                                    horizontal:
                                                                        12,
                                                                    vertical:
                                                                        8),
                                                            decoration:
                                                                ShapeDecoration(
                                                              color: Color
                                                                  .fromRGBO(
                                                                      24,
                                                                      196,
                                                                      184,
                                                                      1),
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            32),
                                                              ),
                                                            ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              children: [
                                                                SizedBox(
                                                                  width: 24,
                                                                  height: 24,
                                                                  child: Image
                                                                      .asset(
                                                                          greyGemBig),
                                                                ),
                                                                Gap(8),
                                                                Text(
                                                                  '0 points',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Colors
                                                                        .white,
                                                                    fontSize:
                                                                        14,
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
                                                      Gap(16),
                                                      Center(
                                                        child: Text(
                                                          'Rookie'.tr,
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 20,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  600.0),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(24),
                                                      LinearProgressIndicator(
                                                        minHeight: 8,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(8),
                                                        value: 0.0,
                                                        color: Colorx.primary,
                                                        backgroundColor:
                                                            Color.fromRGBO(
                                                                36, 36, 36, 1),
                                                      ),
                                                      Gap(24),
                                                      Center(
                                                        child: Text(
                                                          'Weekly bonus: Finish 65 rides to earn €200'
                                                              .tr,
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  400.0),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(8),
                                                      Center(
                                                        child: Text.rich(
                                                          TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    'Earn 50 more points to reach '
                                                                        .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: const Color(
                                                                      0xFFA2A2A2),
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
                                                              TextSpan(
                                                                text: 'Roadster'
                                                                    .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: const Color(
                                                                      0xFF18C4B8),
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
                                                          textAlign:
                                                              TextAlign.center,
                                                        ),
                                                      ),
                                                      Gap(17),
                                                      Center(
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            Get.to(() =>
                                                                Priority());
                                                          },
                                                          child: Text(
                                                            'See progress'.tr,
                                                            style: TextStyle(
                                                              color: Color
                                                                  .fromRGBO(
                                                                      24,
                                                                      196,
                                                                      184,
                                                                      1),
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                              decoration:
                                                                  TextDecoration
                                                                      .underline,
                                                              decorationColor:
                                                                  Color
                                                                      .fromRGBO(
                                                                          24,
                                                                          196,
                                                                          184,
                                                                          1),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          log('Increment');
                                                        },
                                                        child: Icon(
                                                          Icons
                                                              .keyboard_arrow_right_sharp,
                                                          color: Color.fromRGBO(
                                                              24, 196, 184, 1),
                                                          size: 32,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                ),
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () {
                                    scaffoldKey.currentState?.openDrawer();
                                  },
                                  style: IconButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor: Colors.white),
                                  icon: const Icon(Icons.menu),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    log('pressed');
                                    controller.pagesLength.value = 2;
                                    controller.pagesLength.refresh();
                                    controller.isExpandedContainer.value =
                                        !controller.isExpandedContainer.value;
                                  },
                                  child: Container(
                                    decoration: ShapeDecoration(
                                      color: const Color(0xFF18C4B8),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(64),
                                      ),
                                      shadows: [
                                        BoxShadow(
                                          color: Color(0x26000000),
                                          blurRadius: 33,
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        )
                                      ],
                                    ),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 28, vertical: 12),
                                    child: Text(
                                      '€ ${controller.homeDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(2) ?? '0.00'}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    log('pressed');
                                    controller.notificationController
                                        .currentPage.value = 1;
                                    controller
                                        .notificationController.currentPage
                                        .refresh();
                                    controller.notificationController
                                        .getAllNotifications();
                                    controller.notificationController
                                        .getAllConversations();
                                    Get.to(() => const NotificationsView());
                                  },
                                  style: IconButton.styleFrom(
                                      elevation: 0,
                                      backgroundColor: Colors.white),
                                  icon: currentEnv == Environment.prod
                                      ? SvgPicture.asset(notificationIcon)
                                      : Badge(
                                          backgroundColor:
                                              controller.isSocketConnected.value
                                                  ? Colors.green
                                                  : Colors.red,
                                          child: SvgPicture.asset(
                                              notificationIcon),
                                        ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
          body: controller.driverStatus.value == 'ONLINE' &&
                  (controller.notAcceptedNotification.value ||
                      controller.gotRideNotification.value ||
                      controller.isRideAccepted.value)
              ? Stack(
                  alignment: Alignment.center,
                  children: [
                    Obx(
                      () => GoogleMap(
                        fortyFiveDegreeImageryEnabled: true,
                        zoomControlsEnabled: false,
                        onMapCreated: controller.onRideMapCreated,
                        initialCameraPosition: CameraPosition(
                          target: controller.initialPosition.value,
                          zoom: 17.9,
                        ),
                        markers: controller.rideMarkers,
                        polylines: controller.polylines,
                        myLocationEnabled: false,
                        myLocationButtonEnabled: false,
                      ),
                    ),
                    Positioned(
                        bottom: 110,
                        right: 20,
                        child: MapButtons(
                          origin: Coords(
                              controller.initialPosition.value.latitude,
                              controller.initialPosition.value.longitude),
                          destination: controller.isRideStart.value == true
                              ? Coords(
                                  controller.dropoffLocation.value.latitude,
                                  controller.dropoffLocation.value.longitude)
                              : Coords(controller.pickupLocation.value.latitude,
                                  controller.pickupLocation.value.longitude),
                        )),
                    controller.isRideStart.value
                        ? SizedBox.shrink()
                        : Positioned(
                            left: 16,
                            right: 16,
                            bottom: 40,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: IconButton(
                                    onPressed: () {
                                      print('pressed');
                                    },
                                    icon: const Icon(Icons.map_rounded),
                                    color: Colors.black,
                                    // Set the color of the icon here
                                    iconSize: 30.0,
                                    // Adjust the size of the icon if needed
                                    tooltip:
                                        'Open Map', // Optional tooltip on hover
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: IconButton(
                                    onPressed: () async {
                                      print('pressedssss');
                                      await controller.animateToUserLocation();
                                    },
                                    icon: const Icon(Icons.my_location_rounded),
                                    color: Colors.black,
                                    // You can set the color of the icon here
                                    iconSize: 30.0,
                                    // Adjust the size of the icon if needed
                                    tooltip:
                                        'Go to Current Location', // Optional tooltip on hover
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ],
                )
              : Stack(
                  children: [
                    Obx(() => controller.driverStatus.value == 'ONLINE' &&
                            (controller.notAcceptedNotification.value ==
                                    false ||
                                controller.gotRideNotification.value == false ||
                                controller.isRideAccepted.value == false)
                        ? GoogleMap(
                            fortyFiveDegreeImageryEnabled: true,
                            zoomControlsEnabled: false,
                            onMapCreated: controller.onMapCreated,
                            initialCameraPosition: CameraPosition(
                              target: controller.initialPosition.value,
                              zoom: 17.9,
                            ),
                            markers: controller.markers,
                            circles: controller.circles,
                            myLocationEnabled: false,
                            myLocationButtonEnabled: false,
                          )
                        : const Align(
                            alignment: Alignment.topCenter,
                            child: Column(
                              children: [
                                Gap(150),
                                Image(
                                  image: AssetImage(homescreenimage),
                                  height: 207,
                                  width: 271,
                                ),
                              ],
                            ),
                          )),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            children: [
                              Obx(
                                () => controller.driverStatus.value == 'ONLINE'
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: IconButton(
                                              onPressed: () {
                                                print('pressed');
                                              },
                                              icon:
                                                  const Icon(Icons.map_rounded),
                                              color: Colors.black,
                                              // Set the color of the icon here
                                              iconSize: 30.0,
                                              // Adjust the size of the icon if needed
                                              tooltip:
                                                  'Open Map', // Optional tooltip on hover
                                            ),
                                          ),
                                          Align(
                                            alignment: Alignment.centerRight,
                                            child: IconButton(
                                              onPressed: () async {
                                                print('pressedssss');
                                                await controller
                                                    .animateToUserLocation();
                                              },
                                              icon: const Icon(
                                                  Icons.my_location_rounded),
                                              color: Colors.black,
                                              // You can set the color of the icon here
                                              iconSize: 30.0,
                                              // Adjust the size of the icon if needed
                                              tooltip:
                                                  'Go to Current Location', // Optional tooltip on hover
                                            ),
                                          ),
                                        ],
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              Obx(
                                () => controller.driverStatus.value == 'ONLINE'
                                    ? const Gap(10)
                                    : const SizedBox.shrink(),
                              ),
                              Obx(
                                () => (controller
                                                .authenticationController
                                                .newDriverModel
                                                .value
                                                .vehicleId ??
                                            '')
                                        .isEmpty
                                    ? Column(
                                        children: [
                                          Text(
                                            'You can’t go online without a vehicle.'
                                                .tr,
                                            style: TextStyle(
                                              color: const Color(0xFFEA4335),
                                              fontSize: 12,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: [
                                                FontVariation('wght', 400.0),
                                              ],
                                            ),
                                          ),
                                          Gap(8),
                                          SlideAction(
                                            sliderRotate: false,
                                            elevation: 0,
                                            innerColor: Colorx.primary,
                                            outerColor: Colors.white,
                                            onSubmit: () async {
                                              showSnackBar(
                                                  Get.context!,
                                                  'You don\'t have any vehicle assigned'
                                                      .tr);
                                              return false;
                                            },
                                            height: 56,
                                            sliderButtonIcon: Center(
                                              child: Icon(
                                                Icons
                                                    .keyboard_double_arrow_right,
                                                color: Colors.white,
                                              ),
                                            ),
                                            child: Center(
                                              child: Text(
                                                'Swipe to go online'.tr,
                                                style: TextStyle(
                                                  color: Color(0xFFDD2025),
                                                  fontSize: 20,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 600.0),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : SlideAction(
                                        sliderRotate: false,
                                        elevation:
                                            controller.driverStatus.value ==
                                                    'OFFLINE'
                                                ? 0
                                                : 2,
                                        outerColor: Colors.white,
                                        innerColor:
                                            controller.driverStatus.value ==
                                                    'OFFLINE'
                                                ? Colorx.primary
                                                : Colors.red,
                                        reversed:
                                            controller.driverStatus.value ==
                                                    'OFFLINE'
                                                ? false
                                                : true,
                                        height: 56,
                                        sliderButtonIcon: const Center(
                                            child: Icon(
                                          Icons.keyboard_double_arrow_right,
                                          color: Colors.white,
                                        )),
                                        revesedSliderButtonIcon: const Center(
                                            child: Icon(
                                          Icons.keyboard_double_arrow_left,
                                          color: Colors.white,
                                        )),
                                        child: controller.statusLoader.value
                                            ? const Center(
                                                child:
                                                    CircularProgressIndicator())
                                            : controller.driverStatus.value ==
                                                    'OFFLINE'
                                                ? Center(
                                                    child: Text(
                                                      'Swipe to go online'.tr,
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFFA3E7E3),
                                                        fontSize: 20,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 600.0),
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                : Center(
                                                    child: Text(
                                                      'Swipe to go offline'.tr,
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFFDD2025),
                                                        fontSize: 20,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 600.0),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                        onSubmit: () async {
                                          log('pressed');
                                          if (controller
                                                      .authenticationController
                                                      .newDriverModel
                                                      .value
                                                      .organizationId ==
                                                  null ||
                                              controller
                                                      .authenticationController
                                                      .newDriverModel
                                                      .value
                                                      .vehicleId ==
                                                  null) {
                                            showSnackBar(
                                                Get.context!,
                                                'You dont have assigned vehicle'
                                                    .tr);
                                          } else {
                                            if (controller.statusLoader.value) {
                                              return;
                                            }
                                            if (controller.driverStatus.value ==
                                                'ONLINE') {
                                              await controller
                                                  .putUpdateDriverStatus(
                                                      longitude: controller
                                                          .initialPosition
                                                          .value
                                                          .longitude,
                                                      latitude: controller
                                                          .initialPosition
                                                          .value
                                                          .latitude,
                                                      online: false)
                                                  .then((value) {
                                                if (value) {
                                                  controller.driverStatus
                                                      .value = 'OFFLINE';
                                                }
                                              });
                                            } else {
                                              await controller
                                                  .putUpdateDriverStatus(
                                                      longitude: controller
                                                          .initialPosition
                                                          .value
                                                          .longitude,
                                                      latitude: controller
                                                          .initialPosition
                                                          .value
                                                          .latitude,
                                                      online: true)
                                                  .then((value) {
                                                if (value) {
                                                  controller.driverStatus
                                                      .value = 'ONLINE';
                                                }
                                              });
                                            }
                                          }
                                        },
                                      ),
                              ),
                              const Gap(10),
                              Obx(
                                () => controller.driverStatus.value == 'ONLINE'
                                    ? GestureDetector(
                                        onTap: () {
                                          Get.to(() => const OffersScreen());
                                        },
                                        child: Card(
                                          color: Colors.white,
                                          child: Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/svg/offer.svg',
                                                  height: 48,
                                                  width: 48,
                                                ),
                                                const Gap(10),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Offers'.tr,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16,
                                                        fontVariations: <FontVariation>[
                                                          FontVariation(
                                                              'wght', 600.0)
                                                        ],
                                                      ),
                                                    ),
                                                    Text(
                                                      'Explore exclusive deals'
                                                          .tr,
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color:
                                                            Color(0xFF777777),
                                                        fontVariations: <FontVariation>[
                                                          FontVariation(
                                                              'wght', 600.0)
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const Spacer(),
                                                const Icon(
                                                  Icons.arrow_forward_ios,
                                                  color: Color.fromARGB(
                                                      255, 119, 119, 119),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                        ),
                        controller.driverStatus.value == 'ONLINE'
                            ? const SizedBox.shrink()
                            : SizedBox(
                                height: Get.height * 0.34,
                                child: const EarningsScreen(),
                              ),
                      ],
                    ),
                  ],
                ),
          bottomSheet: controller.gotRideNotification.value ||
                  controller.isRideAccepted.value
              ? controller.isJumpStart.value &&
                      controller.isNormalRide.value == false
                  ? _buildJumpBottomSheet()
                  : controller.isNormalRide.value &&
                          controller.isJumpStart.value == false
                      ? _buildNormalRideBottomSheet()
                      : controller.isNormalRide.value == false &&
                              controller.isJumpStart.value == false &&
                              controller.isJumpStartConnection.value == false
                          ? _buildPackagesRideBottomSheet()
                          : _buildJumpStartConnectionBottomSheet()
              : null,
        ),
      ),
    );
  }

  InkWell drawerTile(void Function()? onTapped, String title, String svgPath) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTapped,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  color: const Color(0x1418C4B8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: svgPath.isEmpty
                    ? Icon(Icons.settings, color: Colorx.primary)
                    : SvgPicture.asset(svgPath),
              ),
              Gap(8),
              Text(
                title.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
            ],
          ),
          Container(
            width: 12,
            height: 24,
            child: Icon(
              Icons.keyboard_arrow_right,
              color: Colorx.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJumpStartConnectionBottomSheet() {
    final controller = Get.find<HomeController>();
    return Obx(
      () => Container(
        color: Colors.white,
        height: 320,
        child: SingleChildScrollView(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              color: Colors.white,
              // height: Get.size.height * 0.42,
              child: Column(
                children: [
                  LinearTimer(
                    forward: false,
                    duration: const Duration(
                      seconds: 30,
                    ),
                    color: const Color(0xFF18C4B8),
                    minHeight: 10.0,
                    onTimerEnd: () {
                      print('timer end');
                      controller.notAcceptedNotification.value = false;
                      controller.gotRideNotification.value = false;
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '${(controller.jumpstartConnectionNotificationRide.value.mapData!.duration! / 60).ceil()} min | ${controller.jumpstartConnectionNotificationRide.value.mapData!.distanceInKm!}km',
                              style: const TextStyle(
                                color: Color(0xFF18C4B8),
                                fontSize: 24,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 700.0)
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration:
                                  const BoxDecoration(color: Color(0xFFEEEEEE)),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${controller.jumpstartConnectionNotificationRide.value.distanceFare!.toString()}\$ - Net',
                                    style: const TextStyle(
                                      color: Color(0xFF111111),
                                      fontSize: 18,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: <FontVariation>[
                                        FontVariation('wght', 700.0)
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Gap(10),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 20,
                                              height: 20,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(),
                                              child: SvgPicture.asset(pickup),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(
                                                      width: double.infinity,
                                                      child: Text(
                                                        'Jumpstart Location',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: double.infinity,
                                                      child: Text(
                                                        controller
                                                                .jumpstartConnectionNotificationRide
                                                                .value
                                                                .mapData!
                                                                .dropoffAddress ??
                                                            '64, HI Street Road, New Delhi',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 500.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      // const SizedBox(height: 20),
                                      // const SizedBox(
                                      //   height: 20.0,
                                      //   child: VerticalDivider(
                                      //     color: Colors.black,
                                      //   ),
                                      // ),
                                      // Row(
                                      //   mainAxisSize: MainAxisSize.min,
                                      //   mainAxisAlignment:
                                      //       MainAxisAlignment.start,
                                      //   crossAxisAlignment:
                                      //       CrossAxisAlignment.center,
                                      //   children: [
                                      //     Container(
                                      //       width: 20,
                                      //       height: 20,
                                      //       clipBehavior:
                                      //           Clip.antiAlias,
                                      //       decoration:
                                      //           const BoxDecoration(),
                                      //       child: SvgPicture.asset(
                                      //           dropoff),
                                      //     ),
                                      //     const SizedBox(width: 8),
                                      //     Expanded(
                                      //       child: Container(
                                      //         child: Column(
                                      //           mainAxisSize:
                                      //               MainAxisSize.min,
                                      //           mainAxisAlignment:
                                      //               MainAxisAlignment
                                      //                   .center,
                                      //           crossAxisAlignment:
                                      //               CrossAxisAlignment
                                      //                   .start,
                                      //           children: [
                                      //             SizedBox(
                                      //               width:
                                      //                   double.infinity,
                                      //               child: Text(
                                      //                 'Drop off',
                                      //                 style: TextStyle(
                                      //                   color: Color(
                                      //                       0xFF999999),
                                      //                   fontSize: 14,
                                      //                   fontFamily:
                                      //                       'Open',
                                      //                   fontVariations: <FontVariation>[
                                      //                     FontVariation(
                                      //                         'wght',
                                      //                         600.0)
                                      //                   ],
                                      //                 ),
                                      //               ),
                                      //             ),
                                      //             SizedBox(
                                      //               width:
                                      //                   double.infinity,
                                      //               child: Text(
                                      //                 controller
                                      //                         .currentNotificationRide
                                      //                         .value
                                      //                         .ride!
                                      //                         .dropoffAddress ??
                                      //                     'New Delhi, Railway Station',
                                      //                 style: TextStyle(
                                      //                   color: Color(
                                      //                       0xFF111111),
                                      //                   fontSize: 14,
                                      //                   fontFamily:
                                      //                       'Red Hat Display',
                                      //                   fontVariations: <FontVariation>[
                                      //                     FontVariation(
                                      //                         'wght',
                                      //                         500.0)
                                      //                   ],
                                      //                 ),
                                      //               ),
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ],
                                      // ),
                                      const Gap(16),
                                      Text(
                                        controller
                                                .jumpstartConnectionNotificationRide
                                                .value
                                                .serviceData!
                                                .vin ??
                                            'JH 01AQ 2219',
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 600.0),
                                          ],
                                        ),
                                      ),
                                      const Gap(2),
                                      Text(
                                        controller
                                                .jumpstartConnectionNotificationRide
                                                .value
                                                .serviceData!
                                                .model ??
                                            'Ford Mustang GT 440',
                                        style: const TextStyle(
                                          color: Color(0xFF777777),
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
                                const Gap(10),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Image.asset(jumpStartImage),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Gap(16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Service Type ',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFF18C4B8),
                                        shape: OvalBorder(),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'JUMP START',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                // Text(
                                //   'Pet friendly',
                                //   style: TextStyle(
                                //     color: Colors.black,
                                //     fontSize: 14,
                                //     fontFamily: 'Red Hat Display',
                                //     fontVariations: [
                                //       FontVariation('wght', 700.0),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                          ],
                        ),
                        const Gap(21),
                        FilledButton(
                            onPressed: () async {
                              log('message is ${controller.jumpstartConnectionNotificationRide.value.rideId}');
                              await controller
                                  .acceptJumpStartConnection(
                                rideId: controller
                                        .jumpstartConnectionNotificationRide
                                        .value
                                        .rideId ??
                                    '',
                              )
                                  .then(
                                (value) {
                                  if (value == true) {
                                    controller.isRideAccepted.value = false;
                                    controller.isRideAccepted.refresh();
                                    controller.isJumpStart.value = false;
                                    controller.isJumpStart.refresh();
                                    controller.isNormalRide.value = false;
                                    controller.isNormalRide.refresh();
                                    controller.gotRideNotification.value =
                                        false;
                                    controller.gotRideNotification.refresh();
                                  }
                                },
                              );
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              fixedSize: Size(Get.size.width, 56),
                              side: const BorderSide(
                                color: Color.fromRGBO(
                                    24, 196, 184, 1), // Border color
                                width: 2.0, // Border width
                              ),
                            ),
                            child: const Text(
                              "Connect",
                              style: TextStyle(
                                color: Color.fromRGBO(24, 196, 184, 1),
                              ),
                            )),
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        )),
      ),
    );
  }

  Widget _buildJumpBottomSheet() {
    final controller = Get.find<HomeController>();
    return Obx(
      () => Container(
        color: Colors.white,
        height: 320,
        child: SingleChildScrollView(
          child: controller.isRideAccepted.value == false
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      color: Colors.white,
                      // height: Get.size.height * 0.42,
                      child: Column(
                        children: [
                          LinearTimer(
                            forward: false,
                            duration: const Duration(
                              seconds: 30,
                            ),
                            color: const Color(0xFF18C4B8),
                            minHeight: 10.0,
                            onTimerEnd: () {
                              print('timer end');
                              controller.notAcceptedNotification.value = false;
                              controller.gotRideNotification.value = false;
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 16.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '${(controller.jumpstartNotificationRide.value.mapData!.duration! / 60).ceil()} min | ${controller.jumpstartNotificationRide.value.mapData!.distanceInKm!}km',
                                      style: const TextStyle(
                                        color: Color(0xFF18C4B8),
                                        fontSize: 24,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 700.0)
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFEEEEEE)),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            '${controller.jumpstartNotificationRide.value.distanceFare!.toString()}\$ - Net',
                                            style: const TextStyle(
                                              color: Color(0xFF111111),
                                              fontSize: 18,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 700.0)
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: double.infinity,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 20,
                                                      height: 20,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration:
                                                          const BoxDecoration(),
                                                      child: SvgPicture.asset(
                                                          pickup),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Container(
                                                        child: Column(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            const SizedBox(
                                                              width: double
                                                                  .infinity,
                                                              child: Text(
                                                                'Jumpstart Location',
                                                                style:
                                                                    TextStyle(
                                                                  color: Color(
                                                                      0xFF999999),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Open',
                                                                  fontVariations: <FontVariation>[
                                                                    FontVariation(
                                                                        'wght',
                                                                        600.0)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: double
                                                                  .infinity,
                                                              child: Text(
                                                                controller
                                                                        .jumpstartNotificationRide
                                                                        .value
                                                                        .mapData!
                                                                        .dropoffAddress ??
                                                                    '64, HI Street Road, New Delhi',
                                                                style:
                                                                    const TextStyle(
                                                                  color: Color(
                                                                      0xFF111111),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Red Hat Display',
                                                                  fontVariations: <FontVariation>[
                                                                    FontVariation(
                                                                        'wght',
                                                                        500.0)
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              const Gap(16),
                                              Text(
                                                controller
                                                        .jumpstartNotificationRide
                                                        .value
                                                        .jumpstartData!
                                                        .body!
                                                        .vin ??
                                                    'JH 01AQ 2219',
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
                                              const Gap(2),
                                              Text(
                                                controller
                                                        .jumpstartNotificationRide
                                                        .value
                                                        .jumpstartData!
                                                        .body!
                                                        .model ??
                                                    'Ford Mustang GT 440',
                                                style: const TextStyle(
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
                                          ),
                                        ),
                                        const Gap(10),
                                        Expanded(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Image.asset(jumpStartImage),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Gap(16),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const Text(
                                              'Service Type ',
                                              style: TextStyle(
                                                color: Color(0xFF111111),
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: <FontVariation>[
                                                  FontVariation('wght', 500.0)
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Container(
                                              width: 6,
                                              height: 6,
                                              decoration: const ShapeDecoration(
                                                color: Color(0xFF18C4B8),
                                                shape: OvalBorder(),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            const Text(
                                              'JUMP START',
                                              style: TextStyle(
                                                color: Color(0xFF111111),
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: <FontVariation>[
                                                  FontVariation('wght', 500.0)
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const Gap(21),
                                FilledButton(
                                  onPressed: () async {
                                    // await controller
                                    //     .acceptRide(
                                    //   rideId: controller
                                    //       .jumpstartNotificationRide
                                    //       .value
                                    //       .rideId!,
                                    //   rideType: controller
                                    //       .jumpstartNotificationRide
                                    //       .value
                                    //       .rideType!,
                                    // )
                                    //     .then(
                                    //   (value) {
                                    //     if (value == true) {
                                    //       controller.isRideAccepted.value =
                                    //           true;
                                    //       // controller.setPolyline();
                                    //     } else {
                                    //       print('error');
                                    //       Get.back();
                                    //     }
                                    //   },
                                    // );
                                  },
                                  style: FilledButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    fixedSize: Size(Get.size.width, 56),
                                    side: const BorderSide(
                                      color: Color.fromRGBO(
                                          24, 196, 184, 1), // Border color
                                      width: 2.0, // Border width
                                    ),
                                  ),
                                  child: const Text(
                                    "Accept",
                                    style: TextStyle(
                                      color: Color.fromRGBO(24, 196, 184, 1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                )
              : Container(
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 24.0,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Profile image
                            const CircleAvatar(
                              radius: 30,
                              backgroundImage: AssetImage(
                                  demoImage), // Replace with network image or asset
                            ),
                            const SizedBox(width: 12),
                            // User info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Obx(
                                    () => Text(
                                      controller.jumpstartNotificationRide.value
                                              .jumpstartData?.user?.fullName ??
                                          "Ashlynn Stanton",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 18,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const Row(
                                    children: [
                                      Icon(Icons.star,
                                          color: Colors.yellow, size: 16),
                                      SizedBox(width: 4),
                                      Text(
                                        '4.8 ',
                                        style: TextStyle(
                                          color: Color(0xFF777777),
                                          fontSize: 15,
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
                            ),
                            const Gap(5),
                            // Message and Call icons
                            Container(
                              width: 40,
                              height: 40,
                              padding: const EdgeInsets.all(10.0),
                              decoration: const BoxDecoration(
                                  color: Color.fromRGBO(238, 238, 238, 1),
                                  shape: BoxShape.circle),
                              child: SvgPicture.asset(
                                messageIcon,
                                color: Colors.black,
                              ),
                            ),
                            const Gap(16),
                            Container(
                              width: 40,
                              height: 40,
                              padding: const EdgeInsets.all(10.0),
                              decoration: const BoxDecoration(
                                color: Color.fromRGBO(238, 238, 238, 1),
                                shape: BoxShape.circle,
                              ),
                              child: SvgPicture.asset(
                                phone,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: double.infinity,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 20,
                                              height: 20,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(),
                                              child: SvgPicture.asset(pickup),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Container(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    const SizedBox(
                                                      width: double.infinity,
                                                      child: Text(
                                                        'Jumpstart Location',
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      width: double.infinity,
                                                      child: Text(
                                                        controller
                                                                .jumpstartNotificationRide
                                                                .value
                                                                .mapData!
                                                                .dropoffAddress ??
                                                            '64, HI Street Road, New Delhi',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 500.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const Gap(16),
                                      Text(
                                        controller
                                                .jumpstartNotificationRide
                                                .value
                                                .jumpstartData
                                                ?.body
                                                ?.vin ??
                                            'JH 01AQ 2219',
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 600.0),
                                          ],
                                        ),
                                      ),
                                      const Gap(2),
                                      Text(
                                        controller
                                                .jumpstartNotificationRide
                                                .value
                                                .jumpstartData
                                                ?.body
                                                ?.model ??
                                            'Ford Mustang GT 440',
                                        style: const TextStyle(
                                          color: Color(0xFF777777),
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
                                // Gap(10),
                                // Expanded(
                                //   child: Column(
                                //     mainAxisAlignment: MainAxisAlignment.end,
                                //     children: [
                                //       Image.asset(jumpStartImage),
                                //     ],
                                //   ),
                                // ),
                              ],
                            ),
                            const Gap(16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Text(
                                      'Service Type ',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFF18C4B8),
                                        shape: OvalBorder(),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'JUMP START',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                // Text(
                                //   'Pet friendly',
                                //   style: TextStyle(
                                //     color: Colors.black,
                                //     fontSize: 14,
                                //     fontFamily: 'Red Hat Display',
                                //     fontVariations: [
                                //       FontVariation('wght', 700.0),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        // Bottom button
                        FilledButton(
                            onPressed: controller.isDriverArrived.value == false
                                ? () {}
                                : () {},
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  const Color.fromRGBO(238, 238, 238, 1),
                              fixedSize: Size(Get.size.width, 56),
                            ),
                            child: const Text(
                              "Cancel",
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildPackagesRideBottomSheet() {
    final controller = Get.find<HomeController>();
    return Obx(
      () => Container(
        color: Colors.white,
        height: 320,
        child: SingleChildScrollView(
          child: controller.isRideAccepted.value == false
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      color: Colors.white,
                      // height: Get.size.height * 0.42,
                      child: Column(
                        children: [
                          LinearTimer(
                            forward: false,
                            duration: const Duration(
                              seconds: 30,
                            ),
                            color: const Color(0xFF18C4B8),
                            minHeight: 10.0,
                            onTimerEnd: () {
                              print('timer end');
                              controller.notAcceptedNotification.value = false;
                              controller.gotRideNotification.value = false;
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 16.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      '3 min | ${(controller.packagesNotificationRide.value.ride!.packageRide!.distanceInMeters! / 1000).toStringAsFixed(2)}km',
                                      style: const TextStyle(
                                        color: Color(0xFF18C4B8),
                                        fontSize: 24,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 700.0)
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      decoration: const BoxDecoration(
                                          color: Color(0xFFEEEEEE)),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            '15kg | €50',
                                            style: TextStyle(
                                              color: Color(0xFF111111),
                                              fontSize: 18,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 700.0)
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(10),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration:
                                                      const BoxDecoration(),
                                                  child:
                                                      SvgPicture.asset(pickup),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Container(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        const SizedBox(
                                                          width:
                                                              double.infinity,
                                                          child: Text(
                                                            'Pick up',
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF999999),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: <FontVariation>[
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0)
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          width:
                                                              double.infinity,
                                                          child: Text(
                                                            controller
                                                                    .packagesNotificationRide
                                                                    .value
                                                                    .ride!
                                                                    .packageRide!
                                                                    .pickupAddress ??
                                                                '64, HI Street Road, New Delhi',
                                                            style:
                                                                const TextStyle(
                                                              color: Color(
                                                                  0xFF111111),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Red Hat Display',
                                                              fontVariations: <FontVariation>[
                                                                FontVariation(
                                                                    'wght',
                                                                    500.0)
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // const SizedBox(height: 20),
                                          const SizedBox(
                                            height: 20.0,
                                            child: VerticalDivider(
                                              color: Colors.black,
                                            ),
                                          ),
                                          ListView.builder(
                                            shrinkWrap: true,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            itemCount: controller
                                                .packagesNotificationRide
                                                .value
                                                .ride!
                                                .packages!
                                                .length,
                                            itemBuilder: (context, index) {
                                              final packageInfo = controller
                                                  .packagesNotificationRide
                                                  .value
                                                  .ride!
                                                  .packages![index];
                                              final isLastPackage = index ==
                                                  controller
                                                          .packagesNotificationRide
                                                          .value
                                                          .ride!
                                                          .packages!
                                                          .length -
                                                      1;
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        width: 20,
                                                        height: 20,
                                                        clipBehavior:
                                                            Clip.antiAlias,
                                                        decoration:
                                                            const BoxDecoration(),
                                                        child: isLastPackage
                                                            ? Image.asset(
                                                                dropoffEnd)
                                                            : Image.asset(
                                                                directionIcon
                                                                    .elementAt(
                                                                        index),
                                                              ),
                                                        // child: SvgPicture.asset(dropoff),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Expanded(
                                                        child: Container(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              SizedBox(
                                                                width: double
                                                                    .infinity,
                                                                child: Text(
                                                                  'Drop off ${index + 1}',
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Color(
                                                                        0xFF999999),
                                                                    fontSize:
                                                                        14,
                                                                    fontFamily:
                                                                        'Open',
                                                                    fontVariations: <FontVariation>[
                                                                      FontVariation(
                                                                          'wght',
                                                                          600.0)
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                width: double
                                                                    .infinity,
                                                                child: Text(
                                                                  packageInfo
                                                                          .deliveryAddress ??
                                                                      'New Delhi, Railway Station',
                                                                  style:
                                                                      const TextStyle(
                                                                    color: Color(
                                                                        0xFF111111),
                                                                    fontSize:
                                                                        14,
                                                                    fontFamily:
                                                                        'Red Hat Display',
                                                                    fontVariations: <FontVariation>[
                                                                      FontVariation(
                                                                          'wght',
                                                                          500.0)
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  !isLastPackage
                                                      ? const SizedBox(
                                                          height: 20.0,
                                                          child:
                                                              VerticalDivider(
                                                            color: Colors.black,
                                                          ),
                                                        )
                                                      : const SizedBox.shrink(),
                                                ],
                                              );
                                            },
                                          ),
                                          // Row(
                                          //   mainAxisSize: MainAxisSize.min,
                                          //   mainAxisAlignment:
                                          //       MainAxisAlignment.start,
                                          //   crossAxisAlignment:
                                          //       CrossAxisAlignment.center,
                                          //   children: [
                                          //     Container(
                                          //       width: 20,
                                          //       height: 20,
                                          //       clipBehavior: Clip.antiAlias,
                                          //       decoration: const BoxDecoration(),
                                          //       child: SvgPicture.asset(dropoff),
                                          //     ),
                                          //     const SizedBox(width: 8),
                                          //     Expanded(
                                          //       child: Container(
                                          //         child: Column(
                                          //           mainAxisSize: MainAxisSize.min,
                                          //           mainAxisAlignment:
                                          //               MainAxisAlignment.center,
                                          //           crossAxisAlignment:
                                          //               CrossAxisAlignment.start,
                                          //           children: [
                                          //             SizedBox(
                                          //               width: double.infinity,
                                          //               child: Text(
                                          //                 'Drop off',
                                          //                 style: TextStyle(
                                          //                   color: Color(0xFF999999),
                                          //                   fontSize: 14,
                                          //                   fontFamily: 'Open',
                                          //                   fontVariations: <FontVariation>[
                                          //                     FontVariation(
                                          //                         'wght', 600.0)
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //             SizedBox(
                                          //               width: double.infinity,
                                          //               child: Text(
                                          //                 controller
                                          //                         .packagesNotificationRide
                                          //                         .value
                                          //                         .ride!
                                          //                         .packages!
                                          //                         .lastOrNull!
                                          //                         .deliveryAddress ??
                                          //                     'New Delhi, Railway Station',
                                          //                 style: TextStyle(
                                          //                   color: Color(0xFF111111),
                                          //                   fontSize: 14,
                                          //                   fontFamily:
                                          //                       'Red Hat Display',
                                          //                   fontVariations: <FontVariation>[
                                          //                     FontVariation(
                                          //                         'wght', 500.0)
                                          //                   ],
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //           ],
                                          //         ),

                                          //       ),
                                          //     ),
                                          //   ],
                                          // ),
                                          const Gap(14),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              const Text(
                                                'Economy ',
                                                style: TextStyle(
                                                  color: Color(0xFF111111),
                                                  fontSize: 14,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: <FontVariation>[
                                                    FontVariation('wght', 500.0)
                                                  ],
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Container(
                                                width: 6,
                                                height: 6,
                                                decoration:
                                                    const ShapeDecoration(
                                                  color: Color(0xFF18C4B8),
                                                  shape: OvalBorder(),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              const Text(
                                                'Carolina',
                                                style: TextStyle(
                                                  color: Color(0xFF111111),
                                                  fontSize: 14,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: <FontVariation>[
                                                    FontVariation('wght', 500.0)
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(10),
                                    Expanded(child: Image.asset(packageImage)),
                                  ],
                                ),
                                const Gap(21),
                                FilledButton(
                                    onPressed: () async {
                                      // showGetxSnackBar(
                                      //     'Id of package',
                                      //     controller.packagesNotificationRide
                                      //         .value.ride!.packageRide!.id!);
                                      // await controller
                                      //     .acceptRide(
                                      //   rideId: controller
                                      //       .packagesNotificationRide
                                      //       .value
                                      //       .ride!d
                                      //       .packageRide!
                                      //       .id!,
                                      //   rideType: controller
                                      //       .packagesNotificationRide
                                      //       .value
                                      //       .rideType!,
                                      // )
                                      //     .then(
                                      //   (value) {
                                      //     if (value == true) {
                                      //       controller.isRideAccepted.value =
                                      //           true;
                                      //       // controller.setPolyline();
                                      //     } else {
                                      //       print('error');
                                      //       Get.back();
                                      //     }
                                      //   },
                                      // );
                                    },
                                    style: FilledButton.styleFrom(
                                      fixedSize: Size(Get.size.width, 56),
                                    ),
                                    child: const Text("Accept")),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 24.0,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          // Profile image
                          const CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage(
                                demoImage), // Replace with network image or asset
                          ),
                          const SizedBox(width: 12),
                          // User info
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Ashlynn Stanton",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Color(0xFF111111),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.star,
                                        color: Colors.yellow, size: 16),
                                    SizedBox(width: 4),
                                    Text(
                                      '4.8 ',
                                      style: TextStyle(
                                        color: Color(0xFF777777),
                                        fontSize: 15,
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
                          ),
                          const Gap(5),
                          // Message and Call icons
                          Container(
                            width: 40,
                            height: 40,
                            padding: const EdgeInsets.all(10.0),
                            decoration: const BoxDecoration(
                                color: Color.fromRGBO(238, 238, 238, 1),
                                shape: BoxShape.circle),
                            child: SvgPicture.asset(
                              messageIcon,
                              color: Colors.black,
                            ),
                          ),
                          const Gap(16),
                          Container(
                            width: 40,
                            height: 40,
                            padding: const EdgeInsets.all(10.0),
                            decoration: const BoxDecoration(
                              color: Color.fromRGBO(238, 238, 238, 1),
                              shape: BoxShape.circle,
                            ),
                            child: SvgPicture.asset(
                              phone,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: const BoxDecoration(),
                                  child: SvgPicture.asset(pickup),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Container(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const SizedBox(
                                          width: double.infinity,
                                          child: Text(
                                            'Pick up',
                                            style: TextStyle(
                                              color: Color(0xFF999999),
                                              fontSize: 14,
                                              fontFamily: 'Open',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 600.0)
                                              ],
                                            ),
                                          ),
                                        ),
                                        Obx(
                                          () => Text(
                                            controller
                                                    .currentAcceptedPackageRide
                                                    .value
                                                    .ride!
                                                    .pickupAddress ??
                                                '64, HI Street Road, New Delhi',
                                            style: const TextStyle(
                                              color: Color(0xFF111111),
                                              fontSize: 14,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 500.0)
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // const SizedBox(height: 20),
                          const SizedBox(
                            height: 20.0,
                            child: VerticalDivider(
                              color: Colors.black,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 20,
                                height: 20,
                                clipBehavior: Clip.antiAlias,
                                decoration: const BoxDecoration(),
                                child: SvgPicture.asset(dropoff),
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Drop off',
                                      style: TextStyle(
                                        color: Color(0xFF999999),
                                        fontSize: 14,
                                        fontFamily: 'Open',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        'New Delhi, Railway Station',
                                        style: TextStyle(
                                          color: Color(0xFF111111),
                                          fontSize: 14,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: <FontVariation>[
                                            FontVariation('wght', 500.0)
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const Gap(14),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text(
                                'Economy ',
                                style: TextStyle(
                                  color: Color(0xFF111111),
                                  fontSize: 14,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 500.0)
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const ShapeDecoration(
                                  color: Color(0xFF18C4B8),
                                  shape: OvalBorder(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Carolina',
                                style: TextStyle(
                                  color: Color(0xFF111111),
                                  fontSize: 14,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 500.0)
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Bottom button
                      Opacity(
                        opacity: controller.isDriverArrived.value == false
                            ? 0.5
                            : 1.0,
                        child: FilledButton(
                            onPressed: controller.isDriverArrived.value == false
                                ? () {}
                                : () {},
                            style: FilledButton.styleFrom(
                              fixedSize: Size(Get.size.width, 56),
                            ),
                            child: controller.isDriverArrived.value == false
                                ? const Text("En-route")
                                : const Text("Arriving")),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildNormalRideBottomSheet() {
    final controller = Get.find<HomeController>();
    return Obx(
      () {
        final stops =
            controller.activeTripData.value.data?.rideRequest?.optimizedStops ??
                [];

        String getInitials(String? fullName) {
          if (fullName == null || fullName.trim().isEmpty) return '';

          List<String> names = fullName
              .trim()
              .split(' ')
              .where((name) => name.isNotEmpty)
              .toList();

          if (names.isEmpty) return '';
          if (names.length == 1) {
            return names[0].isNotEmpty ? names[0][0].toUpperCase() : '';
          }

          String firstInitial = names[0].isNotEmpty ? names[0][0] : '';
          String secondInitial = names[1].isNotEmpty ? names[1][0] : '';

          return (firstInitial + secondInitial).toUpperCase();
        }

        final profileUrl =
            controller.activeTripData.value.data?.customerInfo?.profilePic ??
                '';
        final fullName =
            controller.activeTripData.value.data?.customerInfo?.fullName ?? '';

        return SingleChildScrollView(
          child: controller.isRideAccepted.value == false &&
                  controller.activeTripData.value.data != null &&
                  controller.activeTripData.value.data?.rideRequest != null
              ? Container(
                  color: Colors.white,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Obx(
                        () => LinearTimer(
                          forward: false,
                          duration: Duration(
                            seconds: controller.timer.value,
                          ),
                          color: const Color(0xFF18C4B8),
                          minHeight: 8.0,
                          onUpdate: () async {
                            final now = DateTime.now();
                            final tripData =
                                controller.activeTripData.value.data;
                            debugPrint(
                                '⏳ Requested at: ${tripData?.requestedAt}');
                            debugPrint(
                                '⏳ Time left to respond: ${tripData?.timeLeftToRespond} seconds');
                            if (tripData?.requestedAt != null &&
                                tripData?.timeLeftToRespond != null) {
                              final createdAt =
                                  tripData!.requestedAt!.toLocal();
                              final leftToRespondSeconds =
                                  tripData.timeLeftToRespond!;
                              final elapsedSeconds =
                                  now.difference(createdAt).inSeconds;
                              final remainingSeconds =
                                  leftToRespondSeconds - elapsedSeconds;

                              debugPrint('⏳ Requested at: $createdAt');
                              debugPrint(
                                  '⏳ Time left to respond: $leftToRespondSeconds seconds');
                              debugPrint('⏳ Elapsed: $elapsedSeconds seconds');
                              debugPrint(
                                  '⏳ Remaining: $remainingSeconds seconds');

                              if (remainingSeconds > 0) {
                                debugPrint(
                                    '⏳ keep the timer $remainingSeconds');
                              } else {
                                debugPrint(
                                    '⏳ ride need to cancel ============');
                                if (controller.isSoundPlay.value) {
                                  controller.isSoundPlay.value = false;
                                  controller.isSoundPlay.refresh();
                                }

                                if (!controller.isAppInForeground.value) {
                                  controller.isTimerEnded.value = true;
                                }

                                if (controller.isRideAccepted.value) return;

                                controller.notAcceptedNotification.value =
                                    false;
                                controller.gotRideNotification.value = false;

                                if (controller.isTimerEnded.value) {
                                  controller.locationSocket?.off(
                                      'ride_${controller.activeTripId.value}');
                                  controller.activeTripId.value = '';
                                  controller.activeTripId.refresh();
                                  controller.isTimerEnded.value = false;
                                }
                                await Future.doWhile(() async {
                                  if (controller.isRideAccepted.value ||
                                      controller.isTimerEnded.value) {
                                    return false;
                                  }
                                  debugPrint(
                                      "⏳ Waiting... checking if loader is still active (${controller.buttonLoader.value})");
                                  await Future.delayed(
                                      const Duration(milliseconds: 200));
                                  return controller.buttonLoader.value;
                                });

                                if (controller.isRideAccepted.value ||
                                    controller.isTimerEnded.value) {
                                  return;
                                }

                                Future.delayed(const Duration(seconds: 2), () {
                                  if (controller.isRideAccepted.value ||
                                      controller.isTimerEnded.value) {
                                    return;
                                  }

                                  if (controller.buttonLoader.value) return;

                                  controller
                                      .acceptNormallRide(
                                    rideReqId: controller.activeTripId.value,
                                    isAccept: false,
                                    isTimeOut: true,
                                    eta: 0.0,
                                    distance: 0.0,
                                  )
                                      .then((value) {
                                    controller.locationSocket?.off(
                                        'ride_${controller.activeTripId.value}');
                                    controller.activeTripId.value = '';
                                    controller.activeTripId.refresh();
                                    debugPrint(
                                        '✅ ride rejected and socket off ');
                                    controller.notAcceptedNotification.value =
                                        false;
                                    controller.gotRideNotification.value =
                                        false;
                                    controller
                                        .authenticationController.storageBox
                                        .remove('backgroundRideData');
                                    controller
                                        .authenticationController.storageBox
                                        .remove('backgroundRideId');
                                  });
                                });
                              }
                            } else {
                              debugPrint(
                                  '⚠️ Trip data or timeLeftToRespond is null.');
                            }
                          },
                          onTimerEnd: () async {
                            controller.isSoundPlay.value = false;
                            controller.isSoundPlay.refresh();
                            if (!controller.isAppInForeground.value) {
                              controller.isTimerEnded.value = true;
                            }
                            if (controller.isRideAccepted.value) return;

                            controller.notAcceptedNotification.value = false;
                            controller.gotRideNotification.value = false;

                            if (controller.isTimerEnded.value) {
                              controller.locationSocket?.off(
                                  'ride_${controller.activeTripId.value}');
                              controller.activeTripId.value = '';
                              controller.activeTripId.refresh();
                              controller.isTimerEnded.value = false;
                              return;
                            }

                            await Future.doWhile(() async {
                              if (controller.isRideAccepted.value ||
                                  controller.isTimerEnded.value) {
                                return false;
                              }
                              debugPrint(
                                  "⏳ Waiting... checking if loader is still active (${controller.buttonLoader.value})");
                              await Future.delayed(
                                  const Duration(milliseconds: 200));
                              return controller.buttonLoader.value;
                            });

                            if (controller.isRideAccepted.value ||
                                controller.isTimerEnded.value) {
                              return;
                            }

                            Future.delayed(const Duration(seconds: 2), () {
                              if (controller.isRideAccepted.value ||
                                  controller.isTimerEnded.value) {
                                return;
                              }

                              if (controller.buttonLoader.value) return;

                              controller
                                  .acceptNormallRide(
                                rideReqId: controller.activeTripId.value,
                                isAccept: false,
                                isTimeOut: true,
                                eta: 0.0,
                                distance: 0.0,
                              )
                                  .then((value) {
                                controller.locationSocket?.off(
                                    'ride_${controller.activeTripId.value}');
                                controller.activeTripId.value = '';
                                controller.activeTripId.refresh();
                                debugPrint('✅ ride rejected and socket off ');
                                controller.notAcceptedNotification.value =
                                    false;
                                controller.gotRideNotification.value = false;
                                controller.authenticationController.storageBox
                                    .remove('backgroundRideData');
                                controller.authenticationController.storageBox
                                    .remove('backgroundRideId');
                              });
                            });
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 16.0),
                        child: Column(
                          children: [
                            Visibility(
                              visible: false,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  GestureDetector(
                                    onTap: () async {
                                      if (controller.buttonLoader.value) return;
                                      controller
                                          .acceptNormallRide(
                                        rideReqId:
                                            controller.activeTripId.value,
                                        isAccept: false,
                                        isTimeOut: false,
                                        eta: 0.0,
                                        distance: 0.0,
                                      )
                                          .then((value) {
                                        controller.isSoundPlay.value = false;
                                        controller.locationSocket?.off(
                                            'ride_${controller.activeTripId.value}');
                                        controller.activeTripId.value = '';
                                        controller.activeTripId.refresh();
                                        debugPrint(
                                            '✅ ride rejected and socket off ');
                                        controller.notAcceptedNotification
                                            .value = false;
                                        controller.gotRideNotification.value =
                                            false;
                                      });
                                    },
                                    child: Icon(
                                      Icons.close,
                                      size: 26,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Visibility(
                              visible: false,
                              child: Gap(15),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  '${((controller.activeTripData.value.data?.rideRequest?.totalEta ?? 0) / 60).round().toStringAsFixed(1)} min | ${((controller.activeTripData.value.data?.rideRequest?.distanceInMeters ?? 0) / 1000).toStringAsFixed(1)}km',
                                  style: const TextStyle(
                                    color: Color(0xFF18C4B8),
                                    fontSize: 24,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: <FontVariation>[
                                      FontVariation('wght', 700.0)
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 17, vertical: 6.5),
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFFEEEEEE),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        '€${(controller.activeTripData.value.data?.payToDriver ?? 0).toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          color: Color(0xFF111111),
                                          fontSize: 18,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: <FontVariation>[
                                            FontVariation('wght', 700.0)
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Gap(10),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            width: double.infinity,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration:
                                                      const BoxDecoration(),
                                                  child:
                                                      Image.asset(pickupStart),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.rideRequest
                                                                ?.pickupAddress ??
                                                            '64, HI Street Road, New Delhi',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Pick up location'.tr,
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          // Show all stops if any
                                          if (stops.isNotEmpty)
                                            for (int i = 0;
                                                i < stops.length;
                                                i++) ...[
                                              const SizedBox(
                                                height: 20.0,
                                                child: VerticalDivider(
                                                  color: Colors.black,
                                                ),
                                              ),
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    width: 20,
                                                    height: 20,
                                                    clipBehavior:
                                                        Clip.antiAlias,
                                                    decoration:
                                                        const BoxDecoration(),
                                                    child: Image.asset(
                                                        directionIcon[
                                                            i]), // Replace with your stop SVG
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          stops[i].address ??
                                                              'New Delhi, Railway Station',
                                                          style: TextStyle(
                                                            color: const Color(
                                                                0xFF111111),
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Red Hat Display',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght', 600.0)
                                                            ],
                                                          ),
                                                        ),
                                                        Text(
                                                          'Stop point ${i + 1}',
                                                          style: TextStyle(
                                                            color: const Color(
                                                                0xFF999999),
                                                            fontSize: 14,
                                                            fontFamily: 'Open',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght', 600.0)
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],

                                          const SizedBox(
                                            height: 20.0,
                                            child: VerticalDivider(
                                              color: Colors.black,
                                            ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Container(
                                                width: 20,
                                                height: 20,
                                                clipBehavior: Clip.antiAlias,
                                                decoration:
                                                    const BoxDecoration(),
                                                child: Image.asset(dropoffEnd),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Container(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.rideRequest
                                                                ?.dropoffAddress ??
                                                            'New Delhi, Railway Station',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 500.0)
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Drop off location'.tr,
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(10),
                                    Expanded(
                                        child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Visibility(
                                            visible: controller
                                                    .activeTripData
                                                    .value
                                                    .data
                                                    ?.rideTypeId
                                                    ?.name
                                                    ?.toLowerCase()
                                                    .contains('pet') ??
                                                false,
                                            child: Image.asset(petFriendly)),
                                      ],
                                    )),
                                  ],
                                ),
                                const Gap(14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Ride Type'.tr,
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 500.0)
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Container(
                                          width: 6,
                                          height: 6,
                                          decoration: const ShapeDecoration(
                                            color: Color(0xFF18C4B8),
                                            shape: OvalBorder(),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          controller.activeTripData.value.data
                                                  ?.rideTypeId?.name ??
                                              'Comfort',
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 500.0)
                                            ],
                                          ),
                                        ),
                                        Gap(2),
                                        SvgPicture.asset(passengerIcon),
                                        Text(
                                          controller.activeTripData.value.data
                                                  ?.rideTypeId?.numberOfSeats
                                                  .toString() ??
                                              '4',
                                          style: TextStyle(
                                            color: Color(0xFF111111),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 500.0)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Visibility(
                                      visible: controller.activeTripData.value
                                              .data?.rideTypeId?.name
                                              ?.toLowerCase()
                                              .contains('pet') ??
                                          false,
                                      child: Text(
                                        'Pet friendly'.tr,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 700.0),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                            const Gap(21),
                            FilledButton(
                              onPressed: () async {
                                if (controller.buttonLoader.value) {
                                } else {
                                  await controller
                                      .acceptNormallRide(
                                    rideReqId: controller.activeTripId.value,
                                    isAccept: true,
                                    isTimeOut: false,
                                    eta: controller.driverPolylineEta.value,
                                    distance:
                                        controller.driverPolylineDistance.value,
                                  )
                                      .then((value) {
                                    if (value) {
                                      controller.isRideAccepted.value = true;
                                      controller.isRideAccepted.refresh();
                                      controller.isOnRouteDriver.value = true;
                                      controller.isOnRouteDriver.refresh();
                                      controller.isSoundPlay.value = false;
                                      controller.isSoundPlay.refresh();
                                    }
                                  });
                                }
                              },
                              style: FilledButton.styleFrom(
                                fixedSize: Size(Get.size.width, 56),
                              ),
                              child: controller.buttonLoader.value
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text("Accept".tr),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              : controller.isRideAccepted.value == true &&
                      controller.isOnRouteDriver.value == true
                  ? Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 16.0,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                PopupMenuTheme(
                                  data: PopupMenuThemeData(color: Colors.white),
                                  child: PopupMenuButton<String>(
                                    menuPadding: EdgeInsets.zero,
                                    child: SvgPicture.asset(
                                        optionsDots), // your 3-dot SVG icon
                                    onSelected: (String value) async {
                                      if (value == 'Cancel Ride') {
                                        controller.selectedReason.value = '';
                                        String? selectedReason =
                                            await showCancelRideDialog();

                                        Map<String, String> reasonMapping = {
                                          'Smoking issue': 'SMOKING_ISSUE',
                                          'App or technical issue':
                                              'APP_OR_TECHNICAL_ISSUE',
                                          'Traffic issue': 'TRAFFIC_ISSUE',
                                          'Customer asked to cancel':
                                              'CUSTOMER_ASKED_TO_CANCEL',
                                          'Personal emergency':
                                              'PERSONAL_EMERGENCY',
                                        };

                                        String reason =
                                            reasonMapping[selectedReason] ??
                                                'SAFETY_CONCERN';
                                        print("Mapped Reason: $reason");

                                        await controller.onCancelRide(
                                          rideId: controller.activeTripId.value,
                                          reason: reason,
                                        );
                                      }
                                    },
                                    itemBuilder: (BuildContext context) {
                                      return <PopupMenuEntry<String>>[
                                        const PopupMenuItem<String>(
                                          value: 'Cancel Ride',
                                          child: Text(
                                            'Cancel Ride',
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: [
                                                FontVariation('wght', 700.0),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // Add more options here if needed
                                      ];
                                    },
                                  ),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                // Profile image
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: Colors.grey[200],
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: profileUrl.isEmpty
                                        ? Center(
                                            child: Text(
                                              getInitials(fullName),
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        : CachedNetworkImage(
                                            imageUrl: profileUrl,
                                            width: 48,
                                            height: 48,
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                Center(
                                              child: Text(
                                                getInitials(fullName),
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) => Center(
                                              child: Text(
                                                getInitials(fullName),
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                          ),
                                  ),
                                ),
                                Gap(8),
                                // User info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.activeTripData.value.data
                                                ?.customerInfo?.fullName ??
                                            "Ashlynn Stanton",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: Color(0xFF111111),
                                          fontSize: 18,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 700.0),
                                          ],
                                        ),
                                      ),
                                      Visibility(
                                        visible: controller
                                                    .activeTripData
                                                    .value
                                                    .data
                                                    ?.customerInfo
                                                    ?.ratings !=
                                                null &&
                                            (controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.ratings ??
                                                    0) >
                                                0,
                                        child: Row(
                                          children: [
                                            Icon(Icons.star,
                                                color: Color(0xffFFCE31),
                                                size: 16),
                                            SizedBox(width: 4),
                                            Text(
                                              controller
                                                      .activeTripData
                                                      .value
                                                      .data
                                                      ?.customerInfo
                                                      ?.ratings
                                                      .toString() ??
                                                  '4.8 ',
                                              style: TextStyle(
                                                color: Color(0xFF777777),
                                                fontSize: 15,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 500.0),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Gap(5),
                                // Message and Call icons
                                GestureDetector(
                                  onTap: () async {
                                    log('pressed ${controller.activeTripData.value.data?.conversationId}');
                                    controller.conversationName.value =
                                        controller.activeTripData.value.data
                                                ?.customerInfo?.fullName ??
                                            '';
                                    controller.conversationId.value = controller
                                            .activeTripData
                                            .value
                                            .data
                                            ?.conversationId ??
                                        '';
                                    controller.conversationRecieverId.value =
                                        controller.activeTripData.value.data
                                                ?.customerInfo?.id ??
                                            '';
                                    controller.conversationRecieverPic.value =
                                        controller.activeTripData.value.data
                                                ?.customerInfo?.profilePic ??
                                            '';
                                    await controller.getOldMessages(
                                        controller.conversationId.value,
                                        controller.page.value,
                                        controller.limit.value,
                                        'desc',
                                        true);
                                  },
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    padding: const EdgeInsets.all(10.0),
                                    decoration: const BoxDecoration(
                                        color: Color.fromRGBO(238, 238, 238, 1),
                                        shape: BoxShape.circle),
                                    child: SvgPicture.asset(
                                      messageIcon,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                //TODO: commented call icon for now
                                // const Gap(16),
                                // Container(
                                //   width: 40,
                                //   height: 40,
                                //   padding: const EdgeInsets.all(10.0),
                                //   decoration: const BoxDecoration(
                                //     color: Color.fromRGBO(238, 238, 238, 1),
                                //     shape: BoxShape.circle,
                                //   ),
                                //   child: SvgPicture.asset(
                                //     phone,
                                //     color: Colors.black,
                                //   ),
                                // ),
                              ],
                            ),
                            Gap(16),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 20,
                                        height: 20,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: const BoxDecoration(),
                                        child: SvgPicture.asset(pickup),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              controller
                                                      .activeTripData
                                                      .value
                                                      .data
                                                      ?.rideRequest
                                                      ?.pickupAddress ??
                                                  '64, HI Street Road, New Delhi',
                                              style: const TextStyle(
                                                color: Color(0xFF111111),
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: <FontVariation>[
                                                  FontVariation('wght', 600.0)
                                                ],
                                              ),
                                            ),
                                            Text(
                                              'Pick up location'.tr,
                                              style: TextStyle(
                                                color: Color(0xFF999999),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                fontVariations: <FontVariation>[
                                                  FontVariation('wght', 600.0)
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Show all stops if any
                                if (stops.isNotEmpty)
                                  for (int i = 0; i < stops.length; i++) ...[
                                    const SizedBox(
                                      height: 20.0,
                                      child: VerticalDivider(
                                        color: Colors.black,
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          width: 20,
                                          height: 20,
                                          clipBehavior: Clip.antiAlias,
                                          decoration: const BoxDecoration(),
                                          child: Image.asset(directionIcon[
                                              i]), // Replace with your stop SVG
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                stops[i].address ??
                                                    'New Delhi, Railway Station',
                                                style: TextStyle(
                                                  color:
                                                      const Color(0xFF111111),
                                                  fontSize: 14,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: [
                                                    FontVariation('wght', 600.0)
                                                  ],
                                                ),
                                              ),
                                              Text(
                                                'Stop point ${i + 1}',
                                                style: TextStyle(
                                                  color:
                                                      const Color(0xFF999999),
                                                  fontSize: 14,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation('wght', 600.0)
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],

                                const SizedBox(
                                  height: 20.0,
                                  child: VerticalDivider(
                                    color: Colors.black,
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 20,
                                      height: 20,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: const BoxDecoration(),
                                      child: SvgPicture.asset(dropoff),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            controller
                                                    .activeTripData
                                                    .value
                                                    .data
                                                    ?.rideRequest
                                                    ?.dropoffAddress ??
                                                'New Delhi, Railway Station',
                                            style: const TextStyle(
                                              color: Color(0xFF111111),
                                              fontSize: 14,
                                              fontFamily: 'Red Hat Display',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 600.0)
                                              ],
                                            ),
                                          ),
                                          Text(
                                            'Drop off location'.tr,
                                            style: TextStyle(
                                              color: Color(0xFF999999),
                                              fontSize: 14,
                                              fontFamily: 'Open',
                                              fontVariations: <FontVariation>[
                                                FontVariation('wght', 600.0)
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(14),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Ride Type'.tr,
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFF18C4B8),
                                        shape: OvalBorder(),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      controller.activeTripData.value.data
                                              ?.rideTypeId?.name ??
                                          'Comfort',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                    Gap(2),
                                    SvgPicture.asset(passengerIcon),
                                    Text(
                                      controller.activeTripData.value.data
                                              ?.rideTypeId?.numberOfSeats
                                              .toString() ??
                                          '4',
                                      style: TextStyle(
                                        color: Color(0xFF111111),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 500.0)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Gap(16),
                            // Bottom button
                            FilledButton(
                              onPressed: () async {
                                if (controller.buttonLoader.value) {
                                } else {
                                  bool status = await controller.onRouteRide(
                                      rideId: controller.activeTripId.value,
                                      latitude: controller
                                          .initialPosition.value.latitude,
                                      longitude: controller
                                          .initialPosition.value.longitude);

                                  if (status) {
                                    await Future.delayed(
                                        Duration(milliseconds: 400));
                                    Get.dialog(
                                      ThirdPartyMapDialog(
                                        origin: Coords(
                                            controller
                                                .initialPosition.value.latitude,
                                            controller.initialPosition.value
                                                .longitude),
                                        destination:
                                            controller.isRideStart.value == true
                                                ? Coords(
                                                    controller.dropoffLocation
                                                        .value.latitude,
                                                    controller.dropoffLocation
                                                        .value.longitude)
                                                : Coords(
                                                    controller.pickupLocation
                                                        .value.latitude,
                                                    controller.pickupLocation
                                                        .value.longitude),
                                      ),
                                    );
                                  }
                                }
                              },
                              style: FilledButton.styleFrom(
                                fixedSize: Size(Get.size.width, 56),
                              ),
                              child: controller.buttonLoader.value
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Text("En route".tr),
                            )
                          ],
                        ),
                      ),
                    )
                  : controller.isOnRouteDriver.value == false &&
                          controller.isDriverArrived.value == false
                      ? Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Center(
                                      child: (controller.eta.value == null ||
                                              controller.km.value == null)
                                          ? SizedBox()
                                          : Text(
                                              '${controller.eta.value} min | ${controller.km.value} km',
                                              // '3 min | 3.2km',
                                              style: TextStyle(
                                                color: const Color(0xFF18C4B8),
                                                fontSize: 24,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 700.0),
                                                ],
                                              ),
                                            ),
                                    ),
                                  ),
                                  PopupMenuTheme(
                                    data:
                                        PopupMenuThemeData(color: Colors.white),
                                    child: PopupMenuButton<String>(
                                      menuPadding: EdgeInsets.zero,
                                      child: SvgPicture.asset(
                                          optionsDots), // your 3-dot SVG icon
                                      onSelected: (String value) async {
                                        if (value == 'Cancel Ride') {
                                          controller.selectedReason.value = '';
                                          String? selectedReason =
                                              await showCancelRideDialog();

                                          Map<String, String> reasonMapping = {
                                            'Smoking issue': 'SMOKING_ISSUE',
                                            'App or technical issue':
                                                'APP_OR_TECHNICAL_ISSUE',
                                            'Traffic issue': 'TRAFFIC_ISSUE',
                                            'Customer asked to cancel':
                                                'CUSTOMER_ASKED_TO_CANCEL',
                                            'Personal emergency':
                                                'PERSONAL_EMERGENCY',
                                          };

                                          String reason =
                                              reasonMapping[selectedReason] ??
                                                  'SAFETY_CONCERN';
                                          print("Mapped Reason: $reason");

                                          await controller.onCancelRide(
                                            rideId:
                                                controller.activeTripId.value,
                                            reason: reason,
                                          );
                                        }
                                      },
                                      itemBuilder: (BuildContext context) {
                                        return <PopupMenuEntry<String>>[
                                          const PopupMenuItem<String>(
                                            value: 'Cancel Ride',
                                            child: Text(
                                              'Cancel Ride',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 700.0),
                                                ],
                                              ),
                                            ),
                                          ),
                                          // Add more options here if needed
                                        ];
                                      },
                                    ),
                                  )
                                ],
                              ),
                              Gap(2),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Image.asset(dropoffEnd)),
                                  Gap(8),
                                  Text(
                                    'Pick up location'.tr,
                                    style: TextStyle(
                                      color: const Color(0xFF999999),
                                      fontSize: 10,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  Gap(7),
                                  Flexible(
                                    child: Text(
                                      controller.activeTripData.value.data
                                              ?.rideRequest?.pickupAddress ??
                                          '64, HI Street Road, New Delhi',
                                      style: TextStyle(
                                        color: const Color(0xFF111111),
                                        fontSize: 10,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: [
                                          FontVariation('wght', 500.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      : controller.isDriverArrived.value == true &&
                              controller.isOTPValidate.value == false
                          ? Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 16.0,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Container(
                                        width: 56,
                                        height: 4,
                                        decoration: ShapeDecoration(
                                          color: const Color(0xFFEEEEEE),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                        ),
                                      ),
                                    ),
                                    Gap(8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        PopupMenuTheme(
                                          data: PopupMenuThemeData(
                                              color: Colors.white),
                                          child: PopupMenuButton<String>(
                                            menuPadding: EdgeInsets.zero,
                                            child: SvgPicture.asset(
                                                optionsDots), // your 3-dot SVG icon
                                            onSelected: (String value) async {
                                              if (value == 'Cancel Ride') {
                                                controller
                                                    .selectedReason.value = '';
                                                String? selectedReason =
                                                    await showCancelRideDialog();

                                                Map<String, String>
                                                    reasonMapping = {
                                                  'Smoking issue':
                                                      'SMOKING_ISSUE',
                                                  'App or technical issue':
                                                      'APP_OR_TECHNICAL_ISSUE',
                                                  'Traffic issue':
                                                      'TRAFFIC_ISSUE',
                                                  'Customer asked to cancel':
                                                      'CUSTOMER_ASKED_TO_CANCEL',
                                                  'Personal emergency':
                                                      'PERSONAL_EMERGENCY',
                                                };

                                                String reason = reasonMapping[
                                                        selectedReason] ??
                                                    'SAFETY_CONCERN';
                                                print("Mapped Reason: $reason");

                                                await controller.onCancelRide(
                                                  rideId: controller
                                                      .activeTripId.value,
                                                  reason: reason,
                                                );
                                              }
                                            },
                                            itemBuilder:
                                                (BuildContext context) {
                                              return <PopupMenuEntry<String>>[
                                                const PopupMenuItem<String>(
                                                  value: 'Cancel Ride',
                                                  child: Text(
                                                    'Cancel Ride',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 14,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 700.0),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                // Add more options here if needed
                                              ];
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        // Profile image
                                        CircleAvatar(
                                          radius: 24,
                                          backgroundColor: Colors.grey[200],
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            child: profileUrl.isEmpty
                                                ? Center(
                                                    child: Text(
                                                      getInitials(fullName),
                                                      style: const TextStyle(
                                                          fontSize: 16,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  )
                                                : CachedNetworkImage(
                                                    imageUrl: profileUrl,
                                                    width: 48,
                                                    height: 48,
                                                    fit: BoxFit.cover,
                                                    placeholder:
                                                        (context, url) =>
                                                            Center(
                                                      child: Text(
                                                        getInitials(fullName),
                                                        style: const TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ),
                                                    errorWidget:
                                                        (context, url, error) =>
                                                            Center(
                                                      child: Text(
                                                        getInitials(fullName),
                                                        style: const TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      ),
                                                    ),
                                                  ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        // User info
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.fullName ??
                                                    "Ashlynn Stanton",
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: Color(0xFF111111),
                                                  fontSize: 18,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 700.0),
                                                  ],
                                                ),
                                              ),
                                              Visibility(
                                                visible: controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.customerInfo
                                                            ?.ratings !=
                                                        null &&
                                                    (controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.ratings ??
                                                            0) >
                                                        0,
                                                child: Row(
                                                  children: [
                                                    Icon(Icons.star,
                                                        color:
                                                            Color(0xffFFCE31),
                                                        size: 16),
                                                    SizedBox(width: 4),
                                                    Text(
                                                      controller
                                                              .activeTripData
                                                              .value
                                                              .data
                                                              ?.customerInfo
                                                              ?.ratings
                                                              .toString() ??
                                                          '4.8 ',
                                                      style: TextStyle(
                                                        color:
                                                            Color(0xFF777777),
                                                        fontSize: 15,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 500.0),
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Gap(5),
                                        // Message and Call icons
                                        GestureDetector(
                                          onTap: () async {
                                            log('pressed ${controller.activeTripData.value.data?.conversationId}');
                                            controller.conversationName.value =
                                                controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.fullName ??
                                                    '';
                                            controller.conversationId.value =
                                                controller.activeTripData.value
                                                        .data?.conversationId ??
                                                    '';
                                            controller.conversationRecieverId
                                                .value = controller
                                                    .activeTripData
                                                    .value
                                                    .data
                                                    ?.customerInfo
                                                    ?.id ??
                                                '';
                                            controller.conversationRecieverPic
                                                .value = controller
                                                    .activeTripData
                                                    .value
                                                    .data
                                                    ?.customerInfo
                                                    ?.profilePic ??
                                                '';
                                            await controller.getOldMessages(
                                                controller.conversationId.value,
                                                controller.page.value,
                                                controller.limit.value,
                                                'desc',
                                                true);
                                          },
                                          child: Container(
                                            width: 40,
                                            height: 40,
                                            padding: const EdgeInsets.all(10.0),
                                            decoration: const BoxDecoration(
                                                color: Color.fromRGBO(
                                                    238, 238, 238, 1),
                                                shape: BoxShape.circle),
                                            child: SvgPicture.asset(
                                              messageIcon,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        //TODO: commented call icon for now
                                        // const Gap(16),
                                        // Container(
                                        //   width: 40,
                                        //   height: 40,
                                        //   padding: const EdgeInsets.all(10.0),
                                        //   decoration: const BoxDecoration(
                                        //     color: Color.fromRGBO(
                                        //         238, 238, 238, 1),
                                        //     shape: BoxShape.circle,
                                        //   ),
                                        //   child: SvgPicture.asset(
                                        //     phone,
                                        //     color: Colors.black,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    Gap(16),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Show all stops if any
                                        if (stops.isNotEmpty)
                                          for (int i = 0;
                                              i < stops.length;
                                              i++) ...[
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration:
                                                      const BoxDecoration(),
                                                  child: Image.asset(directionIcon[
                                                      i]), // Replace with your stop SVG
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        stops[i].address ??
                                                            'New Delhi, Railway Station',
                                                        style: TextStyle(
                                                          color: const Color(
                                                              0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Stop point ${i + 1}',
                                                        style: TextStyle(
                                                          color: const Color(
                                                              0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 20.0,
                                              child: VerticalDivider(
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],

                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 24,
                                              height: 24,
                                              clipBehavior: Clip.antiAlias,
                                              decoration: const BoxDecoration(),
                                              child: Image.asset(dropoffEnd),
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.rideRequest
                                                            ?.dropoffAddress ??
                                                        'New Delhi, Railway Station',
                                                    style: const TextStyle(
                                                      color: Color(0xFF111111),
                                                      fontSize: 14,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: <FontVariation>[
                                                        FontVariation(
                                                            'wght', 600.0)
                                                      ],
                                                    ),
                                                  ),
                                                  Text(
                                                    'Drop off location'.tr,
                                                    style: TextStyle(
                                                      color: Color(0xFF999999),
                                                      fontSize: 14,
                                                      fontFamily: 'Open',
                                                      fontVariations: <FontVariation>[
                                                        FontVariation(
                                                            'wght', 600.0)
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
                                    Gap(16),
                                    // Bottom button
                                    Obx(
                                      () => FilledButton(
                                          onPressed:
                                              controller.isDriverArrived.value
                                                  ? () async {
                                                      if (controller
                                                          .buttonLoader.value) {
                                                      } else {
                                                        await controller.onArrivedRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            latitude: controller
                                                                .initialPosition
                                                                .value
                                                                .latitude,
                                                            longitude: controller
                                                                .initialPosition
                                                                .value
                                                                .longitude);
                                                      }
                                                    }
                                                  : () {},
                                          style: FilledButton.styleFrom(
                                            fixedSize: Size(Get.size.width, 56),
                                            backgroundColor:
                                                controller.isDriverArrived.value
                                                    ? Color.fromRGBO(
                                                        24, 196, 184, 1)
                                                    : Color.fromRGBO(
                                                        24, 196, 184, 0.47),
                                          ),
                                          child: controller.buttonLoader.value
                                              ? CircularProgressIndicator(
                                                  color: Colors.white,
                                                )
                                              : Text("Arrived".tr)),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : controller.isOTPValidate.value == true &&
                                  controller.isOTPCorrect.value == false
                              ? Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(8),
                                      topRight: Radius.circular(8),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 16.0,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            PopupMenuTheme(
                                              data: PopupMenuThemeData(
                                                  color: Colors.white),
                                              child: PopupMenuButton<String>(
                                                menuPadding: EdgeInsets.zero,
                                                child: SvgPicture.asset(
                                                    optionsDots), // your 3-dot SVG icon
                                                onSelected:
                                                    (String value) async {
                                                  if (value == 'Cancel Ride') {
                                                    controller.selectedReason
                                                        .value = '';
                                                    String? selectedReason =
                                                        await showCancelRideDialog();

                                                    Map<String, String>
                                                        reasonMapping = {
                                                      'Smoking issue':
                                                          'SMOKING_ISSUE',
                                                      'App or technical issue':
                                                          'APP_OR_TECHNICAL_ISSUE',
                                                      'Traffic issue':
                                                          'TRAFFIC_ISSUE',
                                                      'Customer asked to cancel':
                                                          'CUSTOMER_ASKED_TO_CANCEL',
                                                      'Personal emergency':
                                                          'PERSONAL_EMERGENCY',
                                                    };

                                                    String reason = reasonMapping[
                                                            selectedReason] ??
                                                        'SAFETY_CONCERN';
                                                    print(
                                                        "Mapped Reason: $reason");

                                                    await controller
                                                        .onCancelRide(
                                                      rideId: controller
                                                          .activeTripId.value,
                                                      reason: reason,
                                                    );
                                                  }
                                                },
                                                itemBuilder:
                                                    (BuildContext context) {
                                                  return <PopupMenuEntry<
                                                      String>>[
                                                    const PopupMenuItem<String>(
                                                      value: 'Cancel Ride',
                                                      child: Text(
                                                        'Cancel Ride',
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 700.0),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    // Add more options here if needed
                                                  ];
                                                },
                                              ),
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            // Profile image
                                            CircleAvatar(
                                              radius: 24,
                                              backgroundColor: Colors.grey[200],
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                                child: profileUrl.isEmpty
                                                    ? Center(
                                                        child: Text(
                                                          getInitials(fullName),
                                                          style: const TextStyle(
                                                              fontSize: 16,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      )
                                                    : CachedNetworkImage(
                                                        imageUrl: profileUrl,
                                                        width: 48,
                                                        height: 48,
                                                        fit: BoxFit.cover,
                                                        placeholder:
                                                            (context, url) =>
                                                                Center(
                                                          child: Text(
                                                            getInitials(
                                                                fullName),
                                                            style: const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Center(
                                                          child: Text(
                                                            getInitials(
                                                                fullName),
                                                            style: const TextStyle(
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                      ),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            // User info
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.customerInfo
                                                            ?.fullName ??
                                                        "Ashlynn Stanton",
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      color: Color(0xFF111111),
                                                      fontSize: 18,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 700.0),
                                                      ],
                                                    ),
                                                  ),
                                                  Visibility(
                                                    visible: controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.ratings !=
                                                            null &&
                                                        (controller
                                                                    .activeTripData
                                                                    .value
                                                                    .data
                                                                    ?.customerInfo
                                                                    ?.ratings ??
                                                                0) >
                                                            0,
                                                    child: Row(
                                                      children: [
                                                        Icon(Icons.star,
                                                            color: Color(
                                                                0xffFFCE31),
                                                            size: 16),
                                                        SizedBox(width: 4),
                                                        Text(
                                                          controller
                                                                  .activeTripData
                                                                  .value
                                                                  .data
                                                                  ?.customerInfo
                                                                  ?.ratings
                                                                  .toString() ??
                                                              '4.8 ',
                                                          style: TextStyle(
                                                            color: Color(
                                                                0xFF777777),
                                                            fontSize: 15,
                                                            fontFamily:
                                                                'Red Hat Display',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  500.0),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Gap(5),
                                            // Message and Call icons
                                            GestureDetector(
                                              onTap: () async {
                                                log('pressed ${controller.activeTripData.value.data?.conversationId}');
                                                controller.conversationName
                                                    .value = controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.fullName ??
                                                    '';
                                                controller.conversationId
                                                    .value = controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.conversationId ??
                                                    '';
                                                controller
                                                    .conversationRecieverId
                                                    .value = controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.id ??
                                                    '';
                                                controller
                                                    .conversationRecieverPic
                                                    .value = controller
                                                        .activeTripData
                                                        .value
                                                        .data
                                                        ?.customerInfo
                                                        ?.profilePic ??
                                                    '';
                                                await controller.getOldMessages(
                                                    controller
                                                        .conversationId.value,
                                                    controller.page.value,
                                                    controller.limit.value,
                                                    'desc',
                                                    true);
                                              },
                                              child: Container(
                                                width: 40,
                                                height: 40,
                                                padding:
                                                    const EdgeInsets.all(10.0),
                                                decoration: const BoxDecoration(
                                                    color: Color.fromRGBO(
                                                        238, 238, 238, 1),
                                                    shape: BoxShape.circle),
                                                child: SvgPicture.asset(
                                                  messageIcon,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                            //TODO: commented call icon for now
                                            // const Gap(16),
                                            // Container(
                                            //   width: 40,
                                            //   height: 40,
                                            //   padding:
                                            //       const EdgeInsets.all(10.0),
                                            //   decoration: const BoxDecoration(
                                            //     color: Color.fromRGBO(
                                            //         238, 238, 238, 1),
                                            //     shape: BoxShape.circle,
                                            //   ),
                                            //   child: SvgPicture.asset(
                                            //     phone,
                                            //     color: Colors.black,
                                            //   ),
                                            // ),
                                          ],
                                        ),
                                        const SizedBox(height: 16),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            if (stops.isNotEmpty)
                                              for (int i = 0;
                                                  i < stops.length;
                                                  i++) ...[
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 20,
                                                      height: 20,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration:
                                                          const BoxDecoration(),
                                                      child: Image.asset(
                                                          directionIcon[
                                                              i]), // Replace with your stop SVG
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            stops[i].address ??
                                                                'New Delhi, Railway Station',
                                                            style: TextStyle(
                                                              color: const Color(
                                                                  0xFF111111),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Red Hat Display',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0)
                                                              ],
                                                            ),
                                                          ),
                                                          Text(
                                                            'Stop point ${i + 1}',
                                                            style: TextStyle(
                                                              color: const Color(
                                                                  0xFF999999),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0)
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(
                                                  height: 20.0,
                                                  child: VerticalDivider(
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: 20,
                                                  height: 20,
                                                  clipBehavior: Clip.antiAlias,
                                                  decoration:
                                                      const BoxDecoration(),
                                                  child:
                                                      Image.asset(dropoffEnd),
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.rideRequest
                                                                ?.dropoffAddress ??
                                                            'New Delhi, Railway Station',
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 500.0)
                                                          ],
                                                        ),
                                                      ),
                                                      Text(
                                                        'Drop off location'.tr,
                                                        style: TextStyle(
                                                          color:
                                                              Color(0xFF999999),
                                                          fontSize: 14,
                                                          fontFamily: 'Open',
                                                          fontVariations: <FontVariation>[
                                                            FontVariation(
                                                                'wght', 600.0)
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Gap(24),
                                            Text(
                                              'Enter the PIN'.tr,
                                              style: TextStyle(
                                                color: const Color(0xFF111111),
                                                fontSize: 18,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 700.0),
                                                ],
                                              ),
                                            ),
                                            Gap(4),
                                            Text(
                                              'Enter customers PIN to start ride'
                                                  .tr,
                                              style: TextStyle(
                                                color: const Color(0xFF777777),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                            Gap(9),
                                            LayoutBuilder(builder:
                                                (context, constraints) {
                                              double fieldWidth =
                                                  (constraints.maxWidth -
                                                          3 * 16) /
                                                      4;
                                              return Obx(
                                                () => Pinput(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  length: 4,
                                                  defaultPinTheme: PinTheme(
                                                    width: fieldWidth,
                                                    height: 56,
                                                    textStyle: const TextStyle(
                                                        fontSize: 20,
                                                        color: Colors.black),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffF3F3F3),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                  ),
                                                  focusedPinTheme: PinTheme(
                                                    width: fieldWidth,
                                                    height: 56,
                                                    textStyle: const TextStyle(
                                                        fontSize: 20,
                                                        color: Colors.black),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffF3F3F3),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      border: Border.all(
                                                          color: Colors.black,
                                                          width:
                                                              2), // Yellow border when focused
                                                    ),
                                                  ),
                                                  submittedPinTheme: PinTheme(
                                                    width: fieldWidth,
                                                    height: 56,
                                                    textStyle: const TextStyle(
                                                        fontSize: 20,
                                                        color: Colors.black),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xffF3F3F3),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                    ),
                                                  ),
                                                  errorPinTheme: PinTheme(
                                                    width: fieldWidth,
                                                    height: 56,
                                                    textStyle: const TextStyle(
                                                        fontSize: 20,
                                                        color: Colors.black),
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFFF3F3F3),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      border: Border.all(
                                                          color: Colors
                                                              .red), // Red border for incorrect OTP
                                                    ),
                                                  ),
                                                  errorText: controller
                                                          .isOTPError.value
                                                      ? controller
                                                          .otpError.value
                                                      : null,
                                                  forceErrorState: controller
                                                      .isOTPError.value,
                                                  showCursor: false,
                                                  onChanged: (value) {
                                                    controller.isOTPError
                                                        .value = false;
                                                  },
                                                  onCompleted: (pin) async {
                                                    print("Entered PIN: $pin");
                                                    if (controller
                                                        .buttonLoader.value) {
                                                      return;
                                                    }
                                                    bool result = await controller
                                                        .onValidateRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            otp: pin,
                                                            latitude: controller
                                                                .initialPosition
                                                                .value
                                                                .latitude,
                                                            longitude: controller
                                                                .initialPosition
                                                                .value
                                                                .longitude);
                                                    if (!result) {
                                                      controller.isOTPError
                                                          .value = true;
                                                    } else {
                                                      controller.isOTPError
                                                          .value = false;
                                                    }
                                                  },
                                                ),
                                              );
                                            }),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : controller.isOTPCorrect.value == true &&
                                      controller.isRideStart.value == false
                                  ? Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(8),
                                          topRight: Radius.circular(8),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0,
                                          vertical: 16.0,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                PopupMenuTheme(
                                                  data: PopupMenuThemeData(
                                                      color: Colors.white),
                                                  child:
                                                      PopupMenuButton<String>(
                                                    menuPadding:
                                                        EdgeInsets.zero,
                                                    child: SvgPicture.asset(
                                                        optionsDots), // your 3-dot SVG icon
                                                    onSelected:
                                                        (String value) async {
                                                      if (value ==
                                                          'Cancel Ride') {
                                                        controller
                                                            .selectedReason
                                                            .value = '';
                                                        String? selectedReason =
                                                            await showCancelRideDialog();

                                                        if (selectedReason !=
                                                                null &&
                                                            selectedReason
                                                                .isNotEmpty) {
                                                          print(
                                                              "Selected Reason: $selectedReason");

                                                          Map<String, String>
                                                              reasonMapping = {
                                                            'Smoking issue':
                                                                'SMOKING_ISSUE',
                                                            'App or technical issue':
                                                                'APP_OR_TECHNICAL_ISSUE',
                                                            'Traffic issue':
                                                                'TRAFFIC_ISSUE',
                                                            'Customer asked to cancel':
                                                                'CUSTOMER_ASKED_TO_CANCEL',
                                                            'Personal emergency':
                                                                'PERSONAL_EMERGENCY',
                                                          };

                                                          String reason =
                                                              reasonMapping[
                                                                      selectedReason] ??
                                                                  'SAFETY_CONCERN';
                                                          print(
                                                              "Mapped Reason: $reason");

                                                          await controller
                                                              .onCancelRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            reason: reason,
                                                          );
                                                        } else {
                                                          print(
                                                              "No reason selected");
                                                        }
                                                      }
                                                    },
                                                    itemBuilder:
                                                        (BuildContext context) {
                                                      return <PopupMenuEntry<
                                                          String>>[
                                                        const PopupMenuItem<
                                                            String>(
                                                          value: 'Cancel Ride',
                                                          child: Text(
                                                            'Cancel Ride',
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Red Hat Display',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    700.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                        // Add more options here if needed
                                                      ];
                                                    },
                                                  ),
                                                )
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                // Profile image
                                                CircleAvatar(
                                                  radius: 24,
                                                  backgroundColor:
                                                      Colors.grey[200],
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30),
                                                    child: profileUrl.isEmpty
                                                        ? Center(
                                                            child: Text(
                                                              getInitials(
                                                                  fullName),
                                                              style: const TextStyle(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold),
                                                            ),
                                                          )
                                                        : CachedNetworkImage(
                                                            imageUrl:
                                                                profileUrl,
                                                            width: 48,
                                                            height: 48,
                                                            fit: BoxFit.cover,
                                                            placeholder:
                                                                (context,
                                                                        url) =>
                                                                    Center(
                                                              child: Text(
                                                                getInitials(
                                                                    fullName),
                                                                style: const TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold),
                                                              ),
                                                            ),
                                                            errorWidget:
                                                                (context, url,
                                                                        error) =>
                                                                    Center(
                                                              child: Text(
                                                                getInitials(
                                                                    fullName),
                                                                style: const TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold),
                                                              ),
                                                            ),
                                                          ),
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                // User info
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.fullName ??
                                                            "Ashlynn Stanton",
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: const TextStyle(
                                                          color:
                                                              Color(0xFF111111),
                                                          fontSize: 18,
                                                          fontFamily:
                                                              'Red Hat Display',
                                                          fontVariations: [
                                                            FontVariation(
                                                                'wght', 700.0),
                                                          ],
                                                        ),
                                                      ),
                                                      Visibility(
                                                        visible: controller
                                                                    .activeTripData
                                                                    .value
                                                                    .data
                                                                    ?.customerInfo
                                                                    ?.ratings !=
                                                                null &&
                                                            (controller
                                                                        .activeTripData
                                                                        .value
                                                                        .data
                                                                        ?.customerInfo
                                                                        ?.ratings ??
                                                                    0) >
                                                                0,
                                                        child: Row(
                                                          children: [
                                                            Icon(Icons.star,
                                                                color: Color(
                                                                    0xffFFCE31),
                                                                size: 16),
                                                            SizedBox(width: 4),
                                                            Text(
                                                              controller
                                                                      .activeTripData
                                                                      .value
                                                                      .data
                                                                      ?.customerInfo
                                                                      ?.ratings
                                                                      .toString() ??
                                                                  '4.8 ',
                                                              style: TextStyle(
                                                                color: Color(
                                                                    0xFF777777),
                                                                fontSize: 15,
                                                                fontFamily:
                                                                    'Red Hat Display',
                                                                fontVariations: [
                                                                  FontVariation(
                                                                      'wght',
                                                                      500.0),
                                                                ],
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const Gap(5),
                                                // Message and Call icons
                                                GestureDetector(
                                                  onTap: () async {
                                                    log('pressed ${controller.activeTripData.value.data?.conversationId}');
                                                    controller.conversationName
                                                        .value = controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.customerInfo
                                                            ?.fullName ??
                                                        '';
                                                    controller.conversationId
                                                        .value = controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.conversationId ??
                                                        '';
                                                    controller
                                                        .conversationRecieverId
                                                        .value = controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.customerInfo
                                                            ?.id ??
                                                        '';
                                                    controller
                                                        .conversationRecieverPic
                                                        .value = controller
                                                            .activeTripData
                                                            .value
                                                            .data
                                                            ?.customerInfo
                                                            ?.profilePic ??
                                                        '';
                                                    await controller
                                                        .getOldMessages(
                                                            controller
                                                                .conversationId
                                                                .value,
                                                            controller
                                                                .page.value,
                                                            controller
                                                                .limit.value,
                                                            'desc',
                                                            true);
                                                  },
                                                  child: Container(
                                                    width: 40,
                                                    height: 40,
                                                    padding:
                                                        const EdgeInsets.all(
                                                            10.0),
                                                    decoration:
                                                        const BoxDecoration(
                                                            color:
                                                                Color.fromRGBO(
                                                                    238,
                                                                    238,
                                                                    238,
                                                                    1),
                                                            shape: BoxShape
                                                                .circle),
                                                    child: SvgPicture.asset(
                                                      messageIcon,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                //TODO: commented call icon for now
                                                // const Gap(16),
                                                // Container(
                                                //   width: 40,
                                                //   height: 40,
                                                //   padding: const EdgeInsets.all(
                                                //       10.0),
                                                //   decoration:
                                                //       const BoxDecoration(
                                                //     color: Color.fromRGBO(
                                                //         238, 238, 238, 1),
                                                //     shape: BoxShape.circle,
                                                //   ),
                                                //   child: SvgPicture.asset(
                                                //     phone,
                                                //     color: Colors.black,
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                            const SizedBox(height: 16),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                // Show all stops if any
                                                if (stops.isNotEmpty)
                                                  for (int i = 0;
                                                      i < stops.length;
                                                      i++) ...[
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          width: 20,
                                                          height: 20,
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          decoration:
                                                              const BoxDecoration(),
                                                          child: Image.asset(
                                                              directionIcon[
                                                                  i]), // Replace with your stop SVG
                                                        ),
                                                        const SizedBox(
                                                            width: 8),
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                stops[i].address ??
                                                                    'New Delhi, Railway Station',
                                                                style:
                                                                    TextStyle(
                                                                  color: const Color(
                                                                      0xFF111111),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Red Hat Display',
                                                                  fontVariations: [
                                                                    FontVariation(
                                                                        'wght',
                                                                        600.0)
                                                                  ],
                                                                ),
                                                              ),
                                                              Text(
                                                                'Stop point ${i + 1}',
                                                                style:
                                                                    TextStyle(
                                                                  color: const Color(
                                                                      0xFF999999),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Open',
                                                                  fontVariations: [
                                                                    FontVariation(
                                                                        'wght',
                                                                        600.0)
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                      height: 20.0,
                                                      child: VerticalDivider(
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],

                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Container(
                                                      width: 20,
                                                      height: 20,
                                                      clipBehavior:
                                                          Clip.antiAlias,
                                                      decoration:
                                                          const BoxDecoration(),
                                                      child: Image.asset(
                                                          dropoffEnd),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Expanded(
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            controller
                                                                    .activeTripData
                                                                    .value
                                                                    .data
                                                                    ?.rideRequest
                                                                    ?.dropoffAddress ??
                                                                'New Delhi, Railway Station',
                                                            style:
                                                                const TextStyle(
                                                              color: Color(
                                                                  0xFF111111),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Red Hat Display',
                                                              fontVariations: <FontVariation>[
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0)
                                                              ],
                                                            ),
                                                          ),
                                                          Text(
                                                            'Drop off location'
                                                                .tr,
                                                            style: TextStyle(
                                                              color: Color(
                                                                  0xFF999999),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: <FontVariation>[
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0)
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                Gap(32),
                                                SlideAction(
                                                  elevation: 0,
                                                  innerColor: Colorx.primary,
                                                  outerColor:
                                                      const Color.fromRGBO(
                                                          24, 196, 184, 0.1),
                                                  borderRadius: 12,
                                                  height: 56,
                                                  sliderButtonIcon:
                                                      const Center(
                                                    child: Icon(
                                                      Icons
                                                          .keyboard_double_arrow_right,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      'Slide to start ride'.tr,
                                                      style: TextStyle(
                                                        color: const Color(
                                                            0xFF18C4B8),
                                                        fontSize: 16,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 700.0),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  onSubmit: () async {
                                                    if (controller
                                                        .buttonLoader.value) {
                                                      return;
                                                    }
                                                    bool status = await controller
                                                        .onStartRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            latitude: controller
                                                                .initialPosition
                                                                .value
                                                                .latitude,
                                                            longitude: controller
                                                                .initialPosition
                                                                .value
                                                                .longitude);

                                                    if (status) {
                                                      await Future.delayed(
                                                          Duration(
                                                              milliseconds:
                                                                  400));
                                                      Get.dialog(
                                                        ThirdPartyMapDialog(
                                                          origin: Coords(
                                                              controller
                                                                  .initialPosition
                                                                  .value
                                                                  .latitude,
                                                              controller
                                                                  .initialPosition
                                                                  .value
                                                                  .longitude),
                                                          destination: controller
                                                                      .isRideStart
                                                                      .value ==
                                                                  true
                                                              ? Coords(
                                                                  controller
                                                                      .dropoffLocation
                                                                      .value
                                                                      .latitude,
                                                                  controller
                                                                      .dropoffLocation
                                                                      .value
                                                                      .longitude)
                                                              : Coords(
                                                                  controller
                                                                      .pickupLocation
                                                                      .value
                                                                      .latitude,
                                                                  controller
                                                                      .pickupLocation
                                                                      .value
                                                                      .longitude),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  : controller.isRideStart.value == true &&
                                          controller.isRideCompleted.value ==
                                              false
                                      ? Container(
                                          width: double.infinity,
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 12),
                                          decoration: ShapeDecoration(
                                            color: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(8),
                                                topRight: Radius.circular(8),
                                              ),
                                            ),
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Center(
                                                      child: (controller.eta
                                                                      .value ==
                                                                  null ||
                                                              controller.km
                                                                      .value ==
                                                                  null)
                                                          ? SizedBox()
                                                          : Text(
                                                              '${controller.eta.value} min | ${controller.km.value} km',
                                                              // '3 min | 3.2km',
                                                              style: TextStyle(
                                                                color: const Color(
                                                                    0xFF18C4B8),
                                                                fontSize: 24,
                                                                fontFamily:
                                                                    'Red Hat Display',
                                                                fontVariations: [
                                                                  FontVariation(
                                                                      'wght',
                                                                      700.0),
                                                                ],
                                                              ),
                                                            ),
                                                    ),
                                                  ),
                                                  PopupMenuTheme(
                                                    data: PopupMenuThemeData(
                                                        color: Colors.white),
                                                    child:
                                                        PopupMenuButton<String>(
                                                      menuPadding:
                                                          EdgeInsets.zero,
                                                      child: SvgPicture.asset(
                                                          optionsDots), // your 3-dot SVG icon
                                                      onSelected:
                                                          (String value) async {
                                                        if (value ==
                                                            'Cancel Ride') {
                                                          controller
                                                              .selectedReason
                                                              .value = '';
                                                          String?
                                                              selectedReason =
                                                              await showCancelRideDialog();

                                                          Map<String, String>
                                                              reasonMapping = {
                                                            'Smoking issue':
                                                                'SMOKING_ISSUE',
                                                            'App or technical issue':
                                                                'APP_OR_TECHNICAL_ISSUE',
                                                            'Traffic issue':
                                                                'TRAFFIC_ISSUE',
                                                            'Customer asked to cancel':
                                                                'CUSTOMER_ASKED_TO_CANCEL',
                                                            'Personal emergency':
                                                                'PERSONAL_EMERGENCY',
                                                          };

                                                          String reason =
                                                              reasonMapping[
                                                                      selectedReason] ??
                                                                  'SAFETY_CONCERN';
                                                          print(
                                                              "Mapped Reason: $reason");

                                                          await controller
                                                              .onCancelRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            reason: reason,
                                                          );
                                                        }
                                                      },
                                                      itemBuilder: (BuildContext
                                                          context) {
                                                        return <PopupMenuEntry<
                                                            String>>[
                                                          const PopupMenuItem<
                                                              String>(
                                                            value:
                                                                'Cancel Ride',
                                                            child: Text(
                                                              'Cancel Ride',
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 14,
                                                                fontFamily:
                                                                    'Red Hat Display',
                                                                fontVariations: [
                                                                  FontVariation(
                                                                      'wght',
                                                                      700.0),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          // Add more options here if needed
                                                        ];
                                                      },
                                                    ),
                                                  )
                                                ],
                                              ),
                                              Gap(2),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                      width: 24,
                                                      height: 24,
                                                      child: Image.asset(
                                                          dropoffEnd)),
                                                  Gap(8),
                                                  Text(
                                                    'Drop off location'.tr,
                                                    style: TextStyle(
                                                      color: const Color(
                                                          0xFF999999),
                                                      fontSize: 10,
                                                      fontFamily: 'Open',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 600.0),
                                                      ],
                                                    ),
                                                  ),
                                                  Gap(7),
                                                  Flexible(
                                                    child: Text(
                                                      controller
                                                              .activeTripData
                                                              .value
                                                              .data
                                                              ?.rideRequest
                                                              ?.dropoffAddress ??
                                                          '64, HI Street Road, New Delhi',
                                                      style: TextStyle(
                                                        color: const Color(
                                                            0xFF111111),
                                                        fontSize: 10,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 500.0),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      : Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(8),
                                              topRight: Radius.circular(8),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16.0,
                                              vertical: 16.0,
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    PopupMenuTheme(
                                                      data: PopupMenuThemeData(
                                                          color: Colors.white),
                                                      child: PopupMenuButton<
                                                          String>(
                                                        menuPadding:
                                                            EdgeInsets.zero,
                                                        child: SvgPicture.asset(
                                                            optionsDots), // your 3-dot SVG icon
                                                        onSelected: (String
                                                            value) async {
                                                          if (value ==
                                                              'Cancel Ride') {
                                                            controller
                                                                .selectedReason
                                                                .value = '';
                                                            String?
                                                                selectedReason =
                                                                await showCancelRideDialog();

                                                            Map<String, String>
                                                                reasonMapping =
                                                                {
                                                              'Smoking issue':
                                                                  'SMOKING_ISSUE',
                                                              'App or technical issue':
                                                                  'APP_OR_TECHNICAL_ISSUE',
                                                              'Traffic issue':
                                                                  'TRAFFIC_ISSUE',
                                                              'Customer asked to cancel':
                                                                  'CUSTOMER_ASKED_TO_CANCEL',
                                                              'Personal emergency':
                                                                  'PERSONAL_EMERGENCY',
                                                            };

                                                            String reason =
                                                                reasonMapping[
                                                                        selectedReason] ??
                                                                    'SAFETY_CONCERN';
                                                            print(
                                                                "Mapped Reason: $reason");

                                                            await controller
                                                                .onCancelRide(
                                                              rideId: controller
                                                                  .activeTripId
                                                                  .value,
                                                              reason: reason,
                                                            );
                                                          }
                                                        },
                                                        itemBuilder:
                                                            (BuildContext
                                                                context) {
                                                          return <PopupMenuEntry<
                                                              String>>[
                                                            const PopupMenuItem<
                                                                String>(
                                                              value:
                                                                  'Cancel Ride',
                                                              child: Text(
                                                                'Cancel Ride',
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Red Hat Display',
                                                                  fontVariations: [
                                                                    FontVariation(
                                                                        'wght',
                                                                        700.0),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                            // Add more options here if needed
                                                          ];
                                                        },
                                                      ),
                                                    )
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    // Profile image
                                                    CircleAvatar(
                                                      radius: 24,
                                                      backgroundColor:
                                                          Colors.grey[200],
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(30),
                                                        child: profileUrl
                                                                .isEmpty
                                                            ? Center(
                                                                child: Text(
                                                                  getInitials(
                                                                      fullName),
                                                                  style: const TextStyle(
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                ),
                                                              )
                                                            : CachedNetworkImage(
                                                                imageUrl:
                                                                    profileUrl,
                                                                width: 48,
                                                                height: 48,
                                                                fit: BoxFit
                                                                    .cover,
                                                                placeholder:
                                                                    (context,
                                                                            url) =>
                                                                        Center(
                                                                  child: Text(
                                                                    getInitials(
                                                                        fullName),
                                                                    style: const TextStyle(
                                                                        fontSize:
                                                                            16,
                                                                        fontWeight:
                                                                            FontWeight.bold),
                                                                  ),
                                                                ),
                                                                errorWidget:
                                                                    (context,
                                                                            url,
                                                                            error) =>
                                                                        Center(
                                                                  child: Text(
                                                                    getInitials(
                                                                        fullName),
                                                                    style: const TextStyle(
                                                                        fontSize:
                                                                            16,
                                                                        fontWeight:
                                                                            FontWeight.bold),
                                                                  ),
                                                                ),
                                                              ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 12),
                                                    // User info
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            controller
                                                                    .activeTripData
                                                                    .value
                                                                    .data
                                                                    ?.customerInfo
                                                                    ?.fullName ??
                                                                "Ashlynn Stanton",
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style:
                                                                const TextStyle(
                                                              color: Color(
                                                                  0xFF111111),
                                                              fontSize: 18,
                                                              fontFamily:
                                                                  'Red Hat Display',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    700.0),
                                                              ],
                                                            ),
                                                          ),
                                                          Visibility(
                                                            visible: controller
                                                                        .activeTripData
                                                                        .value
                                                                        .data
                                                                        ?.customerInfo
                                                                        ?.ratings !=
                                                                    null &&
                                                                (controller
                                                                            .activeTripData
                                                                            .value
                                                                            .data
                                                                            ?.customerInfo
                                                                            ?.ratings ??
                                                                        0) >
                                                                    0,
                                                            child: Row(
                                                              children: [
                                                                Icon(Icons.star,
                                                                    color: Color(
                                                                        0xffFFCE31),
                                                                    size: 16),
                                                                SizedBox(
                                                                    width: 4),
                                                                Text(
                                                                  controller
                                                                          .activeTripData
                                                                          .value
                                                                          .data
                                                                          ?.customerInfo
                                                                          ?.ratings
                                                                          .toString() ??
                                                                      '4.8 ',
                                                                  style:
                                                                      TextStyle(
                                                                    color: Color(
                                                                        0xFF777777),
                                                                    fontSize:
                                                                        15,
                                                                    fontFamily:
                                                                        'Red Hat Display',
                                                                    fontVariations: [
                                                                      FontVariation(
                                                                          'wght',
                                                                          500.0),
                                                                    ],
                                                                  ),
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    const Gap(5),
                                                    // Message and Call icons
                                                    GestureDetector(
                                                      onTap: () async {
                                                        log('pressed ${controller.activeTripData.value.data?.conversationId}');
                                                        controller
                                                            .conversationName
                                                            .value = controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.fullName ??
                                                            '';
                                                        controller
                                                            .conversationId
                                                            .value = controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.conversationId ??
                                                            '';
                                                        controller
                                                            .conversationRecieverId
                                                            .value = controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.id ??
                                                            '';
                                                        controller
                                                            .conversationRecieverPic
                                                            .value = controller
                                                                .activeTripData
                                                                .value
                                                                .data
                                                                ?.customerInfo
                                                                ?.profilePic ??
                                                            '';
                                                        await controller.getOldMessages(
                                                            controller
                                                                .conversationId
                                                                .value,
                                                            controller
                                                                .page.value,
                                                            controller
                                                                .limit.value,
                                                            'desc',
                                                            true);
                                                      },
                                                      child: Container(
                                                        width: 40,
                                                        height: 40,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(10.0),
                                                        decoration:
                                                            const BoxDecoration(
                                                                color: Color
                                                                    .fromRGBO(
                                                                        238,
                                                                        238,
                                                                        238,
                                                                        1),
                                                                shape: BoxShape
                                                                    .circle),
                                                        child: SvgPicture.asset(
                                                          messageIcon,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                    //TODO: commented call icon for now
                                                    // const Gap(16),
                                                    // Container(
                                                    //   width: 40,
                                                    //   height: 40,
                                                    //   padding:
                                                    //       const EdgeInsets.all(
                                                    //           10.0),
                                                    //   decoration:
                                                    //       const BoxDecoration(
                                                    //     color: Color.fromRGBO(
                                                    //         238, 238, 238, 1),
                                                    //     shape: BoxShape.circle,
                                                    //   ),
                                                    //   child: SvgPicture.asset(
                                                    //     phone,
                                                    //     color: Colors.black,
                                                    //   ),
                                                    // ),
                                                  ],
                                                ),
                                                const SizedBox(height: 16),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Show all stops if any
                                                    if (stops.isNotEmpty)
                                                      for (int i = 0;
                                                          i < stops.length;
                                                          i++) ...[
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              width: 20,
                                                              height: 20,
                                                              clipBehavior: Clip
                                                                  .antiAlias,
                                                              decoration:
                                                                  const BoxDecoration(),
                                                              child: Image.asset(
                                                                  directionIcon[
                                                                      i]), // Replace with your stop SVG
                                                            ),
                                                            const SizedBox(
                                                                width: 8),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    stops[i].address ??
                                                                        'New Delhi, Railway Station',
                                                                    style:
                                                                        TextStyle(
                                                                      color: const Color(
                                                                          0xFF111111),
                                                                      fontSize:
                                                                          14,
                                                                      fontFamily:
                                                                          'Red Hat Display',
                                                                      fontVariations: [
                                                                        FontVariation(
                                                                            'wght',
                                                                            600.0)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    'Stop point ${i + 1}',
                                                                    style:
                                                                        TextStyle(
                                                                      color: const Color(
                                                                          0xFF999999),
                                                                      fontSize:
                                                                          14,
                                                                      fontFamily:
                                                                          'Open',
                                                                      fontVariations: [
                                                                        FontVariation(
                                                                            'wght',
                                                                            600.0)
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                          height: 20.0,
                                                          child:
                                                              VerticalDivider(
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ],

                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Container(
                                                          width: 20,
                                                          height: 20,
                                                          clipBehavior:
                                                              Clip.antiAlias,
                                                          decoration:
                                                              const BoxDecoration(),
                                                          child: Image.asset(
                                                              dropoffEnd),
                                                        ),
                                                        const SizedBox(
                                                            width: 8),
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                controller
                                                                        .activeTripData
                                                                        .value
                                                                        .data
                                                                        ?.rideRequest
                                                                        ?.dropoffAddress ??
                                                                    'New Delhi, Railway Station',
                                                                style:
                                                                    const TextStyle(
                                                                  color: Color(
                                                                      0xFF111111),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Red Hat Display',
                                                                  fontVariations: <FontVariation>[
                                                                    FontVariation(
                                                                        'wght',
                                                                        600.0)
                                                                  ],
                                                                ),
                                                              ),
                                                              Text(
                                                                'Drop off location'
                                                                    .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Color(
                                                                      0xFF999999),
                                                                  fontSize: 14,
                                                                  fontFamily:
                                                                      'Open',
                                                                  fontVariations: <FontVariation>[
                                                                    FontVariation(
                                                                        'wght',
                                                                        600.0)
                                                                  ],
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    Gap(32),
                                                    SlideAction(
                                                      elevation: 0,
                                                      innerColor:
                                                          Colorx.primary,
                                                      outerColor:
                                                          const Color.fromRGBO(
                                                              24,
                                                              196,
                                                              184,
                                                              0.1),
                                                      borderRadius: 12,
                                                      height: 56,
                                                      sliderButtonIcon:
                                                          const Center(
                                                        child: Icon(
                                                          Icons
                                                              .keyboard_double_arrow_right,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          'Slide to complete ride'
                                                              .tr,
                                                          style: TextStyle(
                                                            color: const Color(
                                                                0xFF18C4B8),
                                                            fontSize: 16,
                                                            fontFamily:
                                                                'Red Hat Display',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght',
                                                                  700.0),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      onSubmit: () async {
                                                        if (controller
                                                            .buttonLoader
                                                            .value) {
                                                          return;
                                                        }
                                                        await controller.onFinishRide(
                                                            rideId: controller
                                                                .activeTripId
                                                                .value,
                                                            longitude: controller
                                                                .initialPosition
                                                                .value
                                                                .longitude,
                                                            latitude: controller
                                                                .initialPosition
                                                                .value
                                                                .latitude);
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
        );
      },
    );
  }
}

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    return Obx(
      () => Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
                top: 24.0, left: 16.0, right: 16.0, bottom: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top tab bar for 'Regular' and 'Intercity'
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          homeController.tabBarSelection.value = 'Regular';
                        },
                        child: _buildTabItem(
                          "Regular",
                          homeController.tabBarSelection.value == 'Regular'
                              ? true
                              : false,
                        ),
                      ),
                    ),
                    // const Gap(16),
                    // Obx(
                    //   () => Flexible(
                    //     child: GestureDetector(
                    //       onTap: () {
                    //         homeController.tabBarSelection.value = 'Bold miles';
                    //       },
                    //       child: _buildTabItem(
                    //         "Bold miles",
                    //         homeController.tabBarSelection.value == 'Bold miles'
                    //             ? true
                    //             : false,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    // const Gap(16),
                    // Obx(
                    //   () => Flexible(
                    //     child: GestureDetector(
                    //       onTap: () {
                    //         homeController.tabBarSelection.value =
                    //             '3rd party carrier';
                    //       },
                    //       child: _buildTabItem(
                    //         '3rd party carrier',
                    //         homeController.tabBarSelection.value ==
                    //                 '3rd party carrier'
                    //             ? true
                    //             : false,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                (homeController.authenticationController.newDriverModel.value
                                .vehicleId ??
                            '')
                        .isEmpty
                    ? Gap(32)
                    : const Gap(24),
                (homeController.authenticationController.newDriverModel.value
                                .vehicleId ??
                            '')
                        .isEmpty
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Color.fromRGBO(234, 67, 53, 1),
                            size: 24,
                          ),
                          Gap(8),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'No vehicles assigned'.tr,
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
                              GestureDetector(
                                onTap: () async {
                                  await Future.wait([
                                    homeController.newGetRentalsListing(),
                                    homeController.newGetAssignedVehicle(),
                                    homeController.getListingsCities(),
                                    homeController.getFuelTypesList(),
                                  ]).then((results) async {
                                    bool rentalsResult = results[0];
                                    bool assignedVehicleResult = results[1];

                                    if (rentalsResult &&
                                        assignedVehicleResult) {
                                      final assignedVehicle = homeController
                                          .newAssignedVehicle.value;
                                      if (assignedVehicle
                                                  .assignmentDetails?.id !=
                                              null &&
                                          homeController
                                                  .authenticationController
                                                  .newDriverModel
                                                  .value
                                                  .vehicleId !=
                                              null) {
                                        Get.to(() =>
                                            const AssignedlistingvehicleView());
                                      } else {
                                        Get.to(() => const RentalsView());
                                      }
                                    } else {
                                      if (!rentalsResult) {
                                        print("Error getting rentals listing");
                                      }
                                      if (!assignedVehicleResult) {
                                        print("Error getting assigned vehicle");
                                      }
                                    }
                                  });
                                },
                                child: Text(
                                  'View listings'.tr,
                                  style: TextStyle(
                                    color: const Color(0xFF18C4B8),
                                    fontSize: 14,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 400.0),
                                    ],
                                    decoration: TextDecoration.underline,
                                    decorationColor: Color(0xFF18C4B8),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total earnings'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              const Gap(16),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.euro_rounded,
                                    color: Colors.black,
                                  ),
                                  const Gap(8),
                                  Obx(
                                    () => Text(
                                      homeController.homeDriverAnalytics.value
                                              .data?.weeklySummary?.totalProfit
                                              ?.toStringAsFixed(2) ??
                                          '0.00',
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Gap(35),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Get.to(() => const Priority());
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border:
                                      Border.all(color: Colors.grey.shade300),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      height: 63,
                                      width: 63,
                                      child: CircularPercentIndicator(
                                        lineWidth: 3.5,
                                        reverse: true,
                                        radius: 30.0,
                                        percent: 0.0,
                                        backgroundColor: const Color.fromRGBO(
                                            230, 230, 230, 1),
                                        progressColor: const Color.fromRGBO(
                                            24, 196, 184, 1),
                                        center: Text(
                                          '0%',
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 13,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 700.0),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: 24,
                                          width: 24,
                                          child: Image.asset(greyGemBig),
                                        ),
                                        Gap(6),
                                        Text(
                                          'Rookie'.tr,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 12,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                        Gap(10),
                                        Row(
                                          children: [
                                            Text(
                                              'View details'.tr,
                                              style: TextStyle(
                                                color: Color(0xFF777777),
                                                fontSize: 12,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                            Gap(8),
                                            const Icon(
                                                Icons.keyboard_arrow_right)
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                (homeController.authenticationController.newDriverModel.value
                                .vehicleId ??
                            '')
                        .isEmpty
                    ? SizedBox.shrink()
                    : const Gap(8),
                // Row(
                //   children: [
                // Expanded(
                //   child: GestureDetector(
                //     onTap: () {
                //       Get.to(() => const Priority());
                //     },
                //     child: _buildGridItem(
                //       "Priority",
                //       "Level",
                //       false,
                //     ),
                //   ),
                // ),
                // const Gap(8),
                // Obx(
                //   () => Expanded(
                //     child:
                //         homeController.tabBarSelection.value == 'Bold miles'
                //             ? GestureDetector(
                //                 onTap: () {
                //                   // Get.to(() => const IntercityView());
                //                 },
                //                 child: _buildGridItem(
                //                   "Go to Intercity",
                //                   "",
                //                   false,
                //                 ),
                //               )
                //             : GestureDetector(
                //                 onTap: () {
                //                   Get.to(() => const DriverScore());
                //                 },
                //                 child: Obx(
                //                   () => _buildGridItem(
                //                     "Score",
                //                     "${homeController.driverAnalytics.value.ratingPercent == 'NaN' || homeController.driverAnalytics.value.ratingPercent == null ? '0' : homeController.driverAnalytics.value.ratingPercent}%",
                //                     false,
                //                   ),
                //                 ),
                //               ),
                //   ),
                // ),
                // const Gap(8),
                (homeController.authenticationController.newDriverModel.value
                                .vehicleId ??
                            '')
                        .isEmpty
                    ? SizedBox.shrink()
                    : GestureDetector(
                        onTap: () {
                          Get.to(() => const OffersScreen());
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: ShapeDecoration(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                width: 1,
                                color: const Color(0xFFEEEEEE),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            shadows: [
                              BoxShadow(
                                color: Color(0x0A000000),
                                blurRadius: 4,
                                offset: Offset(0, 4),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/svg/offer.svg',
                                    height: 48,
                                    width: 48,
                                  ),
                                  Gap(10),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Offers'.tr,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 600.0),
                                          ],
                                        ),
                                      ),
                                      Gap(8),
                                      Text(
                                        'Explore exclusive deals'.tr,
                                        style: TextStyle(
                                          color: const Color(0xFF999999),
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
                              const Icon(
                                Icons.keyboard_arrow_right,
                                color: Color(0xff777777),
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                        // child: _buildGridItem(
                        //   "Offers",
                        //   "Check",
                        //   true,
                        // ),
                      ),
              ],
            ),
            //   ],
            // ),
          ),
        ),
      ),
    );
  }

  // Helper function for the tab items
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
                  fontSize: 14,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                )
              : const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 14,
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
            width: 22,
            color: const Color.fromRGBO(24, 196, 184, 1),
          ),
      ],
    );
  }

  // Helper function for the grid items
  Widget _buildGridItem(String title, String subtitle, bool isOffer) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.tr,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Red Hat Display',
              fontVariations: [
                FontVariation('wght', 600.0),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              isOffer
                  ? SvgPicture.asset(homeoffericon)
                  : const SizedBox.shrink(),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 14,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
              const Spacer(),
              const Icon(Icons.keyboard_arrow_right)
            ],
          ),
        ],
      ),
    );
  }

  // Helper function for the grid items with an icon
  Widget _buildGridItemWithIcon(String title, String subtitle, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const Spacer(),
              Icon(icon, color: Colors.teal),
            ],
          ),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
