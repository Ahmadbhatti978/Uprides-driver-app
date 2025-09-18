import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/model/active_trip_model.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RateRiderView extends StatelessWidget {
  const RateRiderView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      appBar: const ScreensAppbar(
        title: 'Rate Rider',
        showBackArrow: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Obx(
            () => Column(
              children: [
                const Gap(26),
                const Text(
                  'How was your trip with',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 700.0)
                    ],
                  ),
                ),
                const Gap(16),
                SizedBox(
                  width: 60,
                  height: 60,
                  child: CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.grey[200],
                    child: controller.activeTripData.value.data?.customerInfo
                                ?.profilePic?.isEmpty ??
                            true
                        ? Image.asset(
                            demoImage,
                            fit: BoxFit.cover,
                            width: 60,
                            height: 60,
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: FadeInImage(
                              fit: BoxFit.cover,
                              width: 60,
                              height: 60,
                              placeholder: AssetImage(demoImage),
                              image: NetworkImage(
                                controller.activeTripData.value.data
                                        ?.customerInfo?.profilePic ??
                                    '',
                              ),
                              imageErrorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  demoImage,
                                  fit: BoxFit.cover,
                                  width: 60,
                                  height: 60,
                                );
                              },
                            ),
                          ),
                  ),
                ),
                const Gap(8),
                Text(
                  controller
                          .activeTripData.value.data?.customerInfo!.fullName ??
                      "Ashlynn Stanton",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Open',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
                const Gap(48),
                Container(
                  width: 160,
                  height: 46,
                  padding: const EdgeInsets.all(10),
                  decoration: ShapeDecoration(
                    color: const Color(0xFFEEEEEE),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    '${controller.activeTripData.value.data?.capturedAmount!.toStringAsFixed(1)}\$ - ${((controller.activeTripData.value.data?.rideRequest?.totalEta)! / 60).round()} min',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF111111),
                      fontSize: 20,
                      fontFamily: 'Red Hat Display',
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 700.0)
                      ],
                    ),
                  ),
                ),
                const Gap(48),
                const Text(
                  'Your overall rating',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 500.0)
                    ],
                  ),
                ),
                const Gap(16),
                Center(
                  child: RatingBar.builder(
                    initialRating: controller.rating.value.toDouble(),
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    itemSize: 40.0,
                    itemBuilder: (context, index) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      controller.rating.value = rating.toInt();
                      controller.rating.refresh();
                    },
                  ),
                ),
                const Gap(16),
                TextField(
                  onTapOutside: (event) {
                    FocusScope.of(context).unfocus();
                  },
                  controller: controller.ratingController,
                  maxLines: 4,
                  decoration: InputDecoration(
                      hintText: 'Add your review here...',
                      hintStyle: TextStyle(
                        color: Color(0xFFAAAAAA),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 400.0)
                        ],
                      )),
                ),
                const Gap(48),
                FilledButton(
                    onPressed: () async {
                      if (controller.rating.value <= 2 &&
                          controller.ratingController.text.isEmpty) {
                        showSnackBar(
                            Get.context!, 'Kindly enter review reason');
                      } else {
                        print('pressed');
                        await controller
                            .onRatingRide(
                                rideId: controller.activeTripId.value,
                                rating: controller.rating.value,
                                comments: controller.ratingController.text)
                            .then(
                          (value) {
                            if (value) {
                              Get.until((route) =>
                                  Get.currentRoute ==
                                  '/HomeBottomNavigationView');
                              controller.rating.value = 0;
                              controller.rating.refresh();
                              controller.ratingController.clear();
                              controller.activeTripId.value = '';
                              controller.activeTripId.refresh();
                              Future.delayed(
                                Duration(seconds: 10),
                                () {
                                  controller.activeTripData.value =
                                      ActiveTripModel();
                                  controller.activeTripData.refresh();
                                  log('Unsent payloads cleared');
                                  controller.authenticationController.storageBox
                                      .remove('unsent_payloads');
                                },
                              );
                            }
                          },
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.size.width, 56),
                    ),
                    child: const Text("Submit"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
