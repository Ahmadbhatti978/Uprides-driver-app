
import 'package:bold_driver/features/authentication/view/email_otp.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';


class AfterSignUpEmailView extends StatelessWidget {
  const AfterSignUpEmailView({super.key});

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
                onPressed: () => Get.back(),

                //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                icon: const Icon(Icons.arrow_back_ios_rounded)),
            const Gap(20),
            const Text("Enter your email address",
                style: TextStyle(fontSize: 20, fontVariations: <FontVariation>[
                  FontVariation('wght', 520.0)
                ])),
            const Gap(12),
            TextField(
                controller: authController.emailTextController,
                // onChanged: (value) {
                //   authController.isValidEmail.value =
                //       authController.isValid(value);
                //   log('valid email ${authController.isValidEmail.value}');
                //   log('valid email ${authController.emailTextController.text}');
                // },
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: "Enter the email",
                )),
            const Gap(10),
            const Text(
              "It is to add your email as aid recovery",
              style: TextStyle(
                  fontSize: 14,
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 460.0),
                  ],
                  color: Color.fromRGBO(137, 137, 137, 1)),
            ),
            const Gap(20),
            Obx(
              () => FilledButton(
                onPressed: () {
                  if (authController.emailTextController.text.isEmpty) {
                    showGetxSnackBar('Error', 'Enter Valid Email');
                  } else if (!RegExp(
                    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                  ).hasMatch(authController.emailTextController.text)) {
                    showGetxSnackBar('Error', 'Please Enter Valid Email');
                  } else if (authController.isEmailButtonClickable.value) {
                  } else {
                    authController
                        .updateEmail(authController.emailTextController.text)
                        .then(
                      (value) {
                        if (value) {
                          Get.to(() => const EmailOtp());
                        } else {
                          showGetxSnackBar('Error', 'Something went wrong');
                        }
                      },
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black,
                  fixedSize: Size(Get.size.width, 56),
                ),
                child: authController.isEmailButtonClickable.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text("Confirm your Email"),
              ),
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
