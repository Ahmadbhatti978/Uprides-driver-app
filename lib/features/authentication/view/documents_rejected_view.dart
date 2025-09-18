import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DocumentsRejectedView extends StatelessWidget {
  const DocumentsRejectedView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(left: 28.0, right: 28.0, bottom: 40.0),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      rejectedImage,
                      color: Colorx.primary,
                    ),
                    Gap(24),
                    Text(
                      'We couldn’t approve your documents.'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    Text(
                      'Please re-upload them to continue.'.tr,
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
                    Gap(20),
                    Obx(() {
                      final rejectedDocuments = authController
                          .getDocuments.value.documents!
                          .where((element) =>
                              element.status!.toLowerCase() == 'rejected' ||
                              element.status!.toLowerCase() == 'expired' ||
                              element.status!.toLowerCase() == 'duplicated')
                          .toList();

                      return ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: rejectedDocuments.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 16),
                        itemBuilder: (context, index) {
                          final documentData = rejectedDocuments[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Name
                                  Expanded(
                                    child: Text(
                                      documentData.name ??
                                          'TVDE Driving License',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0)
                                        ],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Gap(12),
                                  // Status + Upload Button
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Text(
                                        documentData.status ?? 'Rejected',
                                        style: TextStyle(
                                          color: documentData.status!
                                                      .toLowerCase() ==
                                                  'duplicated'
                                              ? Color.fromRGBO(31, 21, 222, 1)
                                              : Color.fromRGBO(221, 32, 37, 1),
                                          fontSize: 12,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 400.0)
                                          ],
                                        ),
                                      ),
                                      Gap(6),
                                      GestureDetector(
                                        onTap: () async {
                                          final file =
                                              await dialogImageOption(context);
                                          if (file != null) {
                                            final docType =
                                                documentData.documentType;
                                            authController.uploadingDocuments
                                                .add(docType!); // Start loader
                                            await authController
                                                .reUploadDocuments(
                                              pic: file,
                                              apiParameter: 'document',
                                              payload: {
                                                'document_type':
                                                    documentData.documentType
                                              },
                                            ).then((value) async {
                                              authController.uploadingDocuments
                                                  .remove(docType);
                                              if (value) {
                                                await authController
                                                    .getDriverDocuments()
                                                    .then((value) {
                                                  if (value) {
                                                    authController
                                                        .startDriverInfoPolling();
                                                  }
                                                });
                                              }
                                            });
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 8),
                                          decoration: BoxDecoration(
                                            color: const Color(0xff18C4B8),
                                            borderRadius:
                                                BorderRadius.circular(5.47),
                                          ),
                                          child: Obx(() {
                                            final isUploading = authController
                                                .uploadingDocuments
                                                .contains(
                                                    documentData.documentType);
                                            return isUploading
                                                ? SizedBox(
                                                    width: 16,
                                                    height: 16,
                                                    child:
                                                        CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: Colors.white,
                                                    ),
                                                  )
                                                : Text(
                                                    'Upload'.tr,
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontFamily: 'Open',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 400.0),
                                                      ],
                                                    ),
                                                  );
                                          }),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Gap(8),
                              Text(
                                documentData.remarks ??
                                    '(Your document ABC name was rejected as it does not have proper photo quality. Please re-upload the document.)',
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 12,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0)
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                authController.stopPolling();
                authController.logOutWithTokenExpire();
              },
              child: Text(
                'Signout'.tr,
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
  }
}
