import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class PersonaController extends GetxController {
  // Start or resume inquiry
  void startOrResumeInquiry(
      {required String templateId,
      String? referenceId,
      String? inquiryId,
      String? sessionToken}) async {
    final url = Uri.parse(templateId);

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
