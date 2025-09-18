import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

import '../../../util/appbar/screens_appbar.dart';
import '../controller/intracity_controller.dart';

class QRScannerView extends StatelessWidget {
  const QRScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());

    return Scaffold(
      appBar: ScreensAppbar(
          title: 'Ride #${controller.specificIntercityDetail.value.ride!.id}'),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // QRView(
          //   key: controller.qrKey,
          //   onQRViewCreated: controller.onQRViewCreated,
          //   overlay: QrScannerOverlayShape(
          //     borderColor: Colors.white,
          //     borderRadius: 10,
          //     borderLength: 30,
          //     borderWidth: 10,
          //     cutOutSize: Get.size.width * 0.8,
          //   ),
          // ),
        ],
      ),
    );
  }
}
