import 'package:bold_driver/features/profile/controller/editprofile_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:country_flags/country_flags.dart';

class EditLanguageSelect extends StatelessWidget {
  const EditLanguageSelect({super.key});

  @override
  Widget build(BuildContext context) {
    final editController = Get.find<EditprofileController>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(title: 'Profile Settings'.tr),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: editController.languageList.length,
                    itemBuilder: (context, index) {
                      final lang = editController.languageList[index];
                      final langLocale = lang['locale'] as Locale;

                      return Obx(() {
                        final isSelected =
                            editController.languageSelectForList.value ==
                                langLocale;

                        return InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          onTap: () {
                            editController.languageSelectForList.value =
                                langLocale;
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            decoration: isSelected
                                ? ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      side: const BorderSide(width: 1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  )
                                : null,
                            child: Row(
                              children: [
                                CountryFlag.fromCountryCode(
                                  langLocale.countryCode!,
                                  height: 32,
                                  width: 32,
                                  shape: Circle(),
                                ),
                                Gap(16),
                                Text(
                                  lang['languageName'].toString(),
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: isSelected
                                        ? Colors.black
                                        : const Color(0xFF777777),
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation(
                                          'wght', isSelected ? 500.0 : 400.0),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      });
                    },
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: FilledButton(
              onPressed: () {
                editController
                    .saveLanguage(editController.languageSelectForList.value);
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 56),
              ),
              child: Text('Continue'.tr),
            ),
          ),
          Gap(30),
        ],
      ),
    );
  }
}
