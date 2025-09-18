import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math' as math;
import 'package:bold_driver/features/authentication/controller/otp_controller.dart';
import 'package:bold_driver/features/authentication/controller/persona_controller.dart';
import 'package:bold_driver/features/authentication/model/driver_documents_model.dart';
import 'package:bold_driver/features/authentication/view/documents_rejected_view.dart';
import 'package:bold_driver/features/authentication/view/documents_verification_inprogress_view.dart';
import 'package:bold_driver/features/authentication/view/no_organization_view.dart';
import 'package:bold_driver/features/authentication/view/persona_failure_view.dart';
import 'package:bold_driver/features/authentication/view/persona_success_view.dart';
import 'package:bold_driver/features/authentication/view/profile_blocked_view.dart';
import 'package:bold_driver/features/authentication/view/profile_rejected_view.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_certificate.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_license.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_main_view.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_proof_of_identity.dart';
import 'package:bold_driver/features/authentication/view/upload_profile_pic.dart';
import 'package:bold_driver/features/splash/model/splash_settings_model.dart';
import 'package:crypto/crypto.dart';
import 'package:bold_driver/features/authentication/model/driver_model.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/authentication/view/new_getstarted.dart';
import 'package:bold_driver/features/authentication/view/new_googlelogin_view.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:libphonenumber_plugin/libphonenumber_plugin.dart';
import 'package:http_parser/http_parser.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:intercom_flutter/intercom_flutter.dart';
import '../../../notification_service/notificationservice.dart';
import '../../../util/my_ml/my_ml_kit.dart';
import '../../../util/utils.dart';
import '../model/new_driver_model.dart';
import '../model/persona_verification_model.dart';
import '../view/signin.dart';
import 'package:firebase_auth/firebase_auth.dart' as fauth;

class AuthenticationController extends GetxController {
  RxString? phoneNumber = ''.obs;
  RxBool? isPhoneVerified = false.obs;
  RxBool? isNew = false.obs;
  RxString? email = ''.obs;
  RxString? phoneToken = ''.obs;
  RxString? emailToken = ''.obs;
  RxBool? emailVerified = false.obs;
  RxString? name = ''.obs;
  RxString? profilePicPath = ''.obs;
  RxString? tvdeDriverPic = ''.obs;
  RxBool? isTvdeDriverPicVerified = false.obs;
  RxString? driversLicense = ''.obs;
  RxBool? isDriversLicenseVerified = false.obs;
  RxString? proofOfIdentity = ''.obs;
  RxBool? isProofOfIdentityVerified = false.obs;
  RxString? criminalRecord = ''.obs;
  RxBool? isCriminalRecordVerified = false.obs;
  RxString? licenseNumber = ''.obs;
  RxString? licenseExpiryDate = ''.obs;
  RxString? proofOfIdentityDocType = ''.obs;
  RxString? criminalRecordExpiryDate = ''.obs;
  RxString? driverFcmToken = ''.obs;
  RxBool isContinue = false.obs;
  RxBool isSubmitOtp = false.obs;
  PhoneNumber pnumber = PhoneNumber();
  RxString inputPhoneNumber = ''.obs;
  RxBool isCorrect = true.obs;
  RxString isoCode = 'FI'.obs;
  Timer? _timer;
  RxBool isClickable = false.obs;
  RxInt remainingSeconds = 30.obs;
  RxString pin = ''.obs;
  RxBool resend = false.obs;
  RxBool validator = true.obs;
  RxBool isNewUser = false.obs;
  Timer? _timerEmail;
  RxBool isEmailButtonClickable = false.obs;
  RxInt remainingEmailSeconds = 30.obs;
  RxString emailPin = ''.obs;
  RxBool resendEmail = false.obs;
  RxBool validatorEmail = true.obs;
  RxBool isNewUserEmail = false.obs;
  TextEditingController emailTextController = TextEditingController();
  TextEditingController countrySearchController = TextEditingController();
  RxBool isValidEmail = false.obs;
  RxBool isEmailConfirmButton = false.obs;
  RxBool isEmailPinButton = false.obs;
  RxBool isSelected = false.obs;
  RxString userName = ''.obs;
  RxBool isNameFilled = false.obs;
  RxBool isDriverRegisterButton = false.obs;
  Rx<DriverModel> driverModel = DriverModel().obs;

  // variables for email sign in or signup flow
  TextEditingController emailSigninController = TextEditingController();
  RxBool isValidEmailSignin = false.obs;
  final storageBox = GetStorage();
  NotificationService notificationServices = NotificationService();

  // new UI variables for new flow
  // login variables
  RxString selectedLoginPhoneCode = '351'.obs;
  RxString selectedLoginCountryCode = 'PT'.obs;
  TextEditingController loginPhoneNumberController = TextEditingController();
  TextEditingController loginPhonePasswordController = TextEditingController();
  var loginPhoneToken = ''.obs;
  var loginPhonePassword = true.obs;
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginEmailPasswordController = TextEditingController();
  var loginEmailToken = ''.obs;
  var loginEmailPassword = true.obs;
  var loginLoader = false.obs;

  // firebase auth variable
  final fauth.FirebaseAuth auth = fauth.FirebaseAuth.instance;

  // new google and apple signin variables
  var googleLoader = false.obs;
  var appleLoader = false.obs;
  var isGoogleProvider = false.obs;
  TextEditingController googleEmailController = TextEditingController();
  TextEditingController googleNameController = TextEditingController();
  var googlePhotoUrl = ''.obs;
  RxString selectedGooglePhoneCode = '351'.obs;
  RxString selectedGoogleCountryCode = 'PT'.obs;
  TextEditingController googlePhoneController = TextEditingController();
  var isGooglePhoneVerified = false.obs;
  var phoneLoader = false.obs;

  // sign up page variables
  RxString selectedPhoneCode = '351'.obs;
  RxString selectedCountryCode = 'PT'.obs;
  var showPassword = true.obs;
  var showConfirmPassword = true.obs;
  TextEditingController newSignupEmailController = TextEditingController();
  TextEditingController newSignupPhoneController = TextEditingController();
  TextEditingController newSignupNameController = TextEditingController();
  TextEditingController newSignupCreatePasswordController =
      TextEditingController();
  TextEditingController newSignupConfirmPasswordController =
      TextEditingController();
  var emailAuthToken = ''.obs;
  var isSignupEmailVerified = false.obs;
  var phoneAuthToken = ''.obs;
  var isSignupPhoneVerified = false.obs;
  var registerDriverLoader = false.obs;
  var phoneVerifyLoader = false.obs;
  var emailVerifyLoader = false.obs;
  var imagePath = ''.obs;
  Rx<File?> imageFile = Rx<File?>(null);

  // forgot password variables
  TextEditingController forgotPasswordController = TextEditingController();
  RxString selectedforgotPhoneCode = '351'.obs;
  RxString selectedforgotCountryCode = 'PT'.obs;
  var forgotEmailToken = ''.obs;
  var forgotLoader = false.obs;
  var fromPhoneLoginPage = false.obs;

  // reset password variables
  TextEditingController newResetCreatePasswordController =
      TextEditingController();
  TextEditingController newResetConfirmPasswordController =
      TextEditingController();
  var newResetPassword = true.obs;
  var newResetConfirmPassword = true.obs;
  var resetPasswordLoader = false.obs;

  // upload license type and driver type
  var driverType = 'TVDE Driver'.obs;
  var vehicleType = ''.obs;
  var uploadLicenseType = false.obs;

  // complete registration loader
  var completeRegistrationLoader = false.obs;
  final registrationStep = ''.obs; // values: '', 'submitting', 'polling'
  // upload documents type
  var uploadDocuments = false.obs;

  // loader only for that specific document loader
  RxSet<String> uploadingDocuments = <String>{}.obs;

  // tvde driver variables section
  RxBool isCheckBoxChecked = false.obs;
  Rx<File?> tvdeDriverCertificate = Rx<File?>(null);
  var tvdeDriverCertificateUploaded = false.obs;
  Rx<File?> tvdeDriverLicense = Rx<File?>(null);
  Rx<File?> tvdeDriverLicenseBack = Rx<File?>(null);
  var documentValidityDate = ''.obs;
  var tvdeDriverlicenseUploaded = false.obs;
  Rx<File?> tvdeProofOfIdentity = Rx<File?>(null);
  Rx<File?> tvdeProofOfIdentityBack = Rx<File?>(null);
  var tvdeProofOfIdentityUploaded = false.obs;
  Rx<File?> tvdeCriminalRecord = Rx<File?>(null);
  var tvdeCriminalRecordUploaded = false.obs;
  var tvdeCertificateAlternative = [
    'TVDE IMT Licence',
    'Replacement of Guide',
  ].obs;
  var selectedCertificate = 'TVDE IMT Licence'.obs;
  var tvdeProofCertificateAlternative = [
    'Citizen Card',
    'Identity Card',
    'Certificate of Registration (Citizen of the European Union)',
    'Residence Permit',
    'Appointment for renewal of the Residence Permit',
    'Proof of renewal of the residence permit/residence title',
  ].obs;
  var selectedTvdeProofCertificate = 'Citizen Card'.obs;

