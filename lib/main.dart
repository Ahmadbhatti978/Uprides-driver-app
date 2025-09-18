import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:ui';
import 'package:background_locator_2/background_locator.dart';
import 'package:bold_driver/features/authentication/view/persona_failure_view.dart';
import 'package:bold_driver/features/authentication/view/persona_permanent_reject_view.dart';
import 'package:bold_driver/features/authentication/view/persona_success_view.dart';
import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/features/splash/view/get_started.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/firebase_options.dart';
import 'package:bold_driver/translations/translation.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:app_links/app_links.dart';
import 'package:intercom_flutter/intercom_flutter.dart';
import 'features/authentication/view/new_signup.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Handling a background message: ${message.notification}");
}

Future<void> main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await dotenv.load(fileName: ".env");
  await BackgroundLocator.initialize();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  await Intercom.instance.initialize(
    dotenv.env['INTERCOM_APP_ID'] ?? '',
    iosApiKey: dotenv.env['INTERCOM_IOS_API_KEY'] ?? '',
    androidApiKey: dotenv.env['INTERCOM_ANDROID_API_KEY'] ?? '',
  );
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await GetStorage.init();
  final authController = Get.put(AuthenticationController());

  if (Platform.isIOS) {
    bool hasPermission = await hasNotificationPermission();
    if (!hasPermission) {
      await FirebaseMessaging.instance.requestPermission();
    }
  }

  SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  ).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  StreamSubscription<Uri>? _linkSubscription;
  @override
  void initState() {
    super.initState();
    initDeepLinks();
  }

  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }

  Future<void> initDeepLinks() async {
    // Handle links
    _linkSubscription = AppLinks().uriLinkStream.listen((uri) {
      debugPrint('onAppLink: $uri');
      openAppLink(uri);
    });
  }

  void openAppLink(Uri uri) {
    if (uri.pathSegments.contains('register')) {
      final authController = Get.put(AuthenticationController());
      final String email = _tryDecodeBase64(uri.queryParameters['email'] ?? "");
      final String phone = _tryDecodeBase64(uri.queryParameters['phone'] ?? "");
      final String countryCode = _tryDecodeBase64(
          uri.queryParameters['countryCode'].toString().trim());

      authController.newSignupEmailController.text = email ?? "";
      authController.newSignupPhoneController.text = phone ?? "";
      Map<String, String> selectedCountry = countries.firstWhere(
        (country) => country['phone'] == countryCode,
        orElse: () => {}, // fallback if not found
      );
      authController.selectedPhoneCode.value = selectedCountry['phone'] ?? "";
      authController.selectedCountryCode.value = selectedCountry['code'] ?? "";
      _navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const NewSignup()),
      );
    }
    // if (uri.pathSegments.contains('verification-status')) {
    //   log('verification url');
    //   log('url parameters ${uri.queryParameters}');
    //   // final String inquiryId =
    //   //     _tryDecodeBase64(uri.queryParameters['inquiry-id'] ?? '');
    //   // final String referenceId =
    //   //     _tryDecodeBase64(uri.queryParameters['reference-id:'] ?? '');
    //   // final String subjectId =
    //   //     _tryDecodeBase64(uri.queryParameters['subject'] ?? '');
    //   final String? encodedStatus = uri.queryParameters['status'];
    //   final String status = encodedStatus != null && encodedStatus.isNotEmpty
    //       ? _tryDecodeBase64(encodedStatus)
    //       : '';
    //   log('status is $status');
    //   if (status == 'completed') {
    //     _navigatorKey.currentState?.pushAndRemoveUntil(
    //       MaterialPageRoute(
    //           builder: (_) => PersonaSuccessView(
    //                 userStatus: status,
    //               )),
    //       (Route<dynamic> route) => false,
    //     );
    //   } else if (status == 'failed' || status == 'declined') {
    //     _navigatorKey.currentState?.pushAndRemoveUntil(
    //       MaterialPageRoute(
    //           builder: (_) => PersonaSuccessView(
    //                 userStatus: status,
    //               )),
    //       (Route<dynamic> route) => false,
    //     );
    //   } else if (status == 'rejected') {
    //     _navigatorKey.currentState?.pushAndRemoveUntil(
    //       MaterialPageRoute(builder: (_) => const PersonaFailureView()),
    //       (Route<dynamic> route) => false,
    //     );
    //   } else {
    //     _navigatorKey.currentState?.pushAndRemoveUntil(
    //       MaterialPageRoute(builder: (_) => const PersonaPermanentRejectView()),
    //       (Route<dynamic> route) => false,
    //     );
    //   }
    // }
  }

  // Helper method to decode Base64 safely
  String _tryDecodeBase64(String encoded) {
    try {
      return utf8.decode(base64Url.decode(encoded));
    } catch (e) {
      debugPrint("Base64 decode failed: $e");
      return encoded; // fallback to original if decoding fails
    }
  }

  @override
  Widget build(BuildContext context) {
    final splashController = Get.put(SplashController());
    return LayoutBuilder(builder: (context, constraints) {
      return GetMaterialApp(
        title: 'UP Driver',
        navigatorKey: _navigatorKey,
        debugShowCheckedModeBanner: false,
        translations: AppTranslation(),
        locale: splashController.languageSelect.value,
        fallbackLocale: Locale('en', 'US'),
        theme: ThemeData(
          fontFamily: 'Red Hat Display',
          scaffoldBackgroundColor: Colors.white,
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
                maximumSize: Size(constraints.maxWidth - 15, 56),
                minimumSize: Size(constraints.maxWidth * .6, 56),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                backgroundColor: Colorx.primary,
                textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.1,
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 650.0)
                    ]),
                foregroundColor: Colors.white),
          ),
          iconButtonTheme: IconButtonThemeData(
            style: IconButton.styleFrom(
                backgroundColor: const Color.fromRGBO(245, 245, 245, 1)),
          ),
          inputDecorationTheme: InputDecorationTheme(
              hintStyle: const TextStyle(
                  fontSize: 16,
                  fontFamily: "Open",
                  fontWeight: FontWeight.w400,
                  fontVariations: <FontVariation>[FontVariation('wght', 420.0)],
                  color: Color.fromARGB(255, 221, 221, 221)),
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Color.fromARGB(255, 170, 170, 170), width: 1),
                borderRadius: BorderRadius.circular(8),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                    color: Color.fromARGB(255, 221, 221, 221), width: 1.2),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.black, width: 1.2),
                borderRadius: BorderRadius.circular(10),
              )),
          outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                  maximumSize: Size(constraints.maxWidth - 15, 52),
                  minimumSize: Size(constraints.maxWidth * .6, 50),
                  textStyle: const TextStyle(
                      fontSize: 16,
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 500.0)
                      ]),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  foregroundColor: Colors.black,
                  side: const BorderSide(
                      color: Color.fromRGBO(221, 221, 221, 1)))),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
                foregroundColor: Colors.black,
                textStyle: const TextStyle(
                    fontSize: 17,
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 400.0)
                    ])),
          ),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF18C4B8)),
          //     useMaterial3: true,
        ),
        home: const GetStarted(),
      );
    });
  }
}
