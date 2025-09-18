import 'package:bold_driver/features/authentication/model/driver_documents_model.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/consts.dart';
import '../../../home/controller/home_controller.dart';

class DocumentsView extends StatelessWidget {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    final documents =
        controller.authenticationController.getDocuments.value.documents;
    debugPrint(':whitecheck length of documents is ${documents?.length ?? 0}');

    final displayDocuments = (documents == null || documents.isEmpty)
        ? [
            Document(name: 'TVDE Driver Certificate', status: 'APPROVED'),
            Document(name: 'Driving Licence', status: 'APPROVED'),
            Document(name: 'Proof of Identity', status: 'APPROVED'),
            Document(name: 'Criminal Record', status: 'APPROVED'),
          ]
        : documents;
    return Scaffold(
      appBar: ScreensAppbar(title: 'Documents'.tr),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              vertical: kToolbarHeight - 35, horizontal: horizontalSpacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(21),
              Text(
                'Driver requirements'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Open',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              Gap(12),
              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: displayDocuments.length,
                itemBuilder: (context, index) {
                  final document = displayDocuments[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: ShapeDecoration(
                          color: document.status?.toLowerCase() == 'approved'
                              ? const Color(0x1418C4B8)
                              : const Color(0x14DD2025),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  document.status?.toLowerCase() == 'approved'
                                      ? Text(
                                          'Approved'.tr,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16,
                                            fontFamily: 'Open',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        )
                                      : Text(
                                          '❗ Action Required – ${document.name} expired',
                                          style: TextStyle(
                                            color: const Color(0xFFDD2025),
                                            fontSize: 16,
                                            fontFamily: 'Open',
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 400.0),
                                            ],
                                          ),
                                        ),
                                  Gap(12),
                                  Text(
                                    document.name ?? '',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontFamily: 'Open',
                                      fontVariations: <FontVariation>[
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                document.status?.toLowerCase() == 'approved'
                                    ? Image.asset(verifiedIcon)
                                    : Icon(
                                        Icons.warning_rounded,
                                        color: Colors.red,
                                      )
                              ],
                            ),
                          ],
                        ),
                      ),
                      Gap(16),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
