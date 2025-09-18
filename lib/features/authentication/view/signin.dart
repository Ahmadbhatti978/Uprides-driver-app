import 'dart:developer';
import 'package:bold_driver/features/authentication/view/otp.dart';
import 'package:bold_driver/features/authentication/view/signin_email.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class Signin extends StatelessWidget {
  const Signin({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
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
            const Text("What's your phone number?",
                style: TextStyle(fontSize: 20, fontVariations: <FontVariation>[
                  FontVariation('wght', 520.0)
                ])),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: InternationalPhoneNumberInput(
                // maxLength: 12,
                onInputChanged: (PhoneNumber number) {
                  if (number.isoCode != null && number.isoCode!.isNotEmpty) {
                    authController.isoCode.value = number.isoCode!;
                  }

                  authController.pnumber = number;

                  authController.phoneNumber!.value = number.phoneNumber!
                      .replaceRange(0, number.dialCode!.length, "");
                },

                spaceBetweenSelectorAndTextField: 2,
                selectorConfig: const SelectorConfig(
                  leadingPadding: 0,
                  trailingSpace: false,
                  //      setSelectorButtonAsPrefixIcon: true,
                  selectorType: PhoneInputSelectorType.DROPDOWN,
                ),
                ignoreBlank: false,
                autoValidateMode: AutovalidateMode.disabled,
                selectorTextStyle: const TextStyle(color: Colors.black),
                initialValue:
                    PhoneNumber(isoCode: authController.isoCode.value),
                // textFieldController: controller,
                formatInput: true,
                keyboardType: TextInputType.phone,
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 420.0),
                  ],
                ),
                // keyboardType: const TextInputType.numberWithOptions(signed: true, decimal: true),
                inputDecoration: const InputDecoration(
                  hintText: 'Enter your phone no.',
                  hintStyle: TextStyle(
                      fontSize: 16,
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 520.0),
                      ],
                      color: Color.fromRGBO(170, 170, 170, 1)),
                  enabledBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Color.fromRGBO(170, 170, 170, 1)),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  border: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Color.fromRGBO(170, 170, 170, 1)),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  focusColor: Colors.amber,
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: Color.fromRGBO(170, 170, 170, 1)),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                ),
                inputBorder: const OutlineInputBorder(
                  borderSide:
                      BorderSide(color: Color.fromRGBO(170, 170, 170, 0.1)),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                onInputValidated: (value) {
                  if (value) {
                    authController.isCorrect.value = true;
                  } else {
                    authController.isCorrect.value = false;
                  }
                },
                //   onSaved: (PhoneNumber number) {
                //  //   print('On Saved: $number');
                //   },
              ),
            ),
            Obx(
              () => authController.isCorrect.value
                  ? const Text(
                      "You’ll receive OTP to the phone number",
                      style: TextStyle(
                          fontSize: 14,
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 460.0),
                          ],
                          color: Color.fromRGBO(119, 119, 119, 1)),
                    )
                  : const Text(
                      "Invalid phone number please enter a valid phone number.",
                      style: TextStyle(
                          fontSize: 14,
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 460.0),
                          ],
                          color: Color(0xffff5449)),
                    ),
            ),
            const Gap(20),
            Obx(
              () => FilledButton(
                onPressed: authController.phoneNumber!.value.isEmpty ||
                        authController.isCorrect.value == false
                    ? () {
                        log('pressed');
                        showGetxSnackBar('Error', 'Enter Valid Number');
                      }
                    : () async {
                        await authController
                            .updatePhoneNumber(
                                authController.pnumber.phoneNumber!)
                            .then((v) {
                          if (v == true) {
                            Get.to(() => const OTP());
                          } else {
                            showGetxSnackBar('Error', 'Something went wrong');
                          }
                        });
                      },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black,
                  fixedSize: Size(Get.size.width, 56),
                ),
                child: authController.isContinue.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text("Continue"),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                      child: Divider(
                    endIndent: 4,
                  )),
                  Text("or",
                      style: TextStyle(
                          fontSize: 18,
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 400.0)
                          ])),
                  Expanded(
                      child: Divider(
                    indent: 4,
                  )),
                ],
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {
                Get.to(() => const SigninEmail());
              },
              style: OutlinedButton.styleFrom(
                fixedSize: Size(Get.size.width - 15, 50),
              ),
              label: const Text("Continue with Email"),
              icon: const Icon(Icons.mail),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: OutlinedButton.icon(
                onPressed: () {
                  log('fcm token is ${authController.driverFcmToken}');
                  // Navigator.push(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (context) => const HomeBottomNavigationView(),
                  //     ));
                },
                style: OutlinedButton.styleFrom(
                  fixedSize: Size(Get.size.width - 15, 50),
                ),
                label: const Text("Continue with Google"),
                icon: SvgPicture.asset(google),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                fixedSize: Size(Get.size.width - 15, 50),
              ),
              label: const Text("Continue with Apple"),
              icon: const Icon(Icons.apple_rounded),
            ),
            const Spacer(),
            // const Text(
            //   'Lorem ipsum dolor sit amet consectetur. Eget venenatis est adipiscing senectus. Adipiscing lorem est scelerisque congue donec in. Morbi augue nisl consequat velit volutpat praesent enim nam. ',
            //   style: TextStyle(
            //       fontFamily: 'Open',
            //       fontSize: 14,
            //       fontVariations: <FontVariation>[
            //         FontVariation('wght', 420.0),
            //       ],
            //       color: Color.fromRGBO(119, 119, 119, 1)),
            // ),
          ],
        ),
      ),
    );
  }
}
