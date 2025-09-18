import 'dart:async';
import 'dart:developer';

import 'package:get/get.dart';

class OtpController extends GetxController {
  var timeLeft = 60.obs; // Observable for countdown
  RxBool isOtpWrong = false.obs;
  RxString errorMessage = ''.obs;
  Timer? _timer;

  void startTimer() {
    timeLeft.value = 60; // Reset timer
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft.value > 0) {
        timeLeft.value--; // Decrease time
      } else {
        timer.cancel(); // Stop timer when it reaches 0
      }
    });
  }

  @override
  void onClose() {
    log('===== closed dialog');
    _timer?.cancel();
    errorMessage.value = '';
    super.onClose();
  }
}
