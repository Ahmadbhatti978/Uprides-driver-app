import 'dart:developer';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/home/view/priority.dart';
import 'package:bold_driver/features/home/view/rental_chatscreen.dart';
import 'package:bold_driver/features/profile/controller/editprofile_controller.dart';
import 'package:bold_driver/features/profile/view/edit_language_select.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/contact_support_dialog.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:country_flags/country_flags.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../util/consts.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final editController = Get.put(EditprofileController());
    String getInitials(String fullName) {
      final parts =
          fullName.trim().split(" ").where((e) => e.trim().isNotEmpty).toList();

      if (parts.isEmpty) return "?"; // fallback if name is empty

      final first = parts.first.isNotEmpty ? parts.first[0].toUpperCase() : "";
      final last = parts.length > 1 && parts[1].isNotEmpty
          ? parts[1][0].toUpperCase()
          : "";

      // If both initials exist, return them together
      if (first.isNotEmpty && last.isNotEmpty) return first + last;

      // If only first exists
      if (first.isNotEmpty) return first;

      // If only last exists
      if (last.isNotEmpty) return last;

      return "?"; // fallback if both are empty
    }

    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 247, 247, 1),
      appBar: ScreensAppbar(title: 'Profile Settings'.tr),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(20),
                  Obx(
                    () => Center(
                      child: GestureDetector(
                        onTap: () {
                          ContactSupportDialog.show(Get.context!,
                              'Photo, Name, Email and Phone number can’t be edited. Please contact us if you want to update anything.');
                        },
                        child: Stack(
                          children: [
                            Container(
                              width: 128,
                              height: 128,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0x19000000),
                                    blurRadius: 10.39,
                                    offset: Offset(0, 5.20),
                                    spreadRadius: 0,
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                  child: editController.isUploadingImage.value
                                      ? const Center(
                                          child: CircularProgressIndicator(
                                            color: Color(0xFF18C4B8),
                                          ),
                                        )
                                      : CachedNetworkImage(
                                          imageUrl:
                                              editController.profilePhoto.value,
                                          fit: BoxFit.cover,
                                          errorWidget: (context, url, error) =>
                                              Builder(builder: (context) {
                                            final initals = getInitials(
                                                editController
                                                        .authenticationController
                                                        .newDriverModel
                                                        .value
                                                        .fullName ??
                                                    '');
                                            return CircleAvatar(
                                              child: Text(
                                                initals,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 40,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            );
                                          }),
                                        )),
                            ),
                            // Positioned(
                            //   bottom: 0,
                            //   right: 0,
                            //   child: GestureDetector(
                            //     onTap: () async {
                            //       if (editController
                            //           .isEditProfileButton.value) {
                            //       } else {
                            //         editController.profileImage.value =
                            //             await dialogImageOption(Get.context!,
                            //                 showFilesOption: false);
                            //         if (editController.profileImage.value !=
                            //             null) {
                            //           log('path is ${editController.profileImage.value}');
                            //           await editController
                            //               .updateProfile(
                            //                   pic: editController
                            //                       .profileImage.value)
                            //               .then(
                            //             (value) {
                            //               if (value) {
                            //                 editController.profilePhoto
                            //                     .value = editController
                            //                         .authenticationController
                            //                         .newDriverModel
                            //                         .value
                            //                         .profilePic ??
                            //                     '';
                            //                 editController.fullNameShow
                            //                     .refresh();
                            //                 showSnackBar(Get.context!,
                            //                     'Profile Updated');
                            //               }
                            //             },
                            //           );
                            //         }
                            //       }
                            //     },
                            //     child: Container(
                            //       width: 24,
                            //       height: 24,
                            //       decoration: const ShapeDecoration(
                            //         color: Color(0xFF18C4B8),
                            //         shape: OvalBorder(),
                            //       ),
                            //       child: const Icon(
                            //         Icons.add,
                            //         color: Colors.white,
                            //         size: 16,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Gap(8),
                  Obx(
                    () => Center(
                      child: Text(
                        editController.authenticationController.newDriverModel
                                .value.fullName ??
                            'Ryan Rosser',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 700.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => Center(
                      child: GestureDetector(
                        onTap: () {
                          ContactSupportDialog.show(Get.context!,
                              'Photo, Name, Email and Phone number can’t be edited. Please contact us if you want to update anything.');
                        },
                        child: Text(
                          editController.authenticationController.newDriverModel
                                  .value.email ??
                              'Ryan Rosser',
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Gap(8),
                  Obx(
                    () => Center(
                      child: Text(
                        'joined_since'.trParams({
                          'year': editController.authenticationController
                                  .newDriverModel.value.createdAt?.year
                                  .toString() ??
                              '2021',
                        }),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Gap(27),
                  Center(
                    child: Text(
                      'Achievements'.tr,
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
                  Gap(12),
                  Center(
                    child: Container(
                      height: 24,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: ShapeDecoration(
                        color: const Color(0x1E18C4B8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Visibility(
                            visible: editController.authenticationController
                                    .newDriverModel.value.ratingCount !=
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
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 700.0),
                                          ],
                                        ),
                                      ),
                                      TextSpan(
                                        text: editController
                                                .authenticationController
                                                .newDriverModel
                                                .value
                                                .rating
                                                ?.toStringAsFixed(1) ??
                                            '0.0',
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 600.0),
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
                        ],
                      ),
                    ),
                  ),
                  Gap(14),
                  Divider(
                    color: Color.fromRGBO(238, 238, 238, 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Gap(51),
                        Text(
                          'Your Weekly Statistics'.tr,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 500.0),
                            ],
                          ),
                        ),
                        Gap(16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 24),
                              decoration: ShapeDecoration(
                                color: const Color(0x0C18C4B8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      'Driving hours'.tr,
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: CircularPercentIndicator(
                                      reverse: true,
                                      radius: 25,
                                      lineWidth: 5,
                                      percent: 0.0,
                                      progressColor: Colorx.primary,
                                      backgroundColor:
                                          Color.fromRGBO(218, 218, 218, 1),
                                      center: Text(
                                        '0h',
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
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      '0h more than last week'.tr,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 24),
                              decoration: ShapeDecoration(
                                color: const Color(0x0C18C4B8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      'Regular trips'.tr,
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: CircularPercentIndicator(
                                      reverse: true,
                                      radius: 25,
                                      lineWidth: 5,
                                      percent: 0.0,
                                      progressColor: Colorx.primary,
                                      backgroundColor:
                                          Color.fromRGBO(218, 218, 218, 1),
                                      center: Text(
                                        '0',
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
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      '0% more than last month'.tr,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 24),
                              decoration: ShapeDecoration(
                                color: const Color(0x0C18C4B8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      'Bold Miles'.tr,
                                      maxLines: 1,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: CircularPercentIndicator(
                                      reverse: true,
                                      radius: 25,
                                      lineWidth: 5,
                                      percent: 0.0,
                                      progressColor: Colorx.primary,
                                      backgroundColor:
                                          Color.fromRGBO(218, 218, 218, 1),
                                      center: Text(
                                        '0h',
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
                                  ),
                                  Gap(8),
                                  SizedBox(
                                    width: 93,
                                    child: AutoSizeText(
                                      '0h more than last week'.tr,
                                      maxLines: 2,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 10,
                                        fontFamily: 'Open',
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
                        Gap(32),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Preferred Language '.tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 500.0),
                                ],
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                editController.languageSelectForList.value =
                                    editController.languageSelect.value;
                                Get.to(() => EditLanguageSelect());
                              },
                              child: Text(
                                'Change'.tr,
                                style: TextStyle(
                                  color: const Color(0xFF18C4B8),
                                  fontSize: 16,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 500.0),
                                  ],
                                  decoration: TextDecoration.underline,
                                  decorationColor: const Color(0xFF18C4B8),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Gap(16),
                        Obx(
                          () => Row(
                            children: [
                              CountryFlag.fromCountryCode(
                                editController
                                    .languageSelect.value.countryCode!,
                                height: 16,
                                width: 16,
                                shape: Rectangle(),
                              ),
                              Gap(6),
                              Text(
                                editController.getSelectedLanguageName(
                                    editController.languageSelect.value),
                                style: TextStyle(
                                  color: Colors.black,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (editController.isDeleteButton.value ||
                  editController.isDeletingAccount.value) {
                return;
              }
              editController.selectedDeleteAccount.value = '';
              editController.deleteToken.value = '';
              editController.deletePhone.value = '';
              deleteAccount(editController);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 42, vertical: 8),
              decoration: ShapeDecoration(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                shadows: [
                  BoxShadow(
                    color: Colors.white,
                    blurRadius: 4,
                    offset: Offset(0, 3),
                    spreadRadius: -2,
                  )
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    deleteIcon,
                    color: Color.fromRGBO(221, 32, 37, 1),
                  ),
                  Gap(8),
                  Text(
                    'Delete account'.tr,
                    style: TextStyle(
                      color: Color.fromRGBO(221, 32, 37, 1),
                      fontSize: 16,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 600.0),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: false,
            child: Column(
              children: [
                Obx(
                  () => FilledButton(
                    onPressed: () {
                      final languageDb = editController.box.read('lang');
                      Locale languageStored;

                      if (languageDb != null && languageDb is Map) {
                        languageStored = Locale(
                          languageDb['languageCode'] ?? 'en',
                          languageDb['countryCode'] ?? 'US',
                        );
                      } else {
                        languageStored = const Locale('en', 'US');
                      }
                      if (editController.isEditProfileButton.value) {
                      } else if (editController.authenticationController
                                  .newDriverModel.value.fullName ==
                              editController.nameController.text &&
                          editController.profilePhoto.value ==
                              editController.authenticationController
                                  .newDriverModel.value.profilePic &&
                          editController.languageSelect.value ==
                              languageStored) {
                        showSnackBar(
                            Get.context!, 'Atleast make any change to update');
                      } else {
                        editController.updateProfile(data: {
                          'full_name': editController.nameController.text,
                        }).then(
                          (value) {
                            if (value) {
                              editController.fullNameShow.value = editController
                                      .authenticationController
                                      .newDriverModel
                                      .value
                                      .fullName ??
                                  '';
                              editController.fullNameShow.refresh();
                              showSnackBar(Get.context!, 'Profile Updated');
                            }
                          },
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.size.width, 56),
                    ),
                    child: editController.isEditProfileButton.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text('Save'.tr),
                  ),
                ),
              ],
            ),
          ),
          Gap(30),
        ],
      ),
    );
  }

  void deleteAccount(EditprofileController editController) {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding:
            EdgeInsets.only(left: 24, right: 16, top: 16, bottom: 30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: Colors.white,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.close,
                    size: 20,
                  ),
                ),
              ],
            ),
            Gap(7),
            Text(
              'Close your driver account?'.tr,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Red Hat Display',
                fontVariations: [
                  FontVariation('wght', 600.0),
                ],
              ),
            ),
            Gap(3),
            Text(
              'We’re sorry to see you leave the road. Deleting your driver account will erase your trip history, performance data, and all associated information.'
                  .tr,
              style: TextStyle(
                color: const Color(0xFF777777),
                fontSize: 12,
                fontFamily: 'Red Hat Display',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            ),
            Gap(15),
            Text(
              'Select a reason for leaving:'.tr,
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontFamily: 'Red Hat Display',
                fontVariations: [
                  FontVariation('wght', 600.0),
                ],
              ),
            ),
            Gap(16),
            Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: editController.deleteAccountList.map((e) {
                return GestureDetector(
                  onTap: () {
                    editController.selectedDeleteAccount.value = e;
                  },
                  child: Obx(
                    () => Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 2,
                              color:
                                  editController.selectedDeleteAccount.value ==
                                          e
                                      ? Colorx.primary
                                      : Color.fromRGBO(119, 119, 119, 1),
                            ),
                            shape: BoxShape.circle,
                            color:
                                editController.selectedDeleteAccount.value == e
                                    ? Colorx.primary
                                    : Colors.white, // outer circle color
                          ),
                          child: Center(
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: editController
                                            .selectedDeleteAccount.value ==
                                        e
                                    ? Colors.white
                                    : Colors.transparent,
                              ),
                            ),
                          ),
                        ),
                        Gap(16),
                        Flexible(
                          child: Text(
                            e.tr,
                            style: TextStyle(
                              color: Colors.black,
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
                  ),
                );
              }).toList(),
            ),
            Gap(16),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Note: '.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.28,
                    ),
                  ),
                  TextSpan(
                    text:
                        'Your account will be deactivated first and permanently deleted after 30 days'
                            .tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontFamily: 'Red Hat Display',
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.24,
                    ),
                  ),
                ],
              ),
            ),
            Gap(30),
            FilledButton(
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.size.width, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                if (editController.selectedDeleteAccount.value.isEmpty) {
                  showSnackBar(Get.context!, 'Please select a reason'.tr);
                  return;
                }
                if (editController.isDeleteButton.value ||
                    editController.isDeletingAccount.value) {
                } else {
                  editController.sendOtpForDeleteAccount().then((value) {
                    if (value) {
                      Get.back(closeOverlays: true);
                      PinDialog.show(
                        showTimer: true,
                        resendTap: () async {
                          await editController.sendOtpForDeleteAccount().then(
                            (value) {
                              if (value) {
                                showSnackBar(Get.context!, 'Otp send');
                              }
                            },
                          );
                        },
                        isEmail: false,
                        title: editController.deletePhone.value,
                        onConfirm: (otp) async {
                          if (otp.isEmpty ||
                              !RegExp(r'^[0-9]+$').hasMatch(otp)) {
                            print("Invalid input: $otp");
                            showSnackBar(Get.context!,
                                'Please enter only numeric values.');
                            return false; // Return false if OTP is invalid
                          }

                          print("Valid input: $otp");

                          bool isVerified =
                              await editController.verifyOtpForDeleteAccount(
                            phone: editController.deletePhone.value,
                            otp: otp,
                            token: editController.deleteToken.value,
                          );

                          if (isVerified) {
                            Get.back(closeOverlays: true);
                            deleteConfirmationDialog(editController);
                            return true;
                          } else {
                            return false;
                          }
                        },
                      );
                    }
                  });
                }
              },
              child: Obx(
                () => editController.isDeletingAccount.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text('Get code'.tr),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void deleteConfirmationDialog(EditprofileController editController) {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        contentPadding:
            EdgeInsets.only(left: 24, right: 16, top: 16, bottom: 30),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        backgroundColor: Colors.white,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Icon(
                    Icons.close,
                    size: 20,
                  ),
                ),
              ],
            ),
            Gap(13),
            Text(
              'Confirm Account Deletion'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 700.0),
                ],
              ),
            ),
            Gap(8),
            Text(
              'Your account will be deactivated first and permanently deleted after 30 days.'
                  .tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF777777),
                fontSize: 14,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            ),
            Gap(24),
            GestureDetector(
              onTap: () async {
                if (editController.isDeleteButton.value ||
                    editController.isDeletingAccount.value) {
                  return;
                }
                await editController
                    .deleteUserAccount(
                        reason: editController.selectedDeleteAccount.value)
                    .then(
                  (value) {
                    if (value) {
                      showSnackBar(Get.context!, 'Account deleted');
                      editController.authenticationController
                          .logOutWithTokenExpire();
                    }
                  },
                );
              },
              child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 15.5, vertical: 9.5),
                decoration: ShapeDecoration(
                  color: const Color(0xFF18C4B8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  shadows: [
                    BoxShadow(
                      color: Color(0x59000000),
                      blurRadius: 4,
                      offset: Offset(0, 3),
                      spreadRadius: -2,
                    )
                  ],
                ),
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      editController.isDeleteButton.value
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Yes, delete account'.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
            Gap(8),
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                height: 40,
                padding:
                    const EdgeInsets.symmetric(horizontal: 61, vertical: 9.5),
                decoration: ShapeDecoration(
                  shape: RoundedRectangleBorder(
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFFDD2025),
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  shadows: [
                    BoxShadow(
                      color: Colors.white,
                      blurRadius: 4,
                      offset: Offset(0, 3),
                      spreadRadius: -2,
                    )
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Cancel'.tr,
                      style: TextStyle(
                        color: const Color(0xFFDD2025),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