  // 3rd party vehicle variables section
  var bicycleScootorProofOfIdentityAlternative = [
    'Citizen Card',
    'Renewal of the Citizen Card',
    'Identity card/Residence Permit',
    'Passport [Expression of Interest]',
  ].obs;
  var selectedbicycleScootorProofOfIdentityAlternative = 'Citizen Card'.obs;
  var bicycleScootorProofOfAddressyAlternative = [
    'Water, electricity or gas bill',
    'Address declaration issued by the local parish council',
    'Bank statement with the address',
    'Statement from social security or the Tax authority',
    'Lease/Rental Contract',
  ].obs;
  var selectedbicycleScootorProofOfAddressyAlternative =
      'Bank statement with the address'.obs;
  Rx<File?> bicycleScootorProofOfIdentity = Rx<File?>(null);
  var bicycleScootorProofOfIdentityUploaded = false.obs;
  Rx<File?> bicycleScootorProofOfAddress = Rx<File?>(null);
  var bicycleScootorProofOfAddressUploaded = false.obs;
  Rx<File?> bicycleScootorProofOfActivity = Rx<File?>(null);
  var bicycleScootorProofOfActivityUploaded = false.obs;
  Rx<File?> bicycleScootorAccountDetails = Rx<File?>(null);
  TextEditingController bicycleScootorTaxNumber = TextEditingController();
  TextEditingController bicycleScootorIbanNumber = TextEditingController();
  var bicycleScootorCheckbox = false.obs;
  var bicycleScootorAccountDetailsUploaded = false.obs;
  var bikeCarProofOfAddressyAlternative = [
    'Water, electricity or gas bill',
    'Address declaration issued by the local parish council',
    'Bank statement with the address',
    'Statement from social security or the Tax authority',
    'Lease/Rental Contract',
  ].obs;
  var selectedbikeCarProofOfAddressyAlternative =
      'Bank statement with the address'.obs;
  var bikeCarProofOfIdentityAlternative = [
    'Citizen Card',
    'Renewal of the Citizen Card',
    'Identity card/Residence Permit',
    'Passport [Expression of Interest]',
  ].obs;
  var selectedbikeCarProofOfIdentityAlternative = 'Citizen Card'.obs;
  Rx<File?> bikeCarDriversLicense = Rx<File?>(null);
  var bikeCarDriversLicenseUploaded = false.obs;
  Rx<File?> bikeCarVehicleInsurance = Rx<File?>(null);
  var bikeCarVehicleInsuranceUploaded = false.obs;
  Rx<File?> bikeCarMOTCertificate = Rx<File?>(null);
  var bikeCarMOTCertificateUploaded = false.obs;
  Rx<File?> bikeCarProofOfActivity = Rx<File?>(null);
  var bikeCarProofOfActivityUploaded = false.obs;
  Rx<File?> bikeCarVehicleRegistration = Rx<File?>(null);
  var bikeCarVehicleRegistrationUploaded = false.obs;
  Rx<File?> bikeCarProofOfAddress = Rx<File?>(null);
  var bikeCarProofOfAddressUploaded = false.obs;
  Rx<File?> bikeCarProofOfIdentity = Rx<File?>(null);
  var bikeCarProofOfIdentityUploaded = false.obs;
  Rx<File?> bikeCarCriminalRecord = Rx<File?>(null);
  var bikeCarCriminalRecordUploaded = false.obs;
  Rx<File?> bikeCarAccountDetails = Rx<File?>(null);
  TextEditingController bikeCarTaxNumber = TextEditingController();
  TextEditingController bikeCarIbanNumber = TextEditingController();
  var bikeCarCheckbox = false.obs;
  var bikeCarAccountDetailsUploaded = false.obs;

  // bold miles variable section
  var boldMilesProofOfIdentityAlternative = [
    'Citizen Card',
    'Renewal of the Citizen Card',
    'Identity card/Residence Permit',
    'Passport [Expression of Interest]',
  ].obs;
  var selectedboldMilesProofOfIdentityAlternative = 'Citizen Card'.obs;
  var boldMileskeCarProofOfAddressyAlternative = [
    'Water, electricity or gas bill',
    'Address declaration issued by the local parish council',
    'Bank statement with the address',
    'Statement from social security or the Tax authority',
    'Lease/Rental Contract',
  ].obs;
  var selectedboldMilesProofOfAddressyAlternative =
      'Bank statement with the address'.obs;
  Rx<File?> boldMilesDriversLicense = Rx<File?>(null);
  var boldMilesDriversLicenseUploaded = false.obs;
  Rx<File?> boldMilesVehicleInsurance = Rx<File?>(null);
  var boldMilesVehicleInsuranceUploaded = false.obs;
  Rx<File?> boldMilesMOTCertificate = Rx<File?>(null);
  var boldMilesMOTCertificateUploaded = false.obs;
  Rx<File?> boldMilesVehicleRegistration = Rx<File?>(null);
  var boldMilesVehicleRegistrationUploaded = false.obs;
  Rx<File?> boldMilesProofOfActivity = Rx<File?>(null);
  var boldMilesProofOfActivityUploaded = false.obs;
  Rx<File?> boldMilesProofOfAddress = Rx<File?>(null);
  var boldMilesProofOfAddressUploaded = false.obs;
  Rx<File?> boldMilesProofOfIdentity = Rx<File?>(null);
  var boldMilesProofOfIdentityUploaded = false.obs;
  Rx<File?> boldMilesCriminalRecord = Rx<File?>(null);
  var boldMilesCriminalRecordUploaded = false.obs;
  Rx<File?> boldMilesAccountDetails = Rx<File?>(null);
  TextEditingController boldMilesTaxNumber = TextEditingController();
  TextEditingController boldMilesIbanNumber = TextEditingController();
  var boldMilesCheckbox = false.obs;
  var boldMilesAccountDetailsUploaded = false.obs;

  // new driver model and tokens
  Rx<NewDriverModel> newDriverModel = NewDriverModel().obs;
  Rx<DriverDocuments> getDocuments = DriverDocuments().obs;
  final box = GetStorage();
  var accessToken = ''.obs;
  var refreshToken = ''.obs;
  var verificationLinkForRetry = ''.obs;

  // variable for driver get settings
  Rx<SplashSettingsModel> getDriverSettings = SplashSettingsModel().obs;

  // variable for privacy policy and terms and conditions page
  RxBool isPrivacyPolicy = false.obs;

  //timer for checking the documents
  var checkDriverStatus = false.obs;
  Timer? driverStatusTimer;
  var lastStatusNavigated = ''.obs;

  // position of user for signup and login
  Rx<Position?> currentPosition = Rx<Position?>(null);

  @override
  void onInit() async {
    super.onInit();
    notificationServices.requestNotificationPermission();
    notificationServices.forgroundMessage();
    // checkLocalData();
    startTimer();
    startEmailTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timerEmail?.cancel();
    countrySearchController.dispose();
    super.dispose();
  }

