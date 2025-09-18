import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class NearbyFuelstationView extends StatelessWidget {
  const NearbyFuelstationView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: const Color.fromRGBO(247, 247, 247, 1),
      appBar: const ScreensAppbar(title: 'Near by fuel stations'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
              left: 16.0, right: 16.0, bottom: 10.0, top: 24.0),
          child: Column(
            children: [
              Obx(
                () => ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 16.0,
                  ),
                  shrinkWrap: true,
                  itemCount: controller.fuelStationData.value.places!.length,
                  itemBuilder: (context, index) {
                    final fuelPump =
                        controller.fuelStationData.value.places![index];
                    final photoUrl = controller
                        .getPhotoUrl(fuelPump.photos?.firstOrNull?.name);
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 96,
                            height: 120,
                            decoration: ShapeDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  photoUrl,
                                ),
                                fit: BoxFit.cover,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          const Gap(12),
                          Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  fuelPump.displayName!.text ??
                                      'Safada filling station',
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 600.0),
                                    ],
                                  ),
                                ),
                                const Gap(8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      phone,
                                      color:
                                          const Color.fromRGBO(24, 196, 184, 1),
                                    ),
                                    const Gap(4),
                                    Text(
                                      fuelPump.internationalPhoneNumber != null
                                          ? 'xxxxxx${fuelPump.internationalPhoneNumber!.substring(fuelPump.internationalPhoneNumber!.length - 4)}'
                                          : 'No phone available', // Default if the phone number is null
                                      style: const TextStyle(
                                        color: Color(0xFF777777),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset(
                                      pinfuel,
                                    ),
                                    const Gap(4),
                                    Text(
                                      controller.listofTime[index] ?? '15 min',
                                      style: const TextStyle(
                                        color: Color(0xFF777777),
                                        fontSize: 14,
                                        fontFamily: 'Red Hat Display',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const Gap(8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 5,
                                  ),
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFF18C4B8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Directions',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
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
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
