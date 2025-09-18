import 'package:bold_driver/features/authentication/view/document/documents.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';

class Name extends StatelessWidget {
  const Name({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    return Material(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            vertical: kToolbarHeight - 15, horizontal: horizontalSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton.filledTonal(
                onPressed: () => Navigator.pop(context),

                //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                icon: const Icon(Icons.arrow_back_ios_rounded)),
            const Gap(20),
            const Text("Enter your full name",
                style: TextStyle(fontSize: 20, fontVariations: <FontVariation>[
                  FontVariation('wght', 530.0)
                ])),
            const Gap(10),
            TextField(
              onChanged: (value) {
                // setState(() {
                //   userName = value;
                // });
                authController.userName.value = value;
                if (authController.isNameFilled.value &&
                    authController.userName.value.length < 2) {
                  // setState(() => isNameFilled = false);
                  authController.isNameFilled.value = false;
                }
                if (!authController.isNameFilled.value &&
                    authController.userName.value.length > 2) {
                  // setState(() => isNameFilled = true);
                  authController.isNameFilled.value = true;
                }
              },
              keyboardType: TextInputType.name,
              decoration: const InputDecoration(
                hintText: "What can we call you",
              ),
            ),
            const Gap(5),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text("Profile photo",
                  style: TextStyle(
                      fontSize: 20,
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 530.0)
                      ])),
            ),
            FilledButton(
              onPressed: () {
                authController.updateProfilePicPath();
              },
              style: FilledButton.styleFrom(
                  fixedSize: Size.fromWidth(Get.size.width),
                  overlayColor: const Color.fromRGBO(238, 238, 238, 1),
                  foregroundColor: const Color.fromRGBO(238, 238, 238, 1),
                  backgroundColor: const Color.fromRGBO(238, 238, 238, 1),
                  side: const BorderSide(
                      color: Color.fromRGBO(221, 221, 221, 1))),
              child: const Text(
                "Upload",
                style:
                    TextStyle(color: Colors.black, fontWeight: FontWeight.w400),
              ),
            ),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: CheckboxListTile(
                    side: BorderSide(
                        color: authController.isSelected.value
                            ? const Color.fromRGBO(24, 196, 184, 1)
                            : const Color(0xFFD0D5DD),
                        width: 2),
                    checkboxShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    //  fillColor: const WidgetStatePropertyAll(Colors.black45),
                    //     checkColor: const Color.fromRGBO(24, 196, 184, 1),
                    activeColor: const Color.fromRGBO(24, 196, 184, 1),
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    visualDensity: VisualDensity.comfortable,
                    value: authController.isSelected.value,
                    onChanged: (value) =>
                        authController.isSelected.value = value ?? true,
                    title: const Text("I agree to the Terms and Conditions",
                        style: TextStyle(
                            fontSize: 14,
                            fontFamily: "Open",
                            fontWeight: FontWeight.w400,
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 420.0)
                            ],
                            color: Color.fromRGBO(137, 137, 137, 1)))),
              ),
            ),
            FilledButton(
              onPressed: () {
                if (authController.isNameFilled.value &&
                    authController.isSelected.value &&
                    authController.profilePicPath!.isNotEmpty) {
                  Get.to(
                    () => const DocumentsView(),
                  );
                } else {
                  showGetxSnackBar('Error', 'Upload Pic and tick checkbox');
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.black,
                fixedSize: Size(Get.size.width, 56),
              ),
              child: const Text("Continue"),
            ),
            const Spacer(),
            const Text(
              'Lorem ipsum dolor sit amet consectetur. Eget venenatis est adipiscing senectus. Adipiscing lorem est scelerisque congue donec in. Morbi augue nisl consequat velit volutpat praesent enim nam. ',
              style: TextStyle(
                  fontFamily: 'Open',
                  fontSize: 14,
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 420.0),
                  ],
                  color: Color.fromRGBO(119, 119, 119, 1)),
            ),
          ],
        ),
      ),
    );
  }
}
