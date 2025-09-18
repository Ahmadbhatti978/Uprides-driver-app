import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/rate_rider.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await controller.driverInvoiceSeen(rideId: controller.activeTripId.value);
    });
    return Scaffold(
      appBar: ScreensAppbar(
        showBackArrow: false,
        title: controller.activeTripData.value.data?.createdAt != null
            ? controller.formatAppBarDateTime(
                controller.activeTripData.value.data?.createdAt ??
                    DateTime.now())
            : '24 Jun, 2024, 6:17',
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 10),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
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
                          child: SvgPicture.asset(pickup),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                              SizedBox(
                                width: double.infinity,
                                child: Text(
                                  controller.activeTripData.value.data
                                          ?.rideRequest?.pickupAddress ??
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
                      ],
                    ),
                    // const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Row(
                        children: [
                          SvgPicture.asset(line),
                        ],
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
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(
                                width: double.infinity,
                                child: Text(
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
                              ),
                              Obx(
                                () => SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    controller.activeTripData.value.data
                                            ?.rideRequest?.dropoffAddress ??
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
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Uprides Regular',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(supportIcon),
                            Gap(8),
                            Text(
                              'Need help?',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400),
                                ],
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(24),
                    // Image.asset(map1),
                    Container(
                      height: 140,
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            width: 1,
                            color: const Color(0xFFDDDDDD),
                          ),
                        ),
                      ),
                      child: Obx(
                        () => GoogleMap(
                          onMapCreated: controller
                              .onInvoiceMapCreated, // Initialize map controller
                          initialCameraPosition: CameraPosition(
                            target: controller.invoiceCurrentPosition.value,
                            zoom: 16.0,
                          ),
                          markers: controller.invoiceMarkers,
                          polylines: controller.invoicePolylines,
                          compassEnabled: false,
                          zoomControlsEnabled: false,
                          zoomGesturesEnabled: false,
                        ),
                      ),
                      // Show loading until map is ready
                    ),
                    const Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Duration',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                            Gap(8),
                            Text(
                              '${controller.invoiceData.value.data?.duration ?? 0} min',
                              // '${((controller.activeTripData.value.data?.rideRequest?.totalEta ?? 0) / 60).round().toStringAsFixed(1)} min',
                              style: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Distance',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                            Gap(8),
                            Text(
                              '${controller.invoiceData.value.data?.distance ?? 0} km',
                              // '${((controller.activeTripData.value.data?.rideRequest?.distanceInMeters ?? 0) / 1000).toStringAsFixed(1)} km',
                              style: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(diamondSymbol),
                        Gap(8),
                        Text(
                          '12 points earned',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      color: Color(0xffEEEEEE),
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Base fare',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 500.0),
                            ],
                          ),
                        ),
                        Text(
                          '${controller.invoiceData.value.data?.fare?.toStringAsFixed(2) ?? '23.01'} €',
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
                    Gap(8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'VAT',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 500.0),
                            ],
                          ),
                        ),
                        Text(
                          '${controller.invoiceData.value.data?.vat?.toStringAsFixed(2) ?? '23.01'} €',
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
                    Gap(8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Payment Gateway Fee',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 500.0),
                            ],
                          ),
                        ),
                        Text(
                          '-1 €',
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
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'My Earning',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                        Text(
                          '${controller.invoiceData.value.data?.driverEarnings?.toStringAsFixed(2) ?? '23.01'} €',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                Get.to(() => RateRiderView());
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 56),
              ),
              child: Text('Rate Customer'),
            ),
            Gap(20),
          ],
        ),
      ),
    );
  }
}
