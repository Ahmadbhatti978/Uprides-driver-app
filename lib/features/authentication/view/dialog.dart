import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../controller/otp_controller.dart';

class PinDialog extends StatelessWidget {
  final String title;
  final Future<bool> Function(String)? onConfirm;
  final void Function()? resendTap;
  final bool isEmail;
  final bool showTimer;

  const PinDialog({
    super.key,
    required this.title,
    required this.onConfirm,
    required this.isEmail,
    required this.resendTap,
    required this.showTimer,
  });

  @override
  Widget build(BuildContext context) {
    OtpController otpController = Get.isRegistered<OtpController>()
        ? Get.find<OtpController>()
        : Get.put(OtpController());
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: TextStyle(
        fontSize: 20,
        color: Colors.black,
        fontFamily: 'Open',
        fontVariations: [
          FontVariation('wght', 700.0),
        ],
      ),
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(8),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: Color(0xFFF2F2F2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.red), // Red border for incorrect OTP
      ),
    );

    String maskTitle(String title) {
      if (title.contains('@')) {
        // Handle email
        final parts = title.split('@');
        final name = parts[0];
        final domain = parts.length > 1 ? '@${parts[1]}' : '';
        if (name.length > 4) {
          return '${name.substring(0, 4)}***${name.substring(name.length - 2)}$domain';
        }
        return title;
      } else {
        // Handle phone number
        if (title.length > 6) {
          return '${title.substring(0, 7)}***${title.substring(title.length - 3)}';
        }
        return title;
      }
    }

    return AlertDialog(
      contentPadding: const EdgeInsets.all(24.0),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      content: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Code Verification'.tr,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.back();
                  Get.delete<OtpController>();
                },
                child: Icon(
                  Icons.close,
                  size: 24,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              Flexible(
                child: Text(
                  isEmail
                      ? 'Code has been sent to the email address'.tr
                      : 'Code has been sent to the phone number'.tr,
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
          const Gap(16),
          Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Text(
                    maskTitle(title),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 600.0),
                      ],
                    ),
                  ),
                ),
                const Gap(16),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Text(
                    'Change'.tr,
                    style: TextStyle(
                      color: Color(0xFF18C4B8),
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF18C4B8),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(32),
          Obx(
            () => Pinput(
              length: 4,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              keyboardType: TextInputType.number,
              defaultPinTheme: defaultPinTheme,
              errorPinTheme: errorPinTheme,
              forceErrorState: otpController.isOtpWrong.value,
              errorText: otpController.isOtpWrong.value
                  ? (otpController.errorMessage.value.isNotEmpty
                      ? otpController.errorMessage.value
                      : 'Incorrect OTP'.tr)
                  : '',
              showCursor: true,
              onChanged: (value) {
                otpController.isOtpWrong.value = false;
                otpController.errorMessage.value = '';
              },
              onCompleted: (pin) async {
                if (onConfirm != null) {
                  bool result = await onConfirm!(pin);
                  if (!result) {
                    otpController.isOtpWrong.value = true;
                    HapticFeedback.vibrate();
                  } else {
                    otpController.isOtpWrong.value = false;
                  }
                }
              },
            ),
          ),
          Gap(16),
          showTimer
              ? Obx(
                  () => otpController.timeLeft.value == 0
                      ? GestureDetector(
                          onTap: () {
                            otpController.startTimer();
                            resendTap!();
                          },
                          child: Row(
                            children: [
                              Text(
                                'RESEND OTP'.tr,
                                style: TextStyle(
                                  color: Color(0xFF18C4B8),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              Gap(8),
                              Icon(
                                Icons.arrow_right_outlined,
                                color: Color(0xFF18C4B8),
                              ),
                            ],
                          ),
                        )
                      : Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Resending OTP in : '.tr,
                                style: TextStyle(
                                  color: Color(0xFF777777),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: '${otpController.timeLeft.value}',
                                style: TextStyle(
                                  color: Color(0xFF18C4B8),
                                  fontSize: 14,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xFF18C4B8),
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: ' seconds'.tr,
                                style: TextStyle(
                                  color: Color(0xFF777777),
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
                )
              : SizedBox.shrink(),
        ],
      ),
    );
  }

  // Static method to show the dialog
  static void show({
    required String title,
    required Future<bool> Function(String)? onConfirm,
    required void Function()? resendTap,
    required bool isEmail,
    required bool showTimer,
  }) {
    if (Get.isRegistered<OtpController>()) {
      Get.delete<OtpController>();
    }
    final otpController = Get.put(OtpController());

    if (showTimer) {
      otpController.startTimer(); // <-- Only called once here
    }

    showDialog(
      barrierDismissible: false,
      context: Get.context!,
      builder: (context) => PinDialog(
        title: title,
        onConfirm: onConfirm,
        isEmail: isEmail,
        resendTap: resendTap,
        showTimer: showTimer,
      ),
    );
  }
}
