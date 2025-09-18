import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:bold_driver/features/authentication/controller/otp_controller.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http_parser/http_parser.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/model/new_driver_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:http/http.dart' as http;
import '../../../util/api/api_helper.dart';
import '../../../util/utils.dart';

class EditprofileController extends GetxController {
  RxString selectedPhoneCode = '351'.obs;
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  var fullNameShow = ''.obs;
  var profilePhoto = ''.obs;
  Rx<File?> profileImage = Rx<File?>(null);
  final authenticationController = Get.find<AuthenticationController>();
  RxString imageLink = ''.obs;
  RxBool isUploadingImage = false.obs;
  RxBool isEditProfileButton = false.obs;
  RxBool isDeleteButton = false.obs;
  RxBool isDeletingAccount = false.obs;

  // for report view
  TextEditingController reportEmailController = TextEditingController();
  TextEditingController reportIssueController = TextEditingController();
  TextEditingController reportDescriptionController = TextEditingController();
  Rxn<File> reportPdfFile = Rxn<File>();
  Rxn<File> reportImageFile = Rxn<File>();
  var isReporting = false.obs;

  // string list for delete account
  var deleteAccountList = [
    'I’m no longer driving with Uprides',
    'Earnings are not sufficient',
    'I want to update my phone number',
    'I’m facing technical issues',
    'Uprides is not operating in my area',
    'Other',
  ].obs;
  var selectedDeleteAccount = ''.obs;
  var deleteToken = ''.obs;
  var deletePhone = ''.obs;

  final box = GetStorage();
  var languageSelect = Locale('en', 'US').obs;
  var languageSelectForList = Locale('en', 'US').obs;
  var languageList = [
    {'languageName': 'English', 'locale': Locale('en', 'US')},
    {'languageName': 'Português', 'locale': Locale('pt', 'PT')},
    // {'languageName': 'Español', 'locale': Locale('es', 'ES')},
    // {'languageName': 'Italiano', 'locale': Locale('it', 'IT')},
    // {'languageName': 'Deutsch', 'locale': Locale('de', 'DE')},
    // {'languageName': 'Français', 'locale': Locale('fr', 'FR')},
  ];

  @override
  void onReady() async {
    super.onReady();
    if (authenticationController.newDriverModel.value.id!.isNotEmpty) {
      profilePhoto.value =
          authenticationController.newDriverModel.value.profilePic ?? '';
      fullNameShow.value =
          authenticationController.newDriverModel.value.fullName ?? '';
      nameController.text =
          authenticationController.newDriverModel.value.fullName ?? '';
      emailController.text =
          authenticationController.newDriverModel.value.email ?? '';
      phoneNumberController.text = await getPhoneNumberWithoutCountryCode(
          authenticationController.newDriverModel.value.phone!);
      selectedPhoneCode.value = await getCountryCode(
          authenticationController.newDriverModel.value.phone!);
      var langData = box.read('lang');
      if (langData != null) {
        languageSelect.value =
            Locale(langData['languageCode'], langData['countryCode']);
      }
      // for report view
      reportEmailController.text =
          authenticationController.newDriverModel.value.email ??
              'Enter your email address';
    }
  }

  void saveLanguage(Locale language) {
    box.write('lang', {
      'languageCode': language.languageCode,
      'countryCode': language.countryCode
    });
    languageSelect.value = language;
    languageSelect.refresh();
    Get.updateLocale(languageSelect.value);
    Get.back();
  }

  String getSelectedLanguageName(Locale currentLocale) {
    final match = languageList.firstWhere(
      (lang) {
        final locale = lang['locale'] as Locale;
        return locale.languageCode == currentLocale.languageCode &&
            locale.countryCode == currentLocale.countryCode;
      },
      orElse: () => {'languageName': 'Unknown', 'locale': Locale('en', 'US')},
    ) as Map<String, dynamic>;

    return match['languageName'] as String;
  }

  Future<void> updateReportImage() async {
    final imagePath = await pickImage();
    if (imagePath != null) {
      reportImageFile.value = imagePath;
    }
  }

