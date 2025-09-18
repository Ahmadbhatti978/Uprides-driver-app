import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_main_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/my_ml/my_ml_kit.dart';

class PreviewImageView extends StatelessWidget {
  const PreviewImageView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        backgroundColor: Color(0xff4C4C4C),
        appBar: ScreensAppbar(
          title: '',
          isColor: true,
          color: Color(0xff4C4C4C),
          gobackLoader: authController.registerDriverLoader.value,
        ),
        body: Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 30,
            top: 20,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Gap(60),
                      Obx(
                        () => Container(
                          width: 260,
                          height: 260,
                          decoration: ShapeDecoration(
                            image: DecorationImage(
                              image: FileImage(authController.imageFile.value!),
                              fit: BoxFit.fill,
                            ),
                            shape: OvalBorder(
                              side: BorderSide(width: 2, color: Colors.white),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Obx(
                () => FilledButton(
                  onPressed: () async {
                    if (authController.registerDriverLoader.value) {
                    } else {
                      await authController
                          .uploadProfilePic(pic: authController.imageFile.value)
                          .then(
                        (value) async {
                          if (value) {



                            authController.storageBox.remove('onCameraScreen');
                            authController.storageBox
                                .write('imageUploaded', true);
                            await authController
                                .updateLicenseType(isThirdParty: false)
                                .then(
                              (value) {
                                if (value) {
                                  authController.tvdeDriverCertificate.value =
                                      null;
                                  authController.tvdeDriverCertificateUploaded
                                      .value = false;
                                  authController.tvdeDriverLicense.value = null;
                                  authController.tvdeDriverLicenseBack.value =
                                      null;
                                  authController
                                      .tvdeDriverlicenseUploaded.value = false;
                                  authController.documentValidityDate.value =
                                      '';
                                  authController.tvdeProofOfIdentity.value =
                                      null;
                                  authController.tvdeProofOfIdentityBack.value =
                                      null;
                                  authController.tvdeProofOfIdentityUploaded
                                      .value = false;
                                  authController.tvdeCriminalRecord.value =
                                      null;
                                  authController
                                      .tvdeCriminalRecordUploaded.value = false;
                                  authController.isCheckBoxChecked.value =
                                      false;
                                  Get.to(() => const TvdeMainView());
                                }
                              },
                            );
                          }
                        },
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: authController.registerDriverLoader.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text('Confirm & continue'.tr),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
