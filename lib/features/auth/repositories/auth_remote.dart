import 'dart:convert';
import 'dart:developer';
import 'package:bold_driver/features/authentication/model/driver_model.dart';
import 'package:bold_driver/util/variable.dart';
import 'package:http/http.dart' as http;
import 'package:bold_driver/features/auth/model/user_model.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';

import '../../../core/failure/failure.dart';

class AuthRemoteRepository {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  String verificationID = "";
  String? pNumber;
  String? token;
  String? name = '';

  Future<void> googlePhoneAuth(String? phoneNumber) async {
    print('pressed');
    if (phoneNumber == null) {
      phoneNumber = pNumber;
    } else {
      pNumber = phoneNumber;
    }

    try {
      print('hit');
      await auth.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (PhoneAuthCredential credential) async {
            // ANDROID ONLY!

            // Sign the user in (or link) with the auto-generated credential
            //    await auth.signInWithCredential(credential);
          },
          codeSent: (String verificationId, int? resendToken) async {
            verificationID = verificationId;

            // Update the UI - wait for the user to enter the SMS code
            // String smsCode = 'xxxx';

            // // Create a PhoneAuthCredential with the code
            // PhoneAuthCredential credential = PhoneAuthProvider.credential(verificationId: verificationId, smsCode: smsCode);0

            // Sign the user in (or link) with the credential
            //    await auth.signInWithCredential(credential);
          },
          codeAutoRetrievalTimeout: (String verificationId) {},
          timeout: const Duration(seconds: 60),
          verificationFailed: (FirebaseAuthException e) {
            // x = Left(AppFailure(e.message ?? "error in phone auth"));

            // if (e.code == 'invalid-phone-number') {
            //   log('The provided phone number is not valid.');
            // }
          });
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        log('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        log('Wrong password provided for that user.');
      }
    }
  }

  // verify the otp code and login
  Future<Either<AppFailure, UserCredential>> loginWithOtp(
      {required String otp}) async {
    final cred = PhoneAuthProvider.credential(
        verificationId: verificationID, smsCode: otp);

    try {
      final UserCredential user = await auth.signInWithCredential(cred);
      print(user);
      print(user.toString());
      if (user.user != null) {
        return Right(user);
      } else {
        return Left(AppFailure("user not found"));
      }
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure(e.message ?? "user not found"));
    } catch (e) {
      return Left(AppFailure(e.toString() ?? "user not found"));
    }
  }

  Future<Either<AppFailure, DriverModel>> loginWithEmail(String token) async {
    try {
      final res = await ClientService.post(
        path: "driver/loginWithEmail",
        head: {'auth_otp_token': token, 'Content-Type': 'application/json'},
        payload: {'fcm_token': fcmToken},
      );
      log(res.body.toString());
      log(res.statusCode.toString());

      if (res.statusCode == 200) {
        final response = jsonDecode(res.body);
        return Right(DriverModel.fromJson(response['user']));
      } else {
        return Left(AppFailure("user not found"));
      }
    } on FirebaseAuthException catch (e) {
      return Left(AppFailure(e.message ?? "user not found"));
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  // for email verification
  Future<Either<AppFailure, bool>> verifyEmail(
      {required String otp, required String emailToken}) async {
    try {
      print('email send');
      bool? isNew;
      final res = await ClientService.post(
        path: "auth/verifyAuthOtp",
        payload: {
          'otp': otp,
          'token': emailToken,
        },
        head: {
          'Content-Type': 'application/json',
        },
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        isNew = jsonDecode(res.body)["isNew"];
        if (token != null) {
          return Right(isNew!);
        } else {
          return Left(AppFailure("user not found"));
        }
      } else {
        return Left(AppFailure("user not found"));
      }
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  // for email verification
  Future<String> sentOTP({required String phone}) async {
    try {
      print('phone send ${phone.replaceAll(' ', '')}');
      final res =
          await ClientService.post(path: "auth/sendMobileOtp", payload: {
        'mobile_number': phone.replaceAll(' ', ''),
        'entity': 'driver',
      });
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        token = jsonDecode(res.body)["token"];
        if (token != null) {
          return token!;
        } else {
          return "user not found";
        }
      } else {
        return "user not found";
      }
    } catch (e) {
      return "Error ${e.toString()}";
    }
  }

  // for email verification
  Future<Either<AppFailure, dynamic>> acceptRate(
      {required String rideId}) async {
    try {
      print('phone send $rideId');
      String data;
      final res = await ClientService.post(
          path: "/driver/${driverModel!.id}/acceptRide",
          payload: {
            'ride_id': rideId,
          });
      log('body ===${res.body.toString()}');
      log('ride accept ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        data = res.body;
        return Right(data);
            } else {
        return Left(AppFailure("user not found"));
      }
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  // for email verification
  Future<Either<AppFailure, String>> sentEmail({required String email}) async {
    try {
      print('email send $email');
      final res = await ClientService.post(path: "auth/sendEmailOTP", payload: {
        'email': email,
        'entity': 'driver',
      });
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        token = jsonDecode(res.body)["token"];
        if (token != null) {
          return Right(token!);
        } else {
          return Left(AppFailure("user not found"));
        }
      } else {
        return Left(AppFailure("user not found"));
      }
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  // for registering the driver
  Future<Either<AppFailure, dynamic>> registerDriver(
      {required UserModel user}) async {
    try {
      print('email otp ${user.emailToken}');
      Map<String, String> bodyData = {
        "full_name": user.name ?? '',
        "phone_number": user.phoneNumber ?? '',
        "phone_verified": user.isPhoneVerified.toString(),
        "license_number": user.licenseNumber ?? '',
        "license_expiry": user.licenseExpiryDate ?? '',
        "proof_of_identity_doc_type": user.proofOfIdentityDocType ?? '',
        "criminal_record_doc_expiry": user.criminalRecordExpiryDate ?? '',
        "fcm_token": user.driverFcmToken ?? '',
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
      await addFileIfNotNull(user.profilePicPath, 'profile_photo');
      await addFileIfNotNull(user.tvdeDriverPic, 'tevd_certificate');
      await addFileIfNotNull(user.driversLicense, 'license');
      await addFileIfNotNull(user.proofOfIdentity, 'proof_of_identity');
      await addFileIfNotNull(user.criminalRecord, 'criminal_records');

      log('payload is $bodyData');
      log('profile is ${user.profilePicPath}');
      log('tevd is ${user.tvdeDriverPic}');
      log('license is ${user.driversLicense}');
      log('proof is ${user.proofOfIdentity}');
      log('criminal is ${user.criminalRecord}');
      final res = await ClientService.multipartPost(
        path: "driver/register",
        head: {
          'auth_otp_token': user.emailToken!,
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
          return Right(driverData!);
        } else {
          return Left(AppFailure("user not found"));
        }
      } else {
        return Left(AppFailure("user not found"));
      }
    } catch (e) {
      return Left(AppFailure(e.toString()));
    }
  }

  // to logout the user
  static Future logout() async {
    await auth.signOut();
  }

  // check whether the user is logged in or not
  static Future<bool> isLoggedIn() async {
    var user = auth.currentUser;
    return user != null;
  }
}
