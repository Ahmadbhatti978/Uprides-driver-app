import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/features/Intracity/view/createdtripdetail_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class IntercityChargesView extends StatelessWidget {
  const IntercityChargesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 20.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enter your charges',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(2),
                    const Text(
                      'Please enter the intercity charges you want to take',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    const Gap(40),
                    Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          side: const BorderSide(
                              width: 1, color: Color(0xFFEEEEEE)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 12.0,
                            ),
                            width: Get.width * 0.18,
                            decoration: const ShapeDecoration(
                              color: Color.fromRGBO(238, 238, 238, 1),
                              shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    width: 1, color: Color(0xFFEEEEEE)),
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(8),
                                  topLeft: Radius.circular(8),
                                ),
                              ),
                            ),
                            child: const Icon(
                              Icons.euro,
                              size: 32,
                            ),
                          ),
                          Expanded(
                            child: TextField(
                              controller: controller.amountController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                contentPadding: EdgeInsets.only(
                                  left: 16.0,
                                ),
                                focusedErrorBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                border: InputBorder.none,
                                hintText: 'Enter amount',
                                hintStyle: TextStyle(
                                  color: Color(0xFF777777),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(20),
                    Row(
                      children: [
                        Obx(
                          () => Checkbox(
                            visualDensity: const VisualDensity(
                              horizontal: -4.0,
                              vertical: -4.0,
                            ),
                            value: controller.isAgreeConditions.value,
                            onChanged: (bool? newValue) {
                              // Handle the value change
                              controller.isAgreeConditions.value = newValue!;
                            },
                            activeColor: const Color.fromRGBO(
                                24, 196, 184, 1), // Green box when checked
                            checkColor: Colors.white, // White tick when checked
                            side: const BorderSide(
                              // White border when unchecked
                              color: Colors.grey,
                              width: 2.0,
                            ),
                          ),
                        ),
                        const Text(
                          'By clicking this your agree the terms and conditions',
                          style: TextStyle(
                            color: Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Gap(40),
                    const Text(
                      'Description?',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(16),
                    Container(
                      padding: EdgeInsets.zero,
                      clipBehavior: Clip.antiAlias,
                      decoration: ShapeDecoration(
                        color: const Color(0xFFF3F3F3),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: TextField(
                        controller: controller.descriptionController,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          contentPadding: EdgeInsets.only(
                            left: 8.0,
                          ),
                          focusedErrorBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          border: InputBorder.none,
                          hintText: 'Type your query here ....',
                          hintStyle: TextStyle(
                            color: Color(0xFF777777),
                            fontSize: 11,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () async {
                if (controller.amountController.text.isEmpty) {
                  showGetxSnackBar('Error', 'Enter amount');
                } else if (double.parse(controller.amountController.text) < 1) {
                  showGetxSnackBar('Error', 'Amount must be greater than 0');
                } else if (controller.isAgreeConditions.value == false) {
                  showGetxSnackBar(
                      'Error', 'kindly agree to terms and conditions');
                } else if (controller.descriptionController.text.isEmpty) {
                  showGetxSnackBar('Error', 'Enter description');
                } else {
                  await controller.mapWithPolyline();
                  Get.to(() => const CreatedTripDetailView());
                }
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 50),
              ),
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}
