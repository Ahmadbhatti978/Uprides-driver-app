import 'package:bold_driver/features/profile/controller/editprofile_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ReportIssueView extends StatelessWidget {
  const ReportIssueView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditprofileController());
    return Scaffold(
      appBar: ScreensAppbar(title: 'Report issue'.tr),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Gap(18),
                    Container(
                      decoration: const ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(width: 1, color: Color(0xFFEEEEEE)),
                        ),
                      ),
                      child: Column(
                        children: [
                          TextField(
                            readOnly: true,
                            controller: controller.reportEmailController,
                            style: const TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                            decoration: const InputDecoration(
                              filled: true,
                              fillColor: Color.fromRGBO(243, 243, 243, 1),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 17,
                                horizontal: 16,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                            ),
                          ),
                          const Gap(2),
                          TextField(
                            controller: controller.reportIssueController,
                            style: const TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                            decoration: const InputDecoration(
                              hintText: 'What is your issue related to?',
                              hintStyle: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 16,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                              filled: true,
                              fillColor: Color.fromRGBO(243, 243, 243, 1),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 17,
                                horizontal: 16,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                            ),
                          ),
                          const Gap(2),
                          TextField(
                            maxLines: 10,
                            controller: controller.reportDescriptionController,
                            style: const TextStyle(
                              color: Color(0xFF777777),
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 400.0),
                              ],
                            ),
                            decoration: InputDecoration(
                              hintText: 'Type here...'.tr,
                              hintStyle: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 16,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                vertical: 17,
                                horizontal: 16,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                            ),
                          ),
                          const Divider(
                            color: Color.fromRGBO(238, 238, 238, 1),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.updateReportImage();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  SvgPicture.asset(gallerySvg),
                                  const Gap(16),
                                  Obx(
                                    () {
                                      final image =
                                          controller.reportImageFile.value;
                                      if (image != null) {
                                        return Flexible(
                                          child: Text(
                                            'Image Path: ${image.path}',
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontFamily: 'Open',
                                              fontVariations: [
                                                FontVariation('wght', 400.0),
                                              ],
                                            ),
                                          ),
                                        );
                                      } else {
                                        return Text(
                                          'Select from gallery'.tr,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                  )
                                ],
                              ),
                            ),
                          ),
                          const Divider(
                            color: Color.fromRGBO(238, 238, 238, 1),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.updateReportFile();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  SvgPicture.asset(attachSvg),
                                  const Gap(16),
                                  Obx(
                                    () {
                                      final file =
                                          controller.reportPdfFile.value;
                                      if (file != null) {
                                        return Flexible(
                                          child: Text(
                                            'File Path: ${file.path}',
                                            style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                              fontFamily: 'Open',
                                              fontVariations: [
                                                FontVariation('wght', 400.0),
                                              ],
                                            ),
                                          ),
                                        );
                                      } else {
                                        return Text(
                                          'Attach File'.tr,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Open',
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        );
                                      }
                                    },
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Obx(
                () => Opacity(
                  opacity: 0.5,
                  // opacity: controller.reportPdfFile.value != null ||
                  //         controller.reportImageFile.value != null
                  //     ? 1.0
                  //     : 0.5,
                  child: FilledButton(
                    onPressed: () {
                      // if (controller.reportIssueController.text.isEmpty) {
                      //   showSnackBar(Get.context!, 'Enter issue'.tr);
                      // } else if (controller
                      //     .reportDescriptionController.text.isEmpty) {
                      //   showSnackBar(Get.context!, 'Enter description'.tr);
                      // } else if (controller.reportImageFile.value == null &&
                      //     controller.reportPdfFile.value == null) {
                      //   showSnackBar(Get.context!, 'Select Image or File'.tr);
                      // } else {
                      //   await controller
                      //       .reportIssue(
                      //     email: controller.reportEmailController.text,
                      //     issueTye: controller.reportIssueController.text,
                      //     description:
                      //         controller.reportDescriptionController.text,
                      //     document: controller.reportImageFile.value == null
                      //         ? controller.reportPdfFile.value!.path
                      //         : controller.reportImageFile.value!.path,
                      //   )
                      //       .then(
                      //     (value) {
                      //       if (value) {
                      //         FocusScope.of(Get.context!).unfocus();
                      //         controller.reportIssueController.clear();
                      //         controller.reportDescriptionController.clear();
                      //         controller.reportImageFile.value = null;
                      //         controller.reportPdfFile.value = null;
                      //       }
                      //     },
                      //   );
                      // }
                    },
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.size.width, 56),
                    ),
                    child: controller.isReporting.value
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text('Submit'.tr),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
