import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class LanguageSelect extends StatelessWidget {
  const LanguageSelect({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SplashController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.only(
          top: (Get.context?.mediaQueryPadding.top ?? 0) + kToolbarHeight + 30,
          left: 16.0,
          right: 16.0,
          bottom: 30.0,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.asset(lang_image),
                    const Gap(80),
                    // TODO: Search field commeted for now. we can use it later
                    // TextFormField(
                    //   onChanged: (value) {
                    //     if (value.isEmpty) {
                    //       controller.searchStart.value = false;
                    //     } else {
                    //       controller.searchQuery.value = value;
                    //       controller.searchStart.value = true;
                    //     }
                    //   },
                    //   decoration: InputDecoration(
                    //     border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(34),
                    //       borderSide: const BorderSide(
                    //           width: 0.50, color: Colors.black),
                    //     ),
                    //     disabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(34),
                    //       borderSide: const BorderSide(
                    //           width: 0.50, color: Colors.black),
                    //     ),
                    //     enabledBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(34),
                    //       borderSide: const BorderSide(
                    //           width: 0.50, color: Colors.black),
                    //     ),
                    //     focusedBorder: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(34),
                    //       borderSide: const BorderSide(
                    //           width: 0.50, color: Colors.black),
                    //     ),
                    //     contentPadding: const EdgeInsets.symmetric(
                    //         horizontal: 8, vertical: 15),
                    //     hintText: 'Search your preferred language here'.tr,
                    //     hintStyle: const TextStyle(
                    //       color: Colors.black,
                    //       fontSize: 12,
                    //       fontFamily: 'Red Hat Display',
                    //       fontVariations: [
                    //         FontVariation('wght', 400.0),
                    //       ],
                    //     ),
                    //     prefixIcon: const Icon(
                    //       Icons.search,
                    //       size: 24,
                    //     ),
                    //   ),
                    // ),
                    // const Gap(45),
                    Obx(
                      () {
                        final filteredLanguageList =
                            controller.searchStart.value
                                ? controller.languageList.where((language) {
                                    final name = language['languageName']!
                                        .toString()
                                        .toLowerCase();
                                    return name
                                        .contains(controller.searchQuery.value);
                                  }).toList()
                                : controller.languageList;

                        return GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16.0,
                            crossAxisSpacing: 20.0,
                            childAspectRatio: 2.5,
                          ),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: filteredLanguageList.length,
                          itemBuilder: (context, index) {
                            final language = filteredLanguageList[index];
                            return GestureDetector(
                              onTap: () {
                                controller.languageSelect.value =
                                    language['locale'] as Locale;
                                Get.updateLocale(language['locale'] as Locale);
                              },
                              child: Obx(
                                () => buildCustomButton(
                                  language['languageName']!.toString(),
                                  language['locale']
                                      as Locale, // or full locale if needed
                                  controller.languageSelect.value,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const Gap(30),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: FilledButton(
                onPressed: () {
                  controller.saveLanguage(controller.languageSelect.value);
                },
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.size.width, 56),
                  backgroundColor: Color.fromRGBO(24, 196, 184, 1),
                ),
                child: Text(
                  'Continue'.tr,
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

  Widget buildCustomButton(String name, Locale locale, Locale selectedLocale) {
    final isSelected = locale.languageCode == selectedLocale.languageCode &&
        locale.countryCode == selectedLocale.countryCode;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
      decoration: ShapeDecoration(
        color: isSelected ? Color.fromRGBO(24, 196, 184, 1) : Colors.white,
        shape: RoundedRectangleBorder(
          side: isSelected
              ? const BorderSide(width: 0.0, color: Colors.transparent)
              : const BorderSide(
                  width: 0.50,
                  color: Color.fromRGBO(119, 119, 119, 1),
                ),
          borderRadius: BorderRadius.circular(34),
        ),
      ),
      child: Center(
        child: Text(
          name,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 18,
            fontFamily: 'Red Hat Display',
            fontVariations: const [
              FontVariation('wght', 600.0),
            ],
          ),
        ),
      ),
    );
  }
}