  void startEmailTimer() {
    if (resendEmail.value) {
      resendEmail.value = false;
    }

    _timerEmail = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingEmailSeconds.value > 0) {
        remainingEmailSeconds.value--;
      } else {
        resendEmail.value = true;
        remainingEmailSeconds.value = 30;
        _timerEmail?.cancel();
      }
    });
  }

  void startTimer() {
    if (resend.value) {
      resend.value = false;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        resend.value = true;
        remainingSeconds.value = 30;
        _timer?.cancel();
      }
    });
  }

  void checkLocalData() {
    final String? jsonString = storageBox.read('driverData');
    log(jsonString ?? 'No more using');
    if (jsonString != null) {
      var decodedResponse = jsonDecode(jsonString);
      DriverModel driver = DriverModel.fromJson(decodedResponse);
      driverModel.value = driver;
      driverModel.refresh();
      log('value of driver is ${driverModel.value.id}');
    }
  }

  void updateProofOfIdentity() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      proofOfIdentity!.value = res.path;
      isProofOfIdentityVerified!.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateProofOfIdentityDocType(String proofOfIdentityDoc) {
    proofOfIdentityDocType!.value = proofOfIdentityDoc;
  }

  void updateDriversLicense() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      driversLicense!.value = res.path;
      isDriversLicenseVerified!.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateLicenseExpiry() async {
    String? date = await pickDateString(Get.context!);
    if (date != null) {
      licenseExpiryDate!.value = date;
    }
  }

  void updateTvdeDriverPic() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      tvdeDriverPic!.value = res.path;
      isTvdeDriverPicVerified!.value = true;

      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateCriminalRecord() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      criminalRecord!.value = res.path;
      isCriminalRecordVerified!.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateCriminalRecordExpiryData() async {
    String? date = await pickDateString(Get.context!);
    if (date != null) {
      criminalRecordExpiryDate!.value = date;
    }
  }

  void updateProfilePicPath() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      // state = state.copyWith(profilePicPath: res.path);
      profilePicPath!.value = res.path;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  Future<String?> getToken() async {
    try {
      bool hasPermission = await hasNotificationPermission();
      if (Platform.isIOS && !hasPermission) {
        await FirebaseMessaging.instance.requestPermission();
      }

      print('token in get token');
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      // You can now send this token to your backend to subscribe the user to notifications
      String? token = await messaging.getToken();
      log('token is $token');
      if (token != null) {
        return token;
      }
      return null;
    } catch (e, stack) {
      log('Error in getToken: $e\n$stack');
      return null;
    }
  }

  Future<bool> updatePhoneNumber(String? phone) async {
    try {
      print('phone send ${phone!.replaceAll(' ', '')}');
      isContinue.value = true;
      final res =
          await ClientService.post(path: "auth/sendMobileOtp", payload: {
        'mobile_number': phone.replaceAll(' ', ''),
        'entity': 'driver',
      });
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        phoneNumber!.value = phone.replaceAll(' ', '');
        phoneToken!.value = jsonDecode(res.body)["token"];
        isContinue.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error sendingOtp ${e.toString()}');
      return false;
    } finally {
      isContinue.value = false;
    }
  }

  Future<bool> updatePhoneOtp(String otp) async {
    log('phone number ${phoneNumber!.value}');
    try {
      isSubmitOtp.value = true;
      final res = await ClientService.post(
        path: "auth/verifyAuthOtp",
        payload: {
          'otp': otp,
          'token': phoneToken!.value,
        },
        head: {
          'Content-Type': 'application/json',
        },
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        isNew!.value = jsonDecode(res.body)["isNew"];
        phoneToken!.value = jsonDecode(res.body)['token'];
        isPhoneVerified!.value = true;
        isSubmitOtp.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error submitting Otp ${e.toString()}');
      return false;
    } finally {
      isSubmitOtp.value = false;
    }
  }

  Future<bool> loginWithOTP() async {
    try {
      isEmailPinButton.value = true;
      driverFcmToken!.value = (await getToken())!;
      final res = await ClientService.post(
        path: "driver/loginWithPhone",
        payload: {
          'fcm_token': driverFcmToken!.value,
        },
        head: {
          'auth_otp_token': phoneToken!.value,
          'Content-Type': 'application/json',
        },
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        var encodedDriver = jsonEncode(decodedResponse['user']);
        storageBox.write('driverData', encodedDriver);
        DriverModel driver = DriverModel.fromJson(decodedResponse['user']);
        driverModel.value = driver;
        driverModel.refresh();
        clearFields();
        isEmailPinButton.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error submitting Otp ${e.toString()}');
      return false;
    } finally {
      isEmailPinButton.value = false;
    }
  }

  Future<bool> updateEmail(String emailInput) async {
    try {
      isEmailConfirmButton.value = true;
      final res = await ClientService.post(
        path: "auth/sendEmailOTP",
        payload: {
          'email': emailInput,
          'entity': 'driver',
        },
      );
      log('error sending email ${res.body}');
      if (res.statusCode == 200) {
        email!.value = emailInput;
        emailToken!.value = jsonDecode(res.body)["token"];
        isEmailConfirmButton.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error submitting Otp ${e.toString()}');
      return false;
    } finally {
      isEmailConfirmButton.value = false;
    }
  }

  Future<bool> updateEmailOtp(String otp) async {
    try {
      isEmailPinButton.value = true;
      final res = await ClientService.post(
        path: "auth/verifyAuthOtp",
        payload: {
          'otp': otp,
          'token': emailToken!.value,
        },
        head: {
          'Content-Type': 'application/json',
        },
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        emailToken!.value = decodedResponse['token'];
        isNew!.value = decodedResponse['isNew'];
        isEmailPinButton.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error submitting Otp ${e.toString()}');
      return false;
    } finally {
      isEmailPinButton.value = false;
    }
  }

  Future<bool> loginWithEmail() async {
    try {
      isEmailPinButton.value = true;
      driverFcmToken!.value = (await getToken())!;
      final res = await ClientService.post(
        path: "driver/loginWithEmail",
        payload: {
          'fcm_token': driverFcmToken!.value,
        },
        head: {
          'auth_otp_token': emailToken!.value,
          'Content-Type': 'application/json',
        },
      );
      print('body ===${res.body.toString()}');
      print('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        var encodedDriver = jsonEncode(decodedResponse['user']);
        storageBox.write('driverData', encodedDriver);
        DriverModel driver = DriverModel.fromJson(decodedResponse['user']);
        driverModel.value = driver;
        driverModel.refresh();
        clearFields();
        isEmailPinButton.value = false;
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error submitting Otp ${e.toString()}');
      return false;
    } finally {
      isEmailPinButton.value = false;
    }
  }

  Future<bool> registerDriver() async {
    try {
      isDriverRegisterButton.value = true;
      driverFcmToken!.value = (await getToken())!;
      Map<String, dynamic> bodyData = {
        "full_name": userName.value,
        "phone_number": phoneNumber!.value,
        "email": email!.value,
        "phone_verified": isPhoneVerified!.value,
        "license_number": licenseNumber!.value,
        "license_expiry": licenseExpiryDate!.value,
        "proof_of_identity_doc_type": proofOfIdentityDocType!.value,
        "criminal_record_doc_expiry": criminalRecordExpiryDate!.value,
        "fcm_token": driverFcmToken!.value,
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
      await addFileIfNotNull(profilePicPath!.value, 'profile_photo');
      await addFileIfNotNull(tvdeDriverPic!.value, 'tevd_certificate');
      await addFileIfNotNull(driversLicense!.value, 'license');
      await addFileIfNotNull(proofOfIdentity!.value, 'proof_of_identity');
      await addFileIfNotNull(criminalRecord!.value, 'criminal_records');
      print('bodyData is $bodyData');
      log('payload is $bodyData');
      log('profile is ${profilePicPath!.value}');
      log('tevd is ${tvdeDriverPic!.value}');
      log('license is ${driversLicense!.value}');
      log('proof is ${proofOfIdentity!.value}');
      log('criminal is ${criminalRecord!.value}');
      final res = await ClientService.multipartPost(
        path: "driver/register",
        head: {
          'auth_otp_token': phoneToken!.value,
          'Content-Type': 'multipart/form-data',
        },
        payload: bodyData,
        files: files,
        fields: bodyData,
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 201) {
        var driverData = jsonDecode(res.body);
        if (driverData != null) {
          var encodedDriver = jsonEncode(driverData['user']);
          storageBox.write('driverData', encodedDriver);
          DriverModel driver = DriverModel.fromJson(driverData['user']);
          driverModel.value = driver;
          driverModel.refresh();
          clearFields();
          return true;
        } else {
          return false;
        }
      } else {
        showGetxSnackBar('Error', res.body);
        log('driver failed register');
        return false;
      }
    } catch (e) {
      log('Error register driver ${e.toString()}');
      return false;
    } finally {
      isDriverRegisterButton.value = false;
    }
  }

  void clearFields() {
    isNew!.value = false;
    userName.value = '';
    phoneNumber!.value = '';
    email!.value = '';
    emailToken!.value = '';
    phoneToken!.value = '';
    isPhoneVerified!.value = false;
    licenseNumber!.value = '';
    licenseExpiryDate!.value = '';
    proofOfIdentityDocType!.value = '';
    criminalRecordExpiryDate!.value = '';
    emailSigninController.clear();
    emailTextController.clear();
    profilePicPath!.value = '';
    tvdeDriverPic!.value = '';
    isTvdeDriverPicVerified!.value = false;
    driversLicense!.value = '';
    isDriversLicenseVerified!.value = false;
    proofOfIdentity!.value = '';
    isProofOfIdentityVerified!.value = false;
    criminalRecord!.value = '';
    isCriminalRecordVerified!.value = false;
    isValidEmail.value = false;
    isEmailConfirmButton.value = false;
    isEmailPinButton.value = false;
    isSelected.value = false;
    isNameFilled.value = false;
    isDriverRegisterButton.value = false;
    resendEmail.value = false;
    validatorEmail.value = true;
    isNewUserEmail.value = false;
    isContinue.value = false;
    isSubmitOtp.value = false;
    isCorrect.value = true;
    isClickable.value = false;
    isValidEmailSignin.value = false;
    isEmailButtonClickable.value = false;
  }

  void logOut() async {
    var result = await logoutUser();
    if (result) {
      // Logout from Intercom
      try {
        await Intercom.instance.logout();
        log('Intercom: User logged out');
      } catch (e) {
        log('Error logging out from Intercom: $e');
      }

      storageBox.remove('accessToken');
      Get.deleteAll();
      Get.offAll(() => const Signin());
    } else {
      showGetxSnackBar('Error', 'Failed to log out');
    }
  }

  // new functions for new signup flow

  // routing function for TVDE Driver Documents
  void tvdeDriverNavigation(List<MapEntry<bool, Function()>> navigation) {
    final List<MapEntry<bool, Function()>> navigationSteps = navigation;

    for (var entry in navigationSteps) {
      if (entry.key == false) {
        print('Navigating to: ${entry.value}');
        entry.value();
        return;
      }
    }
    bool found = false;
    Get.until((route) {
      if (route.settings.name == '/TvdeMainView') {
        found = true;
      }
      return true;
    });

    if (found) {
      Get.until((route) => route.settings.name == '/TvdeMainView');
    } else {
      Get.to(() => TvdeMainView());
    }
  }

  // routing function for 3rd party bicycle scootor
  void bicycleScootorNavigation(List<MapEntry<bool, Function()>> navigation) {
    final List<MapEntry<bool, Function()>> navigationSteps = navigation;

    for (var entry in navigationSteps) {
      if (entry.key == false) {
        print('Navigating to: ${entry.value}');
        entry.value();
        return;
      }
    }
    Get.until((route) => Get.currentRoute == '/BicycleScooterDocuments');
  }

  // routing function for 3rd party bike car
  void bikeCarNavigation(List<MapEntry<bool, Function()>> navigation) {
    final List<MapEntry<bool, Function()>> navigationSteps = navigation;

    for (var entry in navigationSteps) {
      if (entry.key == false) {
        print('Navigating to: ${entry.value}');
        entry.value();
        return;
      }
    }
    Get.until((route) => Get.currentRoute == '/BikeCarDocuments');
  }

  // routing function for bold miles
  void boldMilesNavigation(List<MapEntry<bool, Function()>> navigation) {
    final List<MapEntry<bool, Function()>> navigationSteps = navigation;

    for (var entry in navigationSteps) {
      if (entry.key == false) {
        print('Navigating to: ${entry.value}');
        entry.value();
        return;
      }
    }
    Get.until((route) => Get.currentRoute == '/BoldMilesMainView');
  }

  Future<String?> getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }
    return null;
  }

  // Function to generate a cryptographically secure nonce
  String generateNonce([int length = 32]) {
    final charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = math.Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  Future<bool> loginWithApple() async {
    try {
      appleLoader.value = true;
      isGoogleProvider.value = false;
      // Generate nonce for security
      final rawNonce = generateNonce();
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

      // Request Apple Sign-In credentials
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );

      // Create OAuth credential for Firebase
      final fauth.OAuthCredential credential =
          fauth.OAuthProvider("apple.com").credential(
        accessToken: appleCredential.authorizationCode,
        idToken: appleCredential.identityToken,
        rawNonce: rawNonce,
      );

      // Sign in to Firebase
      final user = await auth.signInWithCredential(credential);

      print('USER DATA IS ===== ${user.user?.displayName}');
      print('USER DATA IS ===== ${user.user?.photoURL}');
      final idToken = await auth.currentUser?.getIdToken();
      print('===== idToken is $idToken');

      await validateIdToken(
        token: idToken,
        name: user.user?.displayName ?? '',
        email: user.user?.email ?? '',
        photoUrl: user.user?.photoURL ?? '',
      );

      return true; // Login successful
    } catch (e) {
      log("Apple Sign-In Error: $e");
      return false; // Login failed
    } finally {
      appleLoader.value = false;
    }
  }

  Future<bool> loginWithGoogle() async {
    try {
      googleLoader.value = true;
      isGoogleProvider.value = true;
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      if (googleUser == null) {
        return false; // User canceled sign-in
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final fauth.OAuthCredential credential =
          fauth.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final user = await auth.signInWithCredential(credential);
      log('USER DATA IS ===== ${user.user!.photoURL}');
      final idToken = await auth.currentUser?.getIdToken();
      print('===== idToken is $idToken');
      await validateIdToken(
          token: idToken,
          name: user.user!.displayName,
          email: user.user!.email,
          photoUrl: user.user!.photoURL);
      return true; // Login successful
    } catch (e) {
      log("Google Sign-In Error: $e");
      return false; // Login failed
    } finally {
      googleLoader.value = false;
    }
  }

  Future<bool> validateIdToken(
      {String? token, String? name, String? email, String? photoUrl}) async {
    try {
      String? deviceId = await getDeviceId();
      final res = await ClientService.post(
        path: "drivers/verify-id-token",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "id_token": token,
          "device_id": deviceId,
        },
      );
      log('new validate id body ===$photoUrl');
      log('new validate id body ===${res.body.toString()}');
      log('new validate id code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['token'] == null &&
            decodedResponse['phone'] == null) {
          googleEmailController.text = email ?? '';
          googleNameController.text = name ?? '';
          googlePhotoUrl.value = photoUrl ?? '';
          Get.to(() => const NewGoogleloginView());
        } else {
          phoneAuthToken.value = decodedResponse['token'];
          googlePhoneController.text = decodedResponse['phone'];
          PinDialog.show(
            showTimer: false,
            resendTap: () {},
            isEmail: false,
            title: googlePhoneController.text,
            onConfirm: (otp) async {
              if (otp.isEmpty || !RegExp(r'^[0-9]+$').hasMatch(otp)) {
                showSnackBar(Get.context!, 'Please enter only numeric values.');
                return false;
              }

              print("Valid OTP input: $otp");

              bool isVerified = await loginVerifyPhone(
                isPhoneChange: false,
                otp: otp,
                phone: googlePhoneController.text,
                token: phoneAuthToken.value,
              );

              if (isVerified) {
                if (usePersona) {
                  Get.back();
                } else {
                  Get.back();
                  startDriverInfoPolling();
                }
                return true;
              } else {
                GoogleSignIn().signOut();
                auth.signOut();
                return false;
              }
            },
          );
        }
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in verifying id token');
        return false;
      }
    } catch (e) {
      log('Error verifying id token ${e.toString()}');
      return false;
    }
  }

  Future<bool> socialRegister(
      {String? name, String? email, String? photoUrl, String? provider}) async {
    try {
      googleLoader.value = true;
      final res = await ClientService.post(
        path: "drivers/social-auth",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        payload: photoUrl!.isNotEmpty
            ? {
                "full_name": name,
                "email": email,
                "profile_pic": photoUrl,
                "provider": provider,
              }
            : {
                "full_name": name,
                "email": email,
                "provider": provider,
              },
      );
      log('new social register body ===${res.body.toString()}');
      log('new validate id code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (usePersona) {
          final driverJson = decodedResponse['driver'];

          if ((driverJson['verification'] != null &&
                  driverJson['verification']['link'] != null) ||
              driverJson['status'] == 'NEW-REQUEST') {
            verificationLinkForRetry.value = driverJson['verification']['link'];
            verificationLinkForRetry.refresh();
            final personaController = Get.put(PersonaController());
            personaController.startOrResumeInquiry(
                templateId: verificationLinkForRetry.value);
          }
        }
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in social registeration');
        return false;
      }
    } catch (e) {
      log('Error social registration ${e.toString()}');
      return false;
    } finally {
      googleLoader.value = false;
    }
  }

  bool validateEmail(String email) {
    // Regular expression for validating email
    final emailRegex =
        RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
    return emailRegex.hasMatch(email);
  }

  Future<bool> validatePhone(String phoneNumber, String countryCode) async {
    try {
      final isValid = await PhoneNumberUtil.isValidPhoneNumber(
        phoneNumber,
        countryCode,
      );
      return isValid ?? false; // Ensure the return type is non-nullable.
    } catch (e) {
      return false; // Return false if there's an exception.
    }
  }

  Future<bool> signupSendEmail() async {
    try {
      emailVerifyLoader.value = true;

      String email = newSignupEmailController.text.toLowerCase().trim();

      final res = await ClientService.post(
        path: "drivers/send-email-otp",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        payload: isSignupPhoneVerified.value
            ? {
                "phone":
                    '+${selectedPhoneCode.value}${newSignupPhoneController.text}',
                "email": email,
              }
            : {
                "email": email,
              },
      );
      log('new signup email body ===${res.body.toString()}');
      log('new signup email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 202) {
        emailAuthToken.value = decodedResponse['activationToken'];
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in send Email OTP');
        return false;
      }
    } catch (e) {
      log('Error send EMAIL OTP out ${e.toString()}');
      return false;
    } finally {
      emailVerifyLoader.value = false;
    }
  }

  Future<bool> signupVerifyEmail({
    String? otp,
    String? token,
    bool? isLogin,
  }) async {
    try {
      final res = await ClientService.post(
        path: "drivers/verify-email",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "activation_token": token,
          "activation_code": otp,
        },
      );
      log('new signup email body ===${res.body.toString()}');
      log('new signup email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['authToken'] != null) {
          phoneAuthToken.value = decodedResponse['authToken'];
        }
        isSignupEmailVerified.value = true;
        return true;
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error verifying EMAIL OTP out ${e.toString()}');
      return false;
    }
  }

  Future<bool> signupGooglePhone() async {
    try {
      phoneLoader.value = true;
      final res = await ClientService.post(
        path: "drivers/sent-phone-otp",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "phone":
              '+${selectedGooglePhoneCode.value}${googlePhoneController.text}',
          "email": googleEmailController.text,
        },
      );
      log('new google phone body ===${res.body.toString()}');
      log('new google phone code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        phoneAuthToken.value = decodedResponse['token'];
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in send Phone OTP');
        return false;
      }
    } catch (e) {
      log('Error send PHONE OTP out ${e.toString()}');
      return false;
    } finally {
      phoneLoader.value = false;
    }
  }

  Future<bool> signupGoogleVerifyPhone(
      {String? phone,
      String? otp,
      String? token,
      bool? isLogin,
      bool? isSocial,
      String? email,
      bool? isPhoneChange}) async {
    try {
      final res = await ClientService.post(
        path: "drivers/verify-phone",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "phone": phone,
          "otp": otp,
          "token": token,
          "email": email,
          "is_login": isLogin,
          "is_social": isSocial,
          "is_phone_change": isPhoneChange,
        },
      );
      log('new signup phone body ===${res.body.toString()}');
      log('new signup phone code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['authToken'] != null) {
          isGooglePhoneVerified.value = true;
          phoneAuthToken.value = decodedResponse['authToken'];
          return true;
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
      log('Error verifying PHONE OTP out ${e.toString()}');
      return false;
    }
  }

  Future<bool> signupSendPhone() async {
    try {
      phoneVerifyLoader.value = true;
      String email = newSignupEmailController.text.toLowerCase().trim();
      final res = await ClientService.post(
        path: "drivers/sent-phone-otp",
        head: {
          'Content-Type': 'application/json',
        },
        payload: isSignupEmailVerified.value
            ? {
                "phone":
                    '+${selectedPhoneCode.value}${newSignupPhoneController.text}',
                'email': email,
              }
            : {
                "phone":
                    '+${selectedPhoneCode.value}${newSignupPhoneController.text}',
              },
      );
      log('new signup phone body ===${res.body.toString()}');
      log('new signup phone code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        phoneAuthToken.value = decodedResponse['token'];
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in send Phone OTP');
        return false;
      }
    } catch (e) {
      log('Error send PHONE OTP out ${e.toString()}');
      return false;
    } finally {
      phoneVerifyLoader.value = false;
    }
  }

  Future<bool> signupVerifyPhone(
      {String? phone,
      String? otp,
      String? token,
      bool? isPhoneChange,
      bool? isSocial}) async {
    try {
      String email = newSignupEmailController.text.toLowerCase().trim();
      final res = await ClientService.post(
        path: "drivers/verify-phone",
        head: {
          'Content-Type': 'application/json',
        },
        payload: isSignupEmailVerified.value
            ? {
                "phone": phone,
                "otp": otp,
                "token": token,
                "is_phone_change": isPhoneChange,
                "email": email,
                "is_social": isSocial,
              }
            : {
                "phone": phone,
                "otp": otp,
                "token": token,
                "is_phone_change": isPhoneChange,
                "is_social": isSocial,
              },
      );
      log('new signup phone body ===${res.body.toString()}');
      log('new signup phone code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['authToken'] != null) {
          phoneAuthToken.value = decodedResponse['authToken'];
        }
        isSignupPhoneVerified.value = true;
        return true;
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error verifying PHONE OTP out ${e.toString()}');
      return false;
    }
  }

  Future<bool> newRegisterDriver({
    String? password,
    String? fullName,
    String? languageCode,
  }) async {
    try {
      registerDriverLoader.value = true;
      String? deviceId = await getDeviceId();
      final res = await ClientService.post(
        path: "drivers/register-driver",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        payload: {
          "password": password,
          "full_name": fullName,
          "language": languageCode,
          "device_id": deviceId,
        },
      );
      log('new register driver body ===${res.body.toString()}');
      log('new register driver code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (usePersona) {
          storageBox.write('retryToken', phoneAuthToken.value);
          final driverJson = decodedResponse['driver'];
          final verificationJson = driverJson['verification'];
          verificationLinkForRetry.value = verificationJson['link'];
          verificationLinkForRetry.refresh();
          final personaController = Get.put(PersonaController());
          personaController.startOrResumeInquiry(
              templateId: verificationJson['link']);
          // final verificationModel = PersonaVerificationModel.fromJson(
          //   verificationJson,
          //   driverJson['_id'],
          // );

          // if (verificationModel.templateId.isNotEmpty &&
          //     verificationModel.driverId.isNotEmpty) {
          //   final personaController = Get.put(PersonaController());
          //   personaController.startInquiry(
          //       templateId: verificationModel.templateId,
          //       referenceId: verificationModel.driverId);
          // }
        } else {
          storageBox.write('authToken', phoneAuthToken.value);
        }
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in register driver');
        return false;
      }
    } catch (e) {
      log('Error registering driver ${e.toString()}');
      return false;
    } finally {
      registerDriverLoader.value = false;
    }
  }

  void checkAuthTokenAndRedirect(String authToken) {
    if (authToken.trim().isEmpty) {
      Get.offAll(() => const NewGetstarted());
    } else {
      phoneAuthToken.value = authToken;
      phoneAuthToken.refresh();
      if (storageBox.read('onCameraScreen') != null &&
          storageBox.read('onCameraScreen') == true) {
        Get.offAll(() => UploadProfilePic());
      } else if (storageBox.read('imageUploaded') != null &&
          storageBox.read('imageUploaded') == true) {
        Get.offAll(() => TvdeMainView());
      } else {
        final documentList = [
          'TVDE_DRIVER_CERTIFICATE',
          'DRIVING_LICENSE_FRONT',
          'DRIVING_LICENSE_BACK',
          'PROOF_OF_IDENTITY_FRONT',
          'PROOF_OF_IDENTITY_BACK',
          'CRIMINAL_RECORD',
        ];

        for (var doc in documentList) {
          log('doc type is $doc');
          log('doc type exist is ${storageBox.read(doc)}');
          final documentUploaded = storageBox.read(doc) ?? false;

          if (doc == 'TVDE_DRIVER_CERTIFICATE' && documentUploaded == true) {
            tvdeDriverCertificateUploaded.value = true;
          }

          // Driving License (front or back → consider uploaded)
          if ((doc == 'DRIVING_LICENSE_FRONT' ||
                  doc == 'DRIVING_LICENSE_BACK') &&
              documentUploaded == true) {
            tvdeDriverlicenseUploaded.value = true;
          }

          // Proof of Identity (front or back → consider uploaded)
          if ((doc == 'PROOF_OF_IDENTITY_FRONT' ||
                  doc == 'PROOF_OF_IDENTITY_BACK') &&
              documentUploaded == true) {
            tvdeProofOfIdentityUploaded.value = true;
          }

          if (doc == 'CRIMINAL_RECORD' && documentUploaded == true) {
            tvdeCriminalRecordUploaded.value = true;
          }
        }

        if (!tvdeDriverCertificateUploaded.value) {
          Get.offAll(() => const TvdeDriverCertificate());
        } else if (!tvdeDriverlicenseUploaded.value) {
          Get.offAll(() => const TvdeDriverLicense());
        } else if (!tvdeProofOfIdentityUploaded.value) {
          Get.offAll(() => const TvdeProofOfIdentity());
        } else if (!tvdeCriminalRecordUploaded.value) {
          Get.offAll(() => const TvdeCriminalRecord());
        } else {
          Get.offAll(() => TvdeMainView());
        }
      }
    }
  }

  Future<bool> checkImagePath() async {
    try {
      var file = await openCameraCompress();

      if (file == null || file.path.isEmpty) {
        print('Image path is empty');
        return false;
      } else {
        bool haseFace = await MyMLKit.containsValidFace(file);
        if (haseFace) {
          imagePath.value = file.path;
          imageFile.value = file;
          return true;
        } else {
          return false;
        }
      }
    } on Exception catch (e) {
      return false;
    }
  }

  Future<bool> uploadProfilePic({File? pic}) async {
    try {
      log('path======= $pic');
      registerDriverLoader.value = true;
      final singleFile = http.MultipartFile(
        'profile_pic',
        pic!.readAsBytes().asStream(),
        pic.lengthSync(),
        filename: pic.path.split('/').last,
        contentType: MediaType('image', pic.path.split('.').last.toLowerCase()),
      );

      final res = await ClientService.multipartPut(
        path: 'drivers/update-profile-pic',
        head: {
          'Content-Type': 'multipart/form-data',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        singleFile: singleFile,
      );

      log('upload profile pic body ===${res.body.toString()}');
      log('upload profile pic code ===${res.statusCode.toString()}');

      var decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in uploading profile pic');
        return false;
      }
    } catch (e) {
      log('Error uploading profile pic: ${e.toString()}');
      showSnackBar(
          Get.context!, 'Error uploading profile pic: ${e.toString()}');
      return false;
    } finally {
      registerDriverLoader.value = false;
    }
  }

  Future<bool> updateLicenseType({bool? isThirdParty}) async {
    try {
      uploadLicenseType.value = true;
      var bodyData = isThirdParty == true
          ? {
              "driver_type": "THIRD-PARTY",
              "vehicle_type": vehicleType.value.toUpperCase(),
            }
          : {
              "driver_type": driverType.value.toUpperCase().contains('TVDE')
                  ? 'TVDE'
                  : driverType.value.contains('Bold')
                      ? 'BOLD-MILES'
                      : 'THIRD-PARTY',
            };
      final res = await ClientService.post(
        path: "drivers/update-license-type",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        payload: bodyData,
      );
      log('update driver license body ===${res.body.toString()}');
      log('update driver license code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in update license type');
        return false;
      }
    } catch (e) {
      log('Error updating driver license and vehicle type${e.toString()}');
      return false;
    } finally {
      uploadLicenseType.value = false;
    }
  }

  Future<bool> updateDocuments({
    File? pic,
    String? apiParameter,
    Map<String, dynamic>? payload,
  }) async {
    try {
      uploadDocuments.value = true;
      final singleFile = http.MultipartFile(
        apiParameter!,
        pic!.readAsBytes().asStream(),
        pic.lengthSync(),
        filename: pic.path.split('/').last,
        contentType: MediaType('image', pic.path.split('.').last.toLowerCase()),
      );
      final res = await ClientService.multipartPost(
        path: "driver-documents/upload-document",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        singleFile: singleFile,
        payload: payload,
      );
      log('update documents body ===${res.body.toString()}');
      log('update documents code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 201) {
        log('update documents code ===${decodedResponse['document']['document_type']}');
        storageBox.remove('imageUploaded');
        storageBox.write(decodedResponse['document']['document_type'], true);
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in updating documents');
        return false;
      }
    } catch (e) {
      log('Error updating driver documents${e.toString()}');
      return false;
    } finally {
      uploadDocuments.value = false;
    }
  }

  Future<bool> updateAccountDocuments({
    File? pic,
    String? apiParameter,
    Map<String, dynamic>? payload,
  }) async {
    try {
      uploadDocuments.value = true;
      final singleFile = http.MultipartFile(
        apiParameter!,
        pic!.readAsBytes().asStream(),
        pic.lengthSync(),
        filename: pic.path.split('/').last,
        contentType: MediaType('image', pic.path.split('.').last.toLowerCase()),
      );
      final res = await ClientService.multipartPost(
        path: "driver-account/add-account",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        singleFile: singleFile,
        payload: payload,
      );
      log('update account documents body ===${res.body.toString()}');
      log('update account documents code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 201) {
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in updating account documents');
        return false;
      }
    } catch (e) {
      log('Error updating account documents${e.toString()}');
      return false;
    } finally {
      uploadDocuments.value = false;
    }
  }

  Future<bool> completeRegistration() async {
    try {
      completeRegistrationLoader.value = true;

      final res = await ClientService.post(
        path: "drivers/complete-registration",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${phoneAuthToken.value}',
        },
        payload: {
          "current_location": {
            "longitude": currentPosition.value?.longitude ?? 0.0,
            "latitude": currentPosition.value?.latitude ?? 0.0,
          },
        },
      );
      log('complete registration body ===${res.body.toString()}');
      log('complete registration code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        storageBox.write('accessToken', decodedResponse['accessToken']);
        storageBox.write('refreshToken', decodedResponse['refreshToken']);
        accessToken.value = decodedResponse['accessToken'];
        accessToken.refresh();
        refreshToken.value = decodedResponse['refreshToken'];
        refreshToken.refresh();
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in completing driver registration');
        return false;
      }
    } catch (e) {
      log('Error completing driver registration${e.toString()}');
      return false;
    } finally {
      completeRegistrationLoader.value = false;
    }
  }

  Future<bool> loginSendPhone() async {
    try {
      loginLoader.value = true;
      String? deviceInfo = await getDeviceId();
      final res = await ClientService.post(
        path: "drivers/login-phone",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "phone":
              '+${selectedLoginPhoneCode.value}${loginPhoneNumberController.text}',
          'password': loginPhonePasswordController.text,
          'device_id': deviceInfo,
        },
      );
      log('new login phone body ===${res.body.toString()}');
      log('new login phone code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 202) {
        loginPhoneToken.value = decodedResponse['token'];

        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in login send Phone OTP');
        return false;
      }
    } catch (e) {
      log('Error login send PHONE OTP out ${e.toString()}');
      return false;
    } finally {
      loginLoader.value = false;
    }
  }

  Future<bool> loginVerifyPhone({
    String? phone,
    String? otp,
    String? token,
    bool? isPhoneChange,
  }) async {
    // try {
    //   loginLoader.value = true;
    //   String? deviceInfo = await getDeviceId();
    //   final res = await ClientService.post(
    //     path: "drivers/verify-phone-login",
    //     head: {
    //       'Content-Type': 'application/json',
    //     },
    //     payload: {
    //       "phone": phone,
    //       "otp": otp,
    //       "token": token,
    //       "device_id": deviceInfo,
    //       "is_phone_change": isPhoneChange,
    //     },
    //   );
    //   var decodedResponse = json.decode(res.body);
    //   if (res.statusCode == 200) {
    //     if (decodedResponse['accessToken'] != null &&
    //         decodedResponse['user']['is_completed'] == true) {
    //       storageBox.write('accessToken', decodedResponse['accessToken']);
    //       accessToken.value = decodedResponse['accessToken'];
    //       accessToken.refresh();
    //       refreshToken.value = decodedResponse['refreshToken'];
    //       refreshToken.refresh();
    //       if (decodedResponse['ride'] != null &&
    //           decodedResponse['ride']['ride_id'] != null) {
    //         box.write('rideId', decodedResponse['ride']['ride_id']);
    //       }
    //       startDriverInfoPolling();
    //       return true;
    //     } else {
    //       phoneAuthToken.value = decodedResponse['authToken'];
    //       phoneAuthToken.refresh();
    //       final user = decodedResponse['user'];
    //       final documents = user['documents'];
    //       if (user['profile_pic'] == null) {
    //         Get.to(() => UploadProfilePic());
    //       } else if (documents == null || (documents as List).isEmpty) {
    //         Get.to(() => TvdeMainView());
    //       } else {
    //         for (var doc in documents) {
    //           final documentType = doc['document_type'] ?? '';
    //           if (documentType == 'TVDE_DRIVER_CERTIFICATE') {
    //             tvdeDriverCertificateUploaded.value = true;
    //           }
    //           if (documentType == 'DRIVING_LICENSE') {
    //             tvdeDriverlicenseUploaded.value = true;
    //           }
    //           if (documentType == 'PROOF_OF_IDENTITY') {
    //             tvdeProofOfIdentityUploaded.value = true;
    //           }
    //           if (documentType == 'CRIMINAL_RECORD') {
    //             tvdeCriminalRecordUploaded.value = true;
    //           }
    //         }
    //
    //         if (!tvdeDriverCertificateUploaded.value) {
    //           Get.to(() => const TvdeDriverCertificate());
    //         } else if (!tvdeDriverlicenseUploaded.value) {
    //           Get.to(() => const TvdeDriverLicense());
    //         } else if (!tvdeProofOfIdentityUploaded.value) {
    //           Get.to(() => const TvdeProofOfIdentity());
    //         } else if (!tvdeCriminalRecordUploaded.value) {
    //           Get.to(() => const TvdeCriminalRecord());
    //         } else {
    //           Get.to(() => TvdeMainView());
    //         }
    //       }
    //
    //       return true;
    //     }
    //   } else {
    //     return false;
    //   }
    // } catch (e) {
    //   log('Error verifying PHONE OTP out ${e.toString()}');
    //   return false;
    // }
    try {
      loginLoader.value = true;
      String? deviceInfo = await getDeviceId();

      final res = await ClientService.post(
        path: "drivers/verify-phone-login",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "phone": phone,
          "otp": otp,
          "token": token,
          "device_id": deviceInfo,
          "is_phone_change": isPhoneChange,
          "current_location": {
            "longitude": currentPosition.value?.longitude ?? 0.0,
            "latitude": currentPosition.value?.latitude ?? 0.0,
          },
        },
      );

      var decodedResponse = json.decode(res.body);
      log('verify phone login body ===${res.body.toString()}');
      log('verify phone login code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        if (usePersona) {
          final driverJson = decodedResponse['user'];
          if (decodedResponse['accessToken'] != null &&
              driverJson != null &&
              decodedResponse['refreshToken'] != null) {
            storageBox.write('accessToken', decodedResponse['accessToken']);
            storageBox.write('refreshToken', decodedResponse['refreshToken']);
            accessToken.value = decodedResponse['accessToken'];
            accessToken.refresh();

            refreshToken.value = decodedResponse['refreshToken'];
            refreshToken.refresh();
            if (decodedResponse['ride'] != null &&
                decodedResponse['ride']['ride_id'] != null) {
              box.write('rideId', decodedResponse['ride']['ride_id']);
            }
          }
          if ((driverJson['verification'] != null &&
                  driverJson['verification']['link'] != null) &&
              driverJson['status'] == 'NEW-REQUEST') {
            verificationLinkForRetry.value = driverJson['verification']['link'];
            verificationLinkForRetry.refresh();
            final personaController = Get.put(PersonaController());
            personaController.startOrResumeInquiry(
                templateId: verificationLinkForRetry.value);
          } else {
            startDriverInfoPolling();
          }
          // if (verificationModel.id.isNotEmpty &&
          //     verificationModel.sessionToken.isNotEmpty) {
          //   final personaController = Get.put(PersonaController());
          //   personaController.resumeInquiry(
          //       inquiryId: verificationModel.id,
          //       sessionToken: verificationModel.sessionToken);
          // } else if (verificationModel.templateId.isNotEmpty &&
          //     verificationModel.driverId.isNotEmpty) {
          //   final personaController = Get.put(PersonaController());
          //   personaController.startInquiry(
          //       templateId: verificationModel.templateId,
          //       referenceId: verificationModel.driverId);
          // } else {
          //   //startDriverInfoPolling();
          // }

          return true;
        } else {
          // Check if it's a login response or just a verification
          if (decodedResponse['accessToken'] != null &&
              decodedResponse['user'] != null &&
              decodedResponse['user']['is_completed'] == true) {
            storageBox.write('accessToken', decodedResponse['accessToken']);
            storageBox.write('refreshToken', decodedResponse['refreshToken']);
            accessToken.value = decodedResponse['accessToken'];
            accessToken.refresh();

            if (decodedResponse['refreshToken'] != null) {
              refreshToken.value = decodedResponse['refreshToken'];
              refreshToken.refresh();
            }

            if (decodedResponse['ride'] != null &&
                decodedResponse['ride']['ride_id'] != null) {
              box.write('rideId', decodedResponse['ride']['ride_id']);
            }

            startDriverInfoPolling();
            return true;
          } else {
            phoneAuthToken.value = decodedResponse['authToken'];
            phoneAuthToken.refresh();
            storageBox.write('authToken', decodedResponse['authToken']);

            final user = decodedResponse['user'];
            final documents = user['documents'];
            if (user['profile_pic'] == null) {
              storageBox.write('onCameraScreen', true);
              Get.offAll(() => UploadProfilePic());
            } else if (documents == null || (documents as List).isEmpty) {
              storageBox.write('imageUploaded', true);
              Get.offAll(() => TvdeMainView());
            } else {
              for (var doc in documents) {
                final documentType = doc['document_type'] ?? '';
                if (documentType == 'TVDE_DRIVER_CERTIFICATE') {
                  storageBox.write('TVDE_DRIVER_CERTIFICATE', true);
                  tvdeDriverCertificateUploaded.value = true;
                }
                if (documentType == 'DRIVING_LICENSE_FRONT' ||
                    documentType == 'DRIVING_LICENSE_BACK') {
                  storageBox.write('DRIVING_LICENSE_FRONT', true);
                  storageBox.write('DRIVING_LICENSE_BACK', true);
                  tvdeDriverlicenseUploaded.value = true;
                }
                if (documentType == 'PROOF_OF_IDENTITY_FRONT' ||
                    documentType == 'PROOF_OF_IDENTITY_BACK') {
                  storageBox.write('PROOF_OF_IDENTITY_FRONT', true);
                  storageBox.write('PROOF_OF_IDENTITY_BACK', true);
                  tvdeProofOfIdentityUploaded.value = true;
                }
                if (documentType == 'CRIMINAL_RECORD') {
                  storageBox.write('CRIMINAL_RECORD', true);
                  tvdeCriminalRecordUploaded.value = true;
                }
              }

              if (!tvdeDriverCertificateUploaded.value) {
                Get.offAll(() => const TvdeDriverCertificate());
              } else if (!tvdeDriverlicenseUploaded.value) {
                Get.offAll(() => const TvdeDriverLicense());
              } else if (!tvdeProofOfIdentityUploaded.value) {
                Get.offAll(() => const TvdeProofOfIdentity());
              } else if (!tvdeCriminalRecordUploaded.value) {
                Get.offAll(() => const TvdeCriminalRecord());
              } else {
                Get.offAll(() => TvdeMainView());
              }
            }

            return true;
          }
        }
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error verifying PHONE OTP out ${e.toString()}');
      return false;
    } finally {
      loginLoader.value = false;
    }
  }

  Future<bool> loginSendEmail() async {
    try {
      loginLoader.value = true;
      String email = loginEmailController.text.toLowerCase().trim();
      String? deviceInfo = await getDeviceId();
      final res = await ClientService.post(
        path: "drivers/login-email",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          'email': email,
          'password': loginEmailPasswordController.text,
          'device_id': deviceInfo,
        },
      );
      log('new login email body ===${res.body.toString()}');
      log('new login email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 202) {
        loginEmailToken.value = decodedResponse['activationToken'];
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in login send Email OTP');
        return false;
      }
    } catch (e) {
      log('Error login send EMAIL OTP out ${e.toString()}');
      return false;
    } finally {
      loginLoader.value = false;
    }
  }

  Future<bool> loginVerifyEmail({
    String? otp,
    String? token,
  }) async {
    try {
      String? deviceInfo = await getDeviceId();
      final res = await ClientService.post(
        path: "drivers/verify-email-login",
        queryParameters: usePersona ? {"persona": true} : null,
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "token": token,
          "otp": otp,
          "device_id": deviceInfo,
          "current_location": {
            "longitude": currentPosition.value?.longitude ?? 0.0,
            "latitude": currentPosition.value?.latitude ?? 0.0,
          },
        },
      );
      log('verify email login body ===${res.body.toString()}');
      log('verify email login code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (usePersona) {
          final driverJson = decodedResponse['user'];
          if (decodedResponse['accessToken'] != null &&
              driverJson != null &&
              decodedResponse['refreshToken'] != null) {
            storageBox.write('accessToken', decodedResponse['accessToken']);
            storageBox.write('refreshToken', decodedResponse['refreshToken']);
            accessToken.value = decodedResponse['accessToken'];
            accessToken.refresh();

            refreshToken.value = decodedResponse['refreshToken'];
            refreshToken.refresh();
            if (decodedResponse['ride'] != null &&
                decodedResponse['ride']['ride_id'] != null) {
              box.write('rideId', decodedResponse['ride']['ride_id']);
            }
          }
          if ((driverJson['verification'] != null &&
                  driverJson['verification']['link'] != null) &&
              driverJson['status'] == 'NEW-REQUEST') {
            verificationLinkForRetry.value = driverJson['verification']['link'];
            verificationLinkForRetry.refresh();
            final personaController = Get.put(PersonaController());
            personaController.startOrResumeInquiry(
                templateId: verificationLinkForRetry.value);
          } else {
            startDriverInfoPolling();
          }
          // final verificationModel = PersonaVerificationModel.fromJson(
          //   verificationJson,
          //   driverJson['_id'],
          // );
          // if (verificationModel.id.isNotEmpty &&
          //     verificationModel.sessionToken.isNotEmpty) {
          //   final personaController = Get.put(PersonaController());
          //   personaController.resumeInquiry(
          //       inquiryId: verificationModel.id,
          //       sessionToken: verificationModel.sessionToken);
          // } else if (verificationModel.templateId.isNotEmpty &&
          //     verificationModel.driverId.isNotEmpty) {
          //   final personaController = Get.put(PersonaController());
          //   personaController.startInquiry(
          //       templateId: verificationModel.templateId,
          //       referenceId: verificationModel.driverId);
          // } else {
          //   // startDriverInfoPolling();
          // }

          return true;
        } else {
          if (decodedResponse['accessToken'] != null &&
              decodedResponse['user']['is_completed'] == true) {
            storageBox.write('accessToken', decodedResponse['accessToken']);
            storageBox.write('refreshToken', decodedResponse['refreshToken']);
            accessToken.value = decodedResponse['accessToken'];
            accessToken.refresh();
            refreshToken.value = decodedResponse['refreshToken'];
            refreshToken.refresh();
            if (decodedResponse['ride'] != null &&
                decodedResponse['ride']['ride_id'] != null) {
              box.write('rideId', decodedResponse['ride']['ride_id']);
            }
            startDriverInfoPolling();
            return true;
          } else {
            phoneAuthToken.value = decodedResponse['authToken'];
            phoneAuthToken.refresh();
            storageBox.write('authToken', decodedResponse['authToken']);
            final user = decodedResponse['user'];
            final documents = user['documents'];
            if (user['profile_pic'] == null) {
              storageBox.write('onCameraScreen', true);
              Get.offAll(() => UploadProfilePic());
            } else if (documents == null || (documents as List).isEmpty) {
              storageBox.write('imageUploaded', true);
              Get.offAll(() => TvdeMainView());
            } else {
              for (var doc in documents) {
                final documentType = doc['document_type'] ?? '';
                if (documentType == 'TVDE_DRIVER_CERTIFICATE') {
                  storageBox.write('TVDE_DRIVER_CERTIFICATE', true);
                  tvdeDriverCertificateUploaded.value = true;
                }
                if (documentType == 'DRIVING_LICENSE_FRONT' ||
                    documentType == 'DRIVING_LICENSE_BACK') {
                  storageBox.write('DRIVING_LICENSE_FRONT', true);
                  storageBox.write('DRIVING_LICENSE_BACK', true);
                  tvdeDriverlicenseUploaded.value = true;
                }
                if (documentType == 'PROOF_OF_IDENTITY_FRONT' ||
                    documentType == 'PROOF_OF_IDENTITY_BACK') {
                  storageBox.write('PROOF_OF_IDENTITY_FRONT', true);
                  storageBox.write('PROOF_OF_IDENTITY_BACK', true);
                  tvdeProofOfIdentityUploaded.value = true;
                }
                if (documentType == 'CRIMINAL_RECORD') {
                  storageBox.write('CRIMINAL_RECORD', true);
                  tvdeCriminalRecordUploaded.value = true;
                }
              }

              if (!tvdeDriverCertificateUploaded.value) {
                Get.offAll(() => const TvdeDriverCertificate());
              } else if (!tvdeDriverlicenseUploaded.value) {
                Get.offAll(() => const TvdeDriverLicense());
              } else if (!tvdeProofOfIdentityUploaded.value) {
                Get.offAll(() => const TvdeProofOfIdentity());
              } else if (!tvdeCriminalRecordUploaded.value) {
                Get.offAll(() => const TvdeCriminalRecord());
              } else {
                Get.offAll(() => TvdeMainView());
              }
            }

            return true;
          }
        }
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error login verifying EMAIL OTP out ${e.toString()}');
      return false;
    }
  }

  Future<bool> forgotSendPassword() async {
    try {
      forgotLoader.value = true;
      final res = await ClientService.post(
        path: "drivers/forget-password-otp",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "phone":
              '+${selectedforgotPhoneCode.value}${forgotPasswordController.text}',
        },
      );
      log('new signup email body ===${res.body.toString()}');
      log('new signup email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        forgotEmailToken.value = decodedResponse['token'];
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in forgot phone OTP');
        return false;
      }
    } catch (e) {
      log('Error forgot phone OTP out ${e.toString()}');
      return false;
    } finally {
      forgotLoader.value = false;
    }
  }

  Future<bool> forgotVerifyEmail({
    String? otp,
    String? token,
    String? phone,
  }) async {
    try {
      final res = await ClientService.post(
        path: "drivers/verify-forgot-otp",
        head: {
          'Content-Type': 'application/json',
        },
        payload: {
          "token": token,
          "otp": otp,
          "phone": phone,
        },
      );
      log('new signup email body ===${res.body.toString()}');
      log('new signup email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        forgotEmailToken.value = decodedResponse['authToken'];
        return true;
      } else {
        Get.find<OtpController>().errorMessage.value =
            decodedResponse['message'];
        Get.find<OtpController>().errorMessage.refresh();
        return false;
      }
    } catch (e) {
      log('Error verifying EMAIL OTP out ${e.toString()}');
      return false;
    }
  }

  Future<bool> resetPassword() async {
    try {
      resetPasswordLoader.value = true;
      String? deviceId = await getDeviceId();
      final res = await ClientService.put(
        path: "drivers/update-forgot-password",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${forgotEmailToken.value}',
        },
        payload: {
          "password": newResetCreatePasswordController.text,
          "device_id": deviceId,
        },
      );
      log('new reset email body ===${res.body.toString()}');
      log('new reset email code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in reset password');
        return false;
      }
    } catch (e) {
      log('Error reset password ${e.toString()}');
      return false;
    } finally {
      resetPasswordLoader.value = false;
    }
  }

  Future<bool> getDriverInfo({bool isRefresh = false}) async {
    try {
      if (accessToken.value.isEmpty) {
        return false;
      }

      String? deviceFcm = await getToken();
      final res = await ClientService.get(
        path: "drivers/me",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${accessToken.value}',
        },
      );
      log('✅ new driver info body ===${res.body.toString()}');
      debugPrint('✅ new driver info code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        debugPrint('✅ new driver info body ===${decodedResponse['user']}');
        newDriverModel.value = NewDriverModel.fromJson(decodedResponse['user']);
        newDriverModel.refresh();

        debugPrint('✅ new driver online ===${newDriverModel.value.isOnline}');

        if (newDriverModel.value.isOnline != null &&
            newDriverModel.value.isOnline == 1) {
          box.write('isOnline', true);
        } else {
          box.remove('isOnline');
        }

        if (newDriverModel.value.fcmToken != deviceFcm ||
            (newDriverModel.value.fcmToken?.isEmpty ?? true)) {
          bool updated = await updateProfile(data: {'fcm_token': deviceFcm!});
          return updated;
        }
        return true;
      } else if (res.statusCode == 440) {
        logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await refreshTokenApi();
        if (refresh) {
          return await getDriverInfo(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting driver info');
        return false;
      }
    } catch (e) {
      log('Error getting driver info ${e.toString()}');
      return false;
    }
  }

  Future<bool> updateProfile({Map<String, String>? data}) async {
    try {
      final res = await ClientService.multipartPut(
        path: "drivers/update-info",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${accessToken.value}',
        },
        payload: data,
      );
      log('update profile body ===${res.body.toString()}');
      log('update profile code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newDriverModel.value = NewDriverModel.fromJson(decodedResponse['data']);
        newDriverModel.refresh();
        return true;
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
    }
  }

  Future<bool> logoutUser() async {
    try {
      final res = await ClientService.get(
        path: "drivers/logout",
        head: {
          'authorization': 'Bearer ${accessToken.value}',
          'Content-Type': 'application/json',
        },
      );
      log('logout user body ===${res.body.toString()}');
      log('logout user code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Logout Successfully');
        clearFields();
        return true;
      } else if (res.statusCode == 400) {
        rideInProgressDialog();
        return false;
      } else if (res.statusCode == 404) {
        return true;
      } else if (res.statusCode == 401 || res.statusCode == 440) {
        return true;
      } else if (res.statusCode == 500) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Logout Successfully');
        return false;
      } else {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Logout Successfully');
        return false;
      }
    } catch (e) {
      log('Error logging out ${e.toString()}');
      return false;
    }
  }

  void rideInProgressDialog() {
    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Ride in Progress'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              Gap(8),
              Text(
                'You already have an active ride. Please complete your current trip or cancel it before logout the App.'
                    .tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF777777),
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
              Gap(24),
              Column(
                children: [
                  FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width, 40),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                    ),
                    onPressed: () {
                      Get.back();
                      Get.back();
                    },
                    child: Text(
                      'View active ride'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                  ),
                  Gap(12),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width, 40),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(
                          width: 1,
                          color: const Color(0xFF18C4B8),
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    onPressed: () => Get.back(),
                    child: Text(
                      'Dismiss'.tr,
                      style: TextStyle(
                        color: const Color(0xFF18C4B8),
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Future<bool> getDriverDocuments({bool isRefresh = false}) async {
    try {
      if (accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        path: "driver-documents/my-documents",
        head: {
          'Content-Type': 'application/json',
          'authorization': 'Bearer ${accessToken.value}',
        },
      );
      log('driver documents body ===${res.body.toString()}');
      log('driver documents code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        getDocuments.value = driverDocumentsFromJson(res.body);
        getDocuments.refresh();
        return true;
      } else if (res.statusCode == 440) {
        logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await refreshTokenApi();
        if (refresh) {
          return await getDriverDocuments(isRefresh: true);
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      log('Error getting driver documents ${e.toString()}');
      return false;
    }
  }

  Future<bool> reUploadDocuments({
    File? pic,
    String? apiParameter,
    Map<String, dynamic>? payload,
  }) async {
    try {
      uploadDocuments.value = true;
      final singleFile = http.MultipartFile(
        apiParameter!,
        pic!.readAsBytes().asStream(),
        pic.lengthSync(),
        filename: pic.path.split('/').last,
        contentType: MediaType('image', pic.path.split('.').last.toLowerCase()),
      );
      final res = await ClientService.multipartPost(
        path: "driver-documents/reupload-document",
        head: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${accessToken.value}',
        },
        singleFile: singleFile,
        payload: payload,
      );
      log('re upload documents body ===${res.body.toString()}');
      log('re upload documents code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in re uploading documents');
        return false;
      }
    } catch (e) {
      log('Error re uploading driver documents${e.toString()}');
      return false;
    } finally {
      uploadDocuments.value = false;
    }
  }

  Future<bool> refreshTokenApi() async {
    log('refresh token api');
    try {
      final res =
          await ClientService.post(path: "drivers/refresh-token", head: {
        'Content-Type': 'application/json',
      }, payload: {
        'refresh_token': box.read('refreshToken') ?? '',
      });
      log('refresh token body ===${res.body.toString()}');
      log('refresh token code ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['accessToken'] != null &&
            decodedResponse['refreshToken'] != null) {
          storageBox.write('accessToken', decodedResponse['accessToken']);
          storageBox.write('refreshToken', decodedResponse['refreshToken']);
          accessToken.value = decodedResponse['accessToken'];
          refreshToken.value = decodedResponse['refreshToken'];
          accessToken.refresh();
          refreshToken.refresh();
          return true;
        } else {
          logOutWithTokenExpire();
          return false;
        }
      } else {
        logOutWithTokenExpire();
        return false;
      }
    } catch (e) {
      log('Error refreshing token ${e.toString()}');
      return false;
    }
  }

  void logOutWithTokenExpire() async {
    var result = await logoutUser();
    if (result) {
      storageBox.remove('accessToken');
      storageBox.remove('refreshToken');
      storageBox.remove('rideId');
      storageBox.remove('timeoutInterval');
      storageBox.remove('isOnline');
      storageBox.remove('retryToken');
      storageBox.remove('backgroundRideData');
      storageBox.remove('backgroundRideId');
      await GoogleSignIn().signOut();
      stopPolling();
      Get.delete<HomeController>(force: true);
      Get.offAll(() => const NewGetstarted());
    }
  }

  // functions for splash screen get settings and then navigate it to the specific screen
  Future<bool> getDriverSettingsApi({bool isRefresh = false}) async {
    try {
      if (accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        path: "provider/settings",
        head: {
          "Authorization": "Bearer ${accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('get driver settings body ===${res.body.toString()}');
      print('get driver settings status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        getDriverSettings.value = splashSettingsModelFromJson(res.body);
        getDriverSettings.refresh();
        checkData();
        return true;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await refreshTokenApi();
        if (refresh) {
          return await getDriverSettingsApi(isRefresh: true);
        } else {
          return false;
        }
      } else if (res.statusCode == 440) {
        logOutWithTokenExpire();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting driver settings');
        return false;
      }
    } catch (e) {
      print('Error getting driver settings status ${e.toString()}');
      return false;
    }
  }

  // functions for splash screen get settings and then navigate it to the specific screen
  Future<bool> getRetryPersonaLink({bool isRefresh = false}) async {
    try {
      if (accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.post(
        path: "persona/create-inquiry/driver",
        head: {
          "Authorization": "Bearer ${accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {},
      );
      log('get verification retry body ===${res.body.toString()}');
      print('get verification retry status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (decodedResponse['data'] != null &&
            decodedResponse['data']['link'] != null) {
          verificationLinkForRetry.value = decodedResponse['data']['link'];
          verificationLinkForRetry.refresh();
          return true;
        } else {
          return false;
        }
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await refreshTokenApi();
        if (refresh) {
          return await getRetryPersonaLink(isRefresh: true);
        } else {
          return false;
        }
      } else if (res.statusCode == 440) {
        logOutWithTokenExpire();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting retry verification link');
        return false;
      }
    } catch (e) {
      print('Error getting retry verification link ${e.toString()}');
      return false;
    }
  }

  void checkData() {
    final settingsDetails = getDriverSettings.value.data?.settings;
    final rideId = getDriverSettings.value.data?.rideId;

    log("📦 settingsDetails: ${settingsDetails?.toJson()}");
    log("📦 rideId: $rideId");

    final interval = settingsDetails?.providersRealtimeLocationUpdate;

    if (interval != null && interval > 0) {
      box.write('timeoutInterval', interval);
      log("✅ timeoutInterval written: $interval");
    }

    if (rideId != null) {
      box.write('rideId', rideId);
      log("✅ rideId written: $rideId");
    }
  }

  @override
  void onClose() {
    log('timer closed');
    driverStatusTimer?.cancel();
    lastStatusNavigated.value = '';
    super.onClose();
  }

  Future<void> startDriverInfoPolling() async {
    log("⏳ First polling check...");
    if (accessToken.value.isEmpty) {
      return;
    }

    // Prevent multiple polling instances
    if (checkDriverStatus.value && driverStatusTimer != null) {
      log("⏳ Polling already running, skipping...");
      return;
    }

    checkDriverStatus.value = true;

    await getDriverInfo();
    if (usePersona == false) {
      await getDriverDocuments();
    }
    checkStatus(); // This may stop polling based on status

    // Start polling only if not already stopped
    if (checkDriverStatus.value) {
      driverStatusTimer =
          Timer.periodic(const Duration(seconds: 30), (timer) async {
        if (!checkDriverStatus.value) {
          timer.cancel();
          return;
        }

        log("⏳ Polling driver status...");
        await getDriverInfo();
        if (usePersona == false) {
          await getDriverDocuments();
        }
        checkStatus();
      });
    }
  }

  void checkStatus() {
    final status = newDriverModel.value.status?.toLowerCase();
    if (status == null || status == lastStatusNavigated.value) return;

    log("📦 Driver status changed to: $status");
    lastStatusNavigated.value = status;

    // Check if we're already on the correct screen to avoid unnecessary navigation
    final currentRoute = Get.currentRoute;

    if (usePersona) {
      if (status == 'new-request') {
        stopPolling();
        if (currentRoute != '/PersonaFailureView') {
          Get.offAll(() => PersonaFailureView());
        }
      } else if (status == 'under_review') {
        // Still in under_review
        if (currentRoute != '/DocumentsVerificationInprogressView') {
          Get.offAll(() => const DocumentsVerificationInprogressView());
        }
      } else if (status == 'pending') {
        stopPolling();
        if (currentRoute != '/PersonaSuccessView') {
          Get.offAll(() => PersonaSuccessView());
        }
      } else if (status == 'rejected') {
        stopPolling();
        if (currentRoute != '/ProfileRejectedView') {
          Get.offAll(() => const ProfileRejectedView());
        }
      } else if (status == 'blocked') {
        stopPolling();
        if (currentRoute != '/ProfileBlockedView') {
          Get.offAll(() => const ProfileBlockedView());
        }
      } else {
        final orgId = newDriverModel.value.organizationId;
        if (orgId == null || orgId.isEmpty) {
          stopPolling();
          if (currentRoute != '/NoOrganizationView') {
            Get.offAll(() => NoOrganizationView());
          }
        } else {
          stopPolling();
          if (currentRoute != '/HomeBottomNavigationView') {
            Get.offAll(() => const HomeBottomNavigationView());
          }
        }
      }
    } else {
      if (status == 'pending' || status == 'new-request') {
        if (getDocuments.value.documents!.any((element) =>
            element.status!.toLowerCase() == 'rejected' ||
            element.status!.toLowerCase() == 'expired' ||
            element.status!.toLowerCase() == 'duplicated')) {
          stopPolling();
          if (currentRoute != '/DocumentsRejectedView') {
            Get.offAll(() => const DocumentsRejectedView());
          }
        } else {
          // Still pending or in review, do not stop polling yet
          if (currentRoute != '/DocumentsVerificationInprogressView') {
            Get.offAll(() => const DocumentsVerificationInprogressView());
          }
        }
      } else if (status == 'rejected') {
        stopPolling();
        if (currentRoute != '/ProfileRejectedView') {
          Get.offAll(() => const ProfileRejectedView());
        }
      } else if (status == 'blocked') {
        stopPolling();
        if (currentRoute != '/ProfileBlockedView') {
          Get.offAll(() => const ProfileBlockedView());
        }
      } else {
        final orgId = newDriverModel.value.organizationId;
        if (orgId == null || orgId.isEmpty) {
          stopPolling();
          if (currentRoute != '/NoOrganizationView') {
            Get.offAll(() => NoOrganizationView());
          }
        } else {
          stopPolling();
          if (currentRoute != '/HomeBottomNavigationView') {
            Get.offAll(() => const HomeBottomNavigationView());
          }
        }
      }
    }
  }

  void stopPolling() {
    log("driver Stopping because of blocked/rejected/etc");
    driverStatusTimer?.cancel();
    checkDriverStatus.value = false;
    checkDriverStatus.refresh();
    lastStatusNavigated.value = '';
    lastStatusNavigated.refresh();
    log("✅ Driver polling stopped");
  }
}