  Future<void> updateReportFile() async {
    final pdfPath = await pickPdfFile();
    if (pdfPath != null) {
      reportPdfFile.value = pdfPath;
    }
  }

  Future<void> updateImage() async {
    final imagePath = await pickImage();
    if (imagePath != null) {
      String? uploadedImagePath = await uploadImage(imagePath.path);
      log('uploaded url is $uploadedImagePath');
    }
  }

  Future<bool> reportIssue({
    String? email,
    String? issueTye,
    String? description,
    String? document,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isReporting.value = true;
      Map<String, dynamic> bodyData = {
        "email": email ?? '',
        "issue_type": issueTye ?? '',
        "issue_field": description ?? '',
      };
      // List to hold the MultipartFile instances
      final List<http.MultipartFile> files = [];

      // Function to add file to the list if path is not null or empty
      Future<void> addFileIfNotNull(String? path, String fieldName) async {
        if (path != null && path.isNotEmpty) {
          final file = await http.MultipartFile.fromPath(fieldName, path);
          files.add(file);
        }
      }

      // Add files if they exist
      await addFileIfNotNull(document, 'document');
      print('bodyData is $bodyData');
      log('payload is $bodyData');
      log('profile is $document');
      final res = await ClientService.multipartPost(
        path: "driver/createReportIssue",
        head: {
          'Authorization': authenticationController.accessToken.value,
          'Content-Type': 'multipart/form-data',
        },
        payload: bodyData,
        files: files,
        fields: bodyData,
      );
      log('report issue body ===${res.body.toString()}');
      log('report issue code ===${res.statusCode.toString()}');
      if (res.statusCode == 201) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await reportIssue(
              email: email,
              issueTye: issueTye,
              description: description,
              document: document,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showGetxSnackBar('Error', 'Reporting issue ${res.body}');
        return false;
      }
    } catch (e) {
      log('Error reporting issue ${e.toString()}');
      return false;
    } finally {
      isReporting.value = false;
    }
  }

