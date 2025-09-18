import 'package:bold_driver/features/help/controller/help_controller.dart';
import 'package:bold_driver/features/help/view/customer_support_view.dart';
import 'package:bold_driver/features/help/view/essentials_view.dart';
import 'package:bold_driver/features/help/view/help_view.dart';
import 'package:bold_driver/features/help/view/ontheroad_view.dart';
import 'package:bold_driver/features/help/view/organization_vehicle_list.dart';
import 'package:bold_driver/features/help/view/safety_view.dart';
import 'package:bold_driver/features/help/view/vehicle_detail_view.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intercom_flutter/intercom_flutter.dart';
import 'package:bold_driver/features/home/model/organization_list_vehicle.dart'
    as organization;
import 'document_screen/documents_view.dart';
import 'sos_view.dart';

class HelpDriverView extends StatelessWidget {
  const HelpDriverView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HelpController());
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: ScreensAppbar(
        title: 'Driver Help'.tr,
        showBackArrow: false,
      ),
      // appBar: AppBar(
      //   surfaceTintColor: Colors.white,
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      //   title: Text(
      //     'Driver Help'.tr,
      //     style: TextStyle(
      //       color: Colors.black,
      //       fontSize: 20,
      //       fontFamily: 'Red Hat Display',
      //       fontVariations: [
      //         FontVariation('wght', 700.0),
      //       ],
      //     ),
      //   ),
      // ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const ShapeDecoration(
                  // color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8),
                    ),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    top: 16.0,
                    left: 23.0,
                    right: 23.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contact support'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 700.0)
                          ],
                        ),
                      ),
                      const Gap(8),
                      InkWell(
                        onTap: () async {
                          // Get.to(() => const CustomerSupportView());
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
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(sendamessage),
                                      ),
                                      const Gap(8),
                                      Text(
                                        'Support'.tr,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: <FontVariation>[
                                            FontVariation('wght', 600.0)
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Color(0xff777777),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      // const Divider(                    color: Color.fromRGBO(238, 238, 238, 1),),
                      // InkWell(
                      //   onTap: () {
                      //     Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //           builder: (context) => const MessagesView(),
                      //         ));
                      //   },
                      //   child: Container(
                      //     padding: const EdgeInsets.symmetric(vertical: 16),
                      //     child: Column(
                      //       mainAxisAlignment: MainAxisAlignment.start,
                      //       crossAxisAlignment: CrossAxisAlignment.end,
                      //       children: [
                      //         Row(
                      //           mainAxisAlignment:
                      //               MainAxisAlignment.spaceBetween,
                      //           crossAxisAlignment: CrossAxisAlignment.center,
                      //           children: [
                      //             Row(
                      //               mainAxisAlignment: MainAxisAlignment.start,
                      //               crossAxisAlignment:
                      //                   CrossAxisAlignment.center,
                      //               children: [
                      //                 SizedBox(
                      //                   width: 24,
                      //                   height: 24,
                      //                   child: SvgPicture.asset(messagehelp),
                      //                 ),
                      //                 const Gap(8),
                      //                 const Text(
                      //                   'Messages',
                      //                   style: TextStyle(
                      //                     color: Colors.black,
                      //                     fontSize: 16,
                      //                     fontFamily: 'Red Hat Display',
                      //                     fontVariations: <FontVariation>[
                      //                       FontVariation('wght', 600.0)
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //             const Icon(
                      //               Icons.arrow_forward_ios,
                      //               color: Color(0xff777777),
                      //             )
                      //           ],
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      const Divider(
                        color: Color.fromRGBO(238, 238, 238, 1),
                      ),
                      InkWell(
                        onTap: () {
                          Get.to(() => const HelpView());
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(searchhelp),
                                      ),
                                      const Gap(8),
                                      Text(
                                        'Browse help articles'.tr,
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: <FontVariation>[
                                            FontVariation('wght', 600.0)
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Color(0xff777777),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Gap(30),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'Guidance Centre'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 20,
                              fontFamily: 'Red Hat Display',
                              fontVariations: <FontVariation>[
                                FontVariation('wght', 700.0)
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(16),
                    Container(
                      padding: const EdgeInsets.only(
                        left: 16.0,
                        right: 14.0,
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const SafetyView());
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFFEFEFEF),
                                        shape: RoundedRectangleBorder(),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 101,
                                            height: 101,
                                            child: Image(
                                              image: AssetImage(safetyImage),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(8),
                                    Text(
                                      'Safety'.tr,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                    const Gap(4),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(12),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const EssentialsView());
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFFEFEFEF),
                                        shape: RoundedRectangleBorder(),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 101,
                                            height: 101,
                                            child: Image(
                                              image: AssetImage(essentials),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(8),
                                    Text(
                                      'Essentials'.tr,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                    const Gap(4),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(12),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => const OntheroadView());
                              },
                              child: Container(
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: const ShapeDecoration(
                                        color: Color(0xFFEFEFEF),
                                        shape: RoundedRectangleBorder(),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 101,
                                            height: 101,
                                            child: Image(
                                              image: AssetImage(ontheroad),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Gap(8),
                                    Text(
                                      'Driver Score'.tr,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                    const Gap(4),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // TODO: Commented for now because we don't have sos view
                    // const Gap(12),
                    // Padding(
                    //   padding: const EdgeInsets.only(left: 16.0),
                    //   child: Row(
                    //     children: [
                    //       GestureDetector(
                    //         onTap: () {
                    //           Get.to(() => const SosView());
                    //         },
                    //         child: Container(
                    //           decoration: const BoxDecoration(
                    //             color: Colors.white,
                    //             borderRadius: BorderRadius.only(
                    //               bottomLeft: Radius.circular(8),
                    //               bottomRight: Radius.circular(8),
                    //             ),
                    //           ),
                    //           child: Column(
                    //             mainAxisAlignment: MainAxisAlignment.start,
                    //             crossAxisAlignment: CrossAxisAlignment.center,
                    //             children: [
                    //               Container(
                    //                 padding: const EdgeInsets.all(5),
                    //                 decoration: const ShapeDecoration(
                    //                   color: Color(0xFFEFEFEF),
                    //                   shape: RoundedRectangleBorder(),
                    //                 ),
                    //                 child: const Row(
                    //                   mainAxisAlignment: MainAxisAlignment.start,
                    //                   crossAxisAlignment:
                    //                       CrossAxisAlignment.center,
                    //                   children: [
                    //                     SizedBox(
                    //                       width: 101,
                    //                       height: 101,
                    //                       child: Image(
                    //                         image: AssetImage(sosImage),
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ),
                    //               const Gap(8),
                    //               Text(
                    //                 'SOS'.tr,
                    //                 style: TextStyle(
                    //                   color: Colors.black,
                    //                   fontSize: 16,
                    //                   fontFamily: 'Red Hat Display',
                    //                   fontVariations: <FontVariation>[
                    //                     FontVariation('wght', 600.0)
                    //                   ],
                    //                 ),
                    //               ),
                    //               const Gap(4),
                    //             ],
                    //           ),
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(30),
          Container(
            decoration: const ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(
                left: 23.0,
                right: 23.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(
                    () => Visibility(
                      visible: controller
                              .homeController
                              .authenticationController
                              .newDriverModel
                              .value
                              .organizationId !=
                          null,
                      child: Text(
                        'Driver Portal'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 700.0)
                          ],
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: true,
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Get.to(() => const DocumentsView());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Driver documents'.tr,
                                      style: TextStyle(
                                        color: Color(0xFF777777),
                                        fontSize: 16,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: <FontVariation>[
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xff777777),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Divider(
                    color: Color.fromRGBO(238, 238, 238, 1),
                  ),
                  Obx(
                    () => controller.homeController.authenticationController
                                .newDriverModel.value.organizationId !=
                            null
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  if (controller
                                          .homeController
                                          .authenticationController
                                          .newDriverModel
                                          .value
                                          .vehicleId ==
                                      null) {
                                    controller.homeController
                                        .organizationVehiclePage.value = 1;
                                    controller.homeController
                                        .organizationVehicleListData
                                        .clear();
                                    controller
                                        .homeController
                                        .selectedVehicleForRide
                                        .value = organization.Result();
                                    await controller.homeController
                                        .getOrganizationVehicleList(
                                            page: controller.homeController
                                                .organizationVehiclePage.value);
                                    Get.to(() => OrganizationVehicleList());
                                  } else {
                                    await controller.homeController
                                        .getVehicleInfo(
                                            vehicleId: controller
                                                .homeController
                                                .authenticationController
                                                .newDriverModel
                                                .value
                                                .vehicleId
                                                .toString());
                                    if (controller
                                            .homeController
                                            .vehicleInfo
                                            .value
                                            .data
                                            ?.assignmentDetails
                                            ?.id ==
                                        null) {
                                      controller.homeController
                                          .organizationVehiclePage.value = 1;
                                      controller.homeController
                                          .organizationVehicleListData
                                          .clear();
                                      controller
                                          .homeController
                                          .selectedVehicleForRide
                                          .value = organization.Result();
                                      await controller.homeController
                                          .getOrganizationVehicleList(
                                              page: controller
                                                  .homeController
                                                  .organizationVehiclePage
                                                  .value);
                                      Get.to(() => OrganizationVehicleList());
                                    } else {
                                      Get.to(() => const VehicleDetails());
                                    }
                                  }
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Text(
                                                'Vehicle Details'.tr,
                                                style: TextStyle(
                                                  color: Color(0xFF777777),
                                                  fontSize: 16,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: <FontVariation>[
                                                    FontVariation('wght', 600.0)
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: Color(0xff777777),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Divider(
                                color: Color.fromRGBO(238, 238, 238, 1),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
