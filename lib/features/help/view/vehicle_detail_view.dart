import 'package:bold_driver/features/help/view/organization_vehicle_list.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:bold_driver/features/home/model/organization_list_vehicle.dart'
    as organization;

class VehicleDetails extends StatelessWidget {
  const VehicleDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 247, 247, 1),
      appBar: ScreensAppbar(title: 'Vehicles'.tr),
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SizedBox(
                    width: 150,
                    height: 150,
                    child: CachedNetworkImage(
                      imageUrl: homeController.vehicleInfo.value.data
                              ?.organizationDetails?.profilePic ??
                          '',
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => const Image(
                        image: AssetImage(organizationImageBig),
                        fit: BoxFit.cover,
                        width: 150,
                        height: 150,
                      ),
                    ),
                  ),
                ),
                Gap(32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        homeController.vehicleInfo.value.data
                                ?.organizationDetails?.name ??
                            'ABC Organisation',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                    ),
                    Gap(20),
                    Text(
                      homeController.vehicleInfo.value.data?.assignmentDetails
                              ?.vehicleId?.registrationNumber ??
                          'EUHR5326',
                      style: TextStyle(
                        color: const Color(0xFF18C4B8),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        '${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.brandName ?? 'Flat'} ${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.model ?? 'Tipo'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                    ),
                    Flexible(
                      child: Text(
                        homeController.vehicleInfo.value.data?.assignmentDetails
                                    ?.vehicleId?.createdAt !=
                                null
                            ? 'joined_on'.trParams({
                                'date': DateFormat("d MMMM, yyyy").format(
                                  homeController.vehicleInfo.value.data!
                                      .assignmentDetails!.vehicleId!.createdAt!,
                                ),
                              })
                            : 'EUHR5326',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: const Color(0xFF18C4B8),
                          fontSize: 14,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(8),
                Text(
                  'manage_vehicles_text'.trParams({
                    'orgName': homeController.vehicleInfo.value.data
                            ?.organizationDetails?.name ??
                        'ABC Organisation'
                  }),
                  style: TextStyle(
                    color: const Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
                Gap(48),
                FilledButton(
                  style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width, 56),
                      backgroundColor: Color.fromRGBO(221, 221, 221, 1)),
                  onPressed: () async {
                    if (homeController.organizationVehicleLoading.value) {
                      return;
                    }
                    homeController.organizationVehiclePage.value = 1;
                    homeController.organizationVehicleListData.clear();
                    homeController.selectedVehicleForRide.value =
                        organization.Result();
                    await homeController.getOrganizationVehicleList(
                        page: homeController.organizationVehiclePage.value);
                    Get.to(() => OrganizationVehicleList());
                  },
                  child: homeController.organizationVehicleLoading.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.black,
                          ),
                        )
                      : Text(
                          'Manage vehicles'.tr,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 500.0),
                            ],
                          ),
                        ),
                ),
                Gap(50),
                Container(
                  decoration: ShapeDecoration(
                    color: const Color(0xFFEEEEEE),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 16.0, left: 24, right: 24, bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: ShapeDecoration(
                                image: DecorationImage(
                                  image: NetworkImage(homeController
                                          .vehicleInfo
                                          .value
                                          .data
                                          ?.assignmentDetails
                                          ?.vehicleId
                                          ?.vehicleImage ??
                                      "https://placehold.co/50x50"),
                                  fit: BoxFit.cover,
                                ),
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(
                                    width: 1,
                                    strokeAlign: BorderSide.strokeAlignCenter,
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.circular(46),
                                ),
                                shadows: [
                                  BoxShadow(
                                    color: Color(0x19000000),
                                    blurRadius: 10.39,
                                    offset: Offset(0, 5.20),
                                    spreadRadius: 0,
                                  )
                                ],
                              ),
                            ),
                            Gap(16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Assigned Vehicle'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                  Gap(4),
                                  Text(
                                    '${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.brandName ?? 'Flat'} '
                                    '${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.model ?? 'Tipo'}',
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 14,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Divider(
                        endIndent: 20,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.only(
                            left: 16, top: 16, bottom: 21, right: 16),
                        child: Row(
                          children: [
                            Text(
                              'Service type:'.tr,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 500.0),
                                ],
                              ),
                            ),
                            Gap(16),
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: Image.asset(pickupGreen),
                            ),
                            Gap(4),
                            Text(
                              'Subscription',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 500.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