  Future<String> uploadImage(String image) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return 'No files to upload.';
      }
      isUploadingImage.value = true;

      // List to hold the MultipartFile instances
      final List<http.MultipartFile> files = [];

      // Function to add file to the list if path is not null or empty
      Future<void> addFileIfNotNull(String? path, String fieldName) async {
        if (path != null && path.isNotEmpty) {
          final file = await http.MultipartFile.fromPath(fieldName, path);
          files.add(file);
        }
      }

      // Add files if they exist
      await addFileIfNotNull(image, 'file');

      // Check if any files are available to upload
      if (files.isEmpty) {
        return 'No files to upload.';
      }

      log('image path is $image');

      // Perform the file upload request (no form data, only images)
      final res = await ClientService.multipartPost(
        path: "util/upload", // Change this to your correct endpoint
        head: {
          'Authorization':
              'Bearer ${authenticationController.driverModel.value.token!}',
          'Content-Type': 'multipart/form-data',
        },
        payload: {}, // No additional body data
        files: files,
        fields: {}, // No additional fields
      );

      // Log response for debugging
      log('image uploading body === ${res.body.toString()}');
      log('image uploading body === ${res.statusCode.toString()}');

      // Check for a successful response
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);

        return decodedResponse['url'] ?? 'Image uploaded successfully';
      } else {
        log('Failed to upload files');
        return 'Failed to upload files: ${res.body}';
      }
    } catch (e) {
      log('Error uploading Image: ${e.toString()}');
      return 'Error uploading Image: ${e.toString()}';
    } finally {
      isUploadingImage.value = false;
    }
  }

  Future<String> getCountryCode(String phoneNumber) async {
    try {
      // Get region info from the phone number
      PhoneNumber number =
          await PhoneNumber.getRegionInfoFromPhoneNumber(phoneNumber);

      // Return the country code without the '+'
      return number.dialCode?.replaceAll('+', '') ?? '';
    } catch (e) {
      return ''; // Return an empty string if there's an error
    }
  }

  Future<String> getPhoneNumberWithoutCountryCode(String phoneNumber) async {
    try {
      // Get region info from the phone number
      PhoneNumber number =
          await PhoneNumber.getRegionInfoFromPhoneNumber(phoneNumber);

      // Return the phone number without the country code
      return phoneNumber.replaceFirst('+${number.dialCode}', '');
    } catch (e) {
      return ''; // Return an empty string if there's an error
    }
  }

  // to edit the account details
  Future<bool> updateProfile(
      {Map<String, String>? data, File? pic, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      if (pic != null) {
        isUploadingImage.value = true;
      } else {
        isEditProfileButton.value = true;
      }

      http.MultipartFile? singleFile;

      // Only attach the file if pic is not null
      if (pic != null) {
        singleFile = http.MultipartFile(
          'profile_pic',
          pic.readAsBytes().asStream(),
          pic.lengthSync(),
          filename: pic.path.split('/').last,
          contentType:
              MediaType('image', pic.path.split('.').last.toLowerCase()),
        );
      }

      final res = await ClientService.multipartPut(
        path: "drivers/update-info",
        head: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer ${authenticationController.accessToken.value}',
        },
        singleFile: singleFile,
        payload: data,
      );

      log('update profile body ===${res.body.toString()}');
      log('update profile code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        authenticationController.newDriverModel.value =
            NewDriverModel.fromJson(decodedResponse['data']);
        authenticationController.newDriverModel.refresh();
        return true;
      } else if (res.statusCode == 440) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Session Expired.');
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await updateProfile(data: data, pic: pic, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong updating driver profile');
        return false;
      }
    } catch (e) {
      log('Error updating driver profile ${e.toString()}');
      return false;
    } finally {
      isUploadingImage.value = false;
      isEditProfileButton.value = false;
    }
  }

  // to delete the account
  Future<bool> sendOtpForDeleteAccount({bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isDeletingAccount.value = true;
      final res = await ClientService.post(
        path: "drivers/send-otp",
        head: {
          'Authorization':
              'Bearer ${authenticationController.accessToken.value}',
          'Content-Type': 'application/json',
        },
        payload: {},
      );
      log('send otp body ===${res.body.toString()}');
      log('send otp code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        deleteToken.value = decodedResponse['data']['token'];
        deletePhone.value = decodedResponse['data']['phone'];
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await sendOtpForDeleteAccount(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Something went wrong in send OTP');
        return false;
      }
    } catch (e) {
      log('Error send OTP out ${e.toString()}');
      return false;
    } finally {
      isDeletingAccount.value = false;
    }
  }

  Future<bool> verifyOtpForDeleteAccount({
    String? otp,
    String? token,
    String? phone,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isDeleteButton.value = true;
      final res = await ClientService.post(
        path: "drivers/verify-otp",
        head: {
          'Authorization':
              'Bearer ${authenticationController.accessToken.value}',
          'Content-Type': 'application/json',
        },
        payload: {
          'phone': phone,
          'token': token,
          'otp': otp,
        },
      );
      log('verify otp body ===${res.body.toString()}');
      log('verify otp code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await verifyOtpForDeleteAccount(
              otp: otp, token: token, phone: phone, isRefresh: true);
        } else {
          return false;
        }
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error verify OTP out ${e.toString()}');
      return false;
    } finally {
      isDeleteButton.value = false;
    }
  }

  // to delete the account
  Future<bool> deleteUserAccount(
      {String? reason, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isDeleteButton.value = true;
      final res = await http.delete(
        Uri.parse('${baseUrl}drivers/account'),
        headers: {
          'Authorization':
              'Bearer ${authenticationController.accessToken.value}',
          'Content-Type': 'application/json',
        },
        body: json.encode({'reason': reason}),
      );
      log('delete account url ===${res.request?.url}');
      log('delete account body ===${res.body.toString()}');
      log('delete account status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await deleteUserAccount(reason: reason, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!, 'Deleting Driver failed');
        return false;
      }
    } catch (e) {
      print('Error deleting driver ${e.toString()}');
      return false;
    } finally {
      isDeleteButton.value = false;
    }
  }
}
