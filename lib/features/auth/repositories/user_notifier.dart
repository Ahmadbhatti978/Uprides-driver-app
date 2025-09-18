import 'dart:developer';

import 'package:bold_driver/features/authentication/model/driver_model.dart';
import 'package:bold_driver/features/auth/model/user_model.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:bold_driver/util/variable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'auth_remote.dart';
part 'user_notifier.g.dart';

@Riverpod(keepAlive: true)
class UserNotifier extends _$UserNotifier {
  late AuthRemoteRepository authRemoteRepository;

  @override
  UserModel build() {
    return UserModel(
      phoneNumber: '',
      isPhoneVerified: false,
      isNew: false,
      email: '',
      emailToken: '',
      emailVerified: false,
      name: '',
      profilePicPath: '',
      tvdeDriverPic: '',
      isTvdeDriverPicVerified: false,
      driversLicense: '',
      isDriversLicenseVerified: false,
      proofOfIdentity: '',
      isProofOfIdentityVerified: false,
      criminalRecord: '',
      isCriminalRecordVerified: false,
      licenseNumber: '',
      licenseExpiryDate: '',
      criminalRecordExpiryDate: '',
      driverFcmToken: '',
      proofOfIdentityDocType: '',
    );
  }

  void updateProofOfIdentityDocType(String proofOfIdentityDocType) {
    state = state.copyWith(proofOfIdentityDocType: proofOfIdentityDocType);
  }

  void updateCriminalRecordExpiryData(BuildContext context) async {
    String? date = await pickDateString(context);
    if (date != null) {
      state = state.copyWith(criminalRecordExpiryDate: date);
    }
  }

  void updateLicenseExpiry(BuildContext context) async {
    String? date = await pickDateString(context);
    if (date != null) {
      state = state.copyWith(licenseExpiryDate: date);
    }
  }

  void updateLicenseNumber(String licenseNumberText) {
    state = state.copyWith(licenseNumber: licenseNumberText);
  }

  void getToken() async {
    print('token in get token');
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    // You can now send this token to your backend to subscribe the user to notifications
    String? token = await messaging.getToken();
    print('token is $token');
    if (token != null) {
      fcmToken = token;
      final x = state;
      state = x.copyWith(driverFcmToken: token);
    }
  }

  // Future<bool> updatePhoneNumber(String? phoneNumber) async {
  //   final res = await authRemoteRepository.sentOTP(phone: phoneNumber!);
  //   return res.fold((l) {
  //     print('error ${l.toString()}');
  //     return false;
  //   }, (r) {
  //     state = state.copyWith(emailToken: r.toString());
  //     state = state.copyWith(phoneNumber: phoneNumber);
  //     return true;
  //   });
  // }

  Future<bool> updatePhoneOtp(String otp) async {
    final res = await authRemoteRepository.verifyEmail(
      otp: otp,
      emailToken: state.emailToken!,
    );
    log('token is $res');
    return res.fold((l) {
      print('error ${l.message.toString()}');
      return false;
    }, (r) {
      if (r == false) {
        state = state.copyWith(isNew: false);
        return false;
      }
      state = state.copyWith(isPhoneVerified: true);
      state = state.copyWith(isNew: true);
      return true;
    });
  }

  // Future<void> updatePhoneVerification(final otp) async {
  //   final res = await authRemoteRepository.loginWithOtp(otp: otp);

  //   final val = switch (res) {
  //     Left(value: final l) => print(l.message),
  //     Right(value: final r) => state = state.copyWith(isPhoneVerified: true),
  //   };
  // }

  void updateEmail(String email) async {
    state = state.copyWith(email: email);
    final res = await authRemoteRepository.sentEmail(email: email);
    log('token is $res');
    final val = switch (res) {
      Left(value: final l) => print(l.message),
      Right(value: final r) => state = state.copyWith(emailToken: r.toString()),
    };
  }

  Future<void> updateOtp(String otp) async {
    final res = await authRemoteRepository.verifyEmail(
      otp: otp,
      emailToken: state.emailToken!,
    );
    log('token is $res');
    final val = switch (res) {
      Left(value: final l) => print(l.message),
      Right(value: final r) => state = state.copyWith(emailVerified: true),
    };
  }

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateProfilePicPath() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      state = state.copyWith(profilePicPath: res.path);
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateTvdeDriverPic() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      state = state.copyWith(
        tvdeDriverPic: res.path,
        isTvdeDriverPicVerified: true,
      );
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateDriversLicense() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      state = state.copyWith(
        driversLicense: res.path,
        isDriversLicenseVerified: true,
      );
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  void updateProofOfIdentity() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      state = state.copyWith(
        proofOfIdentity: res.path,
        isProofOfIdentityVerified: true,
      );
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
      state = state.copyWith(
        criminalRecord: res.path,
        isCriminalRecordVerified: true,
      );
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  // to register the driver
  Future<bool> registerDriver() async {
    final res = await authRemoteRepository.registerDriver(
      user: state,
    );
    print('response is $res');
    return res.fold((l) {
      print(l.message);
      return false;
    }, (r) {
      DriverModel dm = DriverModel.fromJson(r);
      driverModel = dm;
      return true;
    });
  }
}
