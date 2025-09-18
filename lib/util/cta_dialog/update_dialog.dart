import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../features/authentication/view/new_getstarted.dart';

class UpdateDialog extends StatelessWidget {
  final VoidCallback onUpdate;
  final VoidCallback onLater;
  final String title;
  final String description;
  final bool isForceUpdate;

  static bool _isDialogOpen = false;

  const UpdateDialog({
    super.key,
    required this.onUpdate,
    required this.onLater,
    required this.title,
    required this.description,
    required this.isForceUpdate,
  });

  static void show({
    required VoidCallback onUpdate,
    required VoidCallback onLater,
    required String title,
    required String description,
    required bool isForceUpdate,
  }) {
    if (_isDialogOpen) return;
    _isDialogOpen = true;
    Get.dialog(
      PopScope(
        canPop: !isForceUpdate, // false means back button disabled
        onPopInvokedWithResult: (v, d) {
          if (!isForceUpdate) {
            print("onLater");
            onLater();
          }
        },
        child: UpdateDialog(
          onUpdate: onUpdate,
          onLater: onLater,
          title: title,
          description: description,
          isForceUpdate: isForceUpdate,
        ),
      ),
      barrierDismissible:false, // false means can't tap outside to close
    ).then((_) {
      _isDialogOpen = false; // Reset when closed
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 80),
                padding: const EdgeInsets.only(
                    top: 60, bottom: 17, left: 16, right: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Align(
                    //   alignment: Alignment.topRight,
                    //   child: GestureDetector(
                    //     onTap: () => Get.back(),
                    //     child:
                    //         const Icon(Icons.close, size: 20, color: Colors.black),
                    //   ),
                    // ),
                    const Gap(8),
                    Text(
                      title.tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                        color: Colors.black,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      description.tr,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                        color: Colors.black,
                      ),
                    ),
                    const Gap(24),
                    GestureDetector(
                      onTap: onUpdate,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 42),
                        decoration: BoxDecoration(
                          color: const Color(0xFF18C4B8),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x59000000),
                              blurRadius: 4,
                              offset: Offset(0, 3),
                              spreadRadius: -2,
                            ),
                          ],
                        ),
                        child: Text(
                          'Update now'.tr,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                    isForceUpdate
                        ? SizedBox()
                        : GestureDetector(
                            onTap: onLater,
                            child: Text(
                              'Later'.tr,
                              style: const TextStyle(
                                color: Color(0xFF18C4B8),
                                fontSize: 16,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ),
                  ],
                ),
              ),
              // 🖼️ Add your image asset here
              Positioned(
                top: -10,
                child: Image.asset(updateImage),
              ),
            ],
          ),
          Positioned(
            top: 90,
            right: 8,
            child: isForceUpdate
                ? SizedBox()
                : GestureDetector(
                    onTap: () {
                      onLater();
                    },
                    child: Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
