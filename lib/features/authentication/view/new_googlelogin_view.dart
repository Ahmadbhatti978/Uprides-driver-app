import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_main_view.dart';
import 'package:bold_driver/features/authentication/view/upload_profile_pic.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/api/api_helper.dart';

class NewGoogleloginView extends StatelessWidget {
  const NewGoogleloginView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.googleLoader.value,
        ),
        body: Padding(
          padding: EdgeInsets.only(
            top: 24,
            left: 16,
            right: 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let’s get you started!'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                Gap(24),
                TextFormField(
                  readOnly: true,
                  controller: authController.googleEmailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'Your email'.tr,
                    hintStyle: const TextStyle(
                      color: Color(0xFF777777),
                      fontSize: 16,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                    ),
                    fillColor: const Color.fromRGBO(243, 243, 243, 1),
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none, // Remove the border side
                    ),
                    disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none, // Remove the border side
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none, // Remove the border side
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none, // Remove the border side
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 17),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: Image.asset(verifiedIcon),
                      ),
                    ),
                  ),
                ),
                Gap(12),
                Obx(
                  () => TextFormField(
                    enabled: !authController.googleLoader.value,
                    controller: authController.googlePhoneController,
                    onChanged: (value) {
                      if (authController.isGooglePhoneVerified.value) {
                        authController.isGooglePhoneVerified.value = false;
                      }
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Obx(
                        () => SizedBox(
                          width: 80,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton2<Map<String, dynamic>>(
                              dropdownStyleData: DropdownStyleData(
                                width: Get.width / 1.5,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                ),
                              ),
                              dropdownSearchData: DropdownSearchData(
                                searchController:
                                    authController.countrySearchController,
                                searchInnerWidgetHeight: 50,
                                searchInnerWidget: Container(
                                  height: 50,
                                  padding: const EdgeInsets.only(
                                    top: 8,
                                    bottom: 4,
                                    right: 8,
                                    left: 8,
                                  ),
                                  child: TextFormField(
                                    expands: true,
                                    maxLines: null,
                                    controller:
                                        authController.countrySearchController,
                                    decoration: InputDecoration(
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                      hintText: 'Search for a country...',
                                      hintStyle: const TextStyle(fontSize: 12),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                                searchMatchFn: (item, searchValue) {
                                  return item.value?['label']
                                              ?.toString()
                                              .toLowerCase()
                                              .contains(
                                                  searchValue.toLowerCase()) ==
                                          true ||
                                      item.value?['phone']
                                              ?.toString()
                                              .toLowerCase()
                                              .contains(
                                                  searchValue.toLowerCase()) ==
                                          true;
                                },
                              ),
                              isExpanded: true,
                              customButton: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: Image.network(
                                        // Display the selected flag as the dropdown icon
                                        'https://flagcdn.com/w20/${countries.firstWhere(
                                              (country) =>
                                                  country['phone'] ==
                                                  authController
                                                      .selectedGooglePhoneCode
                                                      .value,
                                              orElse: () => countries[
                                                  138], // Default country flag if none matches
                                            )['code']!.toLowerCase()}.png',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  const Icon(Icons.keyboard_arrow_down_sharp)
                                ],
                              ),
                              items: countries.map((country) {
                                return DropdownMenuItem<Map<String, dynamic>>(
                                  value: country,
                                  child: Row(
                                    children: [
                                      // Image of the flag
                                      Image.network(
                                        'https://flagcdn.com/w20/${country['code']!.toLowerCase()}.png',
                                        width: 32,
                                        height: 32,
                                      ),
                                      const SizedBox(width: 10),
                                      // Country name and code
                                      Expanded(
                                        child: Text(
                                          '${country['label']} (+${country['phone']})',
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (Map<String, dynamic>? newValue) {
                                print(
                                    'selected number is ${newValue!['phone']}');
                                authController.selectedGooglePhoneCode.value =
                                    newValue['phone'];
                                authController.selectedGoogleCountryCode.value =
                                    newValue['code'];
                                if (authController
                                    .isGooglePhoneVerified.value) {
                                  authController.isGooglePhoneVerified.value =
                                      false;
                                }
                              },
                              onMenuStateChange: (isOpen) {
                                if (isOpen) {
                                  authController.countrySearchController
                                      .clear();
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                      fillColor: const Color.fromRGBO(243, 243, 243, 1),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 17),
                      suffixIcon: Obx(
                        () => Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: authController.isGooglePhoneVerified.value
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Image.asset(verifiedIcon),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (authController.googleLoader.value ||
                                            authController.phoneLoader.value) {
                                        } else if (authController
                                            .googlePhoneController
                                            .text
                                            .isEmpty) {
                                          showSnackBar(Get.context!,
                                              'Please enter a phone number');
                                        } else if (!(await authController
                                            .validatePhone(
                                                '+${authController.selectedGooglePhoneCode.value}${authController.googlePhoneController.text}',
                                                authController
                                                    .selectedGoogleCountryCode
                                                    .value))) {
                                          showSnackBar(Get.context!,
                                              'Please enter a valid phone number');
                                        } else {
                                          await authController
                                              .signupGooglePhone()
                                              .then(
                                            (value) {
                                              if (value) {
                                                PinDialog.show(
                                                  showTimer: true,
                                                  resendTap: () async {
                                                    await authController
                                                        .signupGooglePhone()
                                                        .then(
                                                      (value) {
                                                        if (value) {
                                                          showSnackBar(
                                                              Get.context!,
                                                              'Otp send');
                                                        }
                                                      },
                                                    );
                                                  },
                                                  isEmail: false,
                                                  title:
                                                      '+${authController.selectedGooglePhoneCode.value}-${authController.googlePhoneController.text}',
                                                  onConfirm: (otp) async {
                                                    if (otp.isEmpty ||
                                                        !RegExp(r'^[0-9]+$')
                                                            .hasMatch(otp)) {
                                                      print(
                                                          "Invalid input: $otp");
                                                      showSnackBar(Get.context!,
                                                          'Please enter only numeric values.');
                                                      return false; // Return false if OTP is invalid
                                                    }

                                                    print("Valid input: $otp");

                                                    bool isVerified =
                                                        await authController
                                                            .signupGoogleVerifyPhone(
                                                      isLogin: false,
                                                      isSocial: true,
                                                      email: authController
                                                              .googleEmailController
                                                              .text
                                                              .isNotEmpty
                                                          ? authController
                                                              .googleEmailController
                                                              .text
                                                          : '',
                                                      isPhoneChange: false,
                                                      otp: otp,
                                                      phone:
                                                          '+${authController.selectedGooglePhoneCode.value}${authController.googlePhoneController.text}',
                                                      token: authController
                                                          .phoneAuthToken.value,
                                                    );

                                                    if (isVerified) {
                                                      Get.back();
                                                      return true; // Return true if verification is successful
                                                    } else {
                                                      return false; // Return false if verification fails
                                                    }
                                                  },
                                                );
                                              }
                                            },
                                          );
                                        }
                                      },
                                      child: authController.phoneLoader.value
                                          ? CircularProgressIndicator(
                                              color: Colorx.primary,
                                            )
                                          : const Text(
                                              'verify',
                                              style: TextStyle(
                                                color: Color(0xFF18C4B8),
                                                decorationColor:
                                                    Color(0xFF18C4B8),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                decoration:
                                                    TextDecoration.underline,
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      hintText: 'xxxx xxx xxxx',
                      hintStyle: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Obx(
                  () => TextFormField(
                    enabled: !authController.googleLoader.value,
                    readOnly:
                        authController.isGoogleProvider.value ? true : false,
                    controller: authController.googleNameController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Your full name'.tr,
                      hintStyle: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                      fillColor: const Color.fromRGBO(243, 243, 243, 1),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 17),
                    ),
                  ),
                ),
                Gap(24),
                Obx(
                  () => FilledButton(
                      onPressed: () async {
                        if (authController.googleLoader.value) {
                        } else if (authController.isGooglePhoneVerified.value ==
                            false) {
                          showSnackBar(
                              Get.context!, 'Kindly verify phone first');
                        } else if (authController
                            .googleNameController.text.isEmpty) {
                          showSnackBar(Get.context!, 'Kindly enter name first');
                        } else {
                          await authController
                              .socialRegister(
                            email: authController.googleEmailController.text,
                            photoUrl: '',
                            name: authController.googleNameController.text,
                            provider: authController.isGoogleProvider.value
                                ? 'GOOGLE'
                                : 'APPLE',
                          )
                              .then(
                            (value) async {
                              if (usePersona) {
                                Get.back();
                              } else {
                                if (value) {
                                  authController.storageBox.write('authToken',
                                      authController.phoneAuthToken.value);
                                  // if (authController.isGoogleProvider.value) {
                                  //   // Get.to(() => const NewDocumentOption());
                                  //   await authController
                                  //       .updateLicenseType(isThirdParty: false)
                                  //       .then(
                                  //     (value) {
                                  //       if (value) {
                                  //         authController.tvdeDriverCertificate
                                  //             .value = null;
                                  //         authController
                                  //             .tvdeDriverCertificateUploaded
                                  //             .value = false;
                                  //         authController
                                  //             .tvdeDriverLicense.value = null;
                                  //         authController
                                  //             .tvdeDriverlicenseUploaded
                                  //             .value = false;
                                  //         authController
                                  //             .documentValidityDate.value = '';
                                  //         authController
                                  //             .tvdeProofOfIdentity.value = null;
                                  //         authController
                                  //             .tvdeProofOfIdentityUploaded
                                  //             .value = false;
                                  //         authController
                                  //             .tvdeCriminalRecord.value = null;
                                  //         authController
                                  //             .tvdeCriminalRecordUploaded
                                  //             .value = false;
                                  //         authController
                                  //             .isCheckBoxChecked.value = false;
                                  //         Get.to(() => const TvdeMainView());
                                  //       }
                                  //     },
                                  //   );
                                  // } else {
                                  //   Get.to(() => const UploadProfilePic());
                                  //   authController.storageBox
                                  //       .write('onCameraScreen', true);
                                  // }
                                  Get.to(() => const UploadProfilePic());
                                  authController.storageBox
                                      .write('onCameraScreen', true);
                                  authController.googlePhoneController.clear();
                                  authController.isGooglePhoneVerified.value =
                                      false;
                                }
                              }
                            },
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                        fixedSize: Size(Get.width, 56),
                      ),
                      child: authController.googleLoader.value
                          ? Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Continue',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
