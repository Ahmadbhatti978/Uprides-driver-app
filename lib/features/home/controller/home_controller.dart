import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:math' as math;
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/home/model/active_trip_model.dart';
import 'package:bold_driver/features/home/model/afteraccept_normal_ride.dart';
import 'package:bold_driver/features/home/model/afterrideaccept_model.dart';
import 'package:bold_driver/features/home/model/driveranalytics_model.dart';
import 'package:bold_driver/features/home/model/earning_graph_model.dart';
import 'package:bold_driver/features/home/model/fuel_type_model.dart';
import 'package:bold_driver/features/home/model/heat_map_model.dart';
import 'package:bold_driver/features/home/model/invoice_model.dart';
import 'package:bold_driver/features/home/model/jumpstart_notification_model.dart';
import 'package:bold_driver/features/home/model/listings_city_model.dart';
import 'package:bold_driver/features/home/model/new_allisting_model.dart';
import 'package:bold_driver/features/home/model/new_assignedvehicle.dart';
import 'package:bold_driver/features/home/model/newdriveranalytics_model.dart';
import 'package:bold_driver/features/home/model/normal_ride_request.dart';
import 'package:bold_driver/features/home/model/organization_list_vehicle.dart'
    as organization;
import 'package:bold_driver/features/home/model/packagesnotificationride.dart';
import 'package:bold_driver/features/home/model/rental_conversation_model.dart';
import 'package:bold_driver/features/home/model/specific_listing_detail_model.dart';
import 'package:bold_driver/features/home/model/vehicle_model.dart';
import 'package:bold_driver/features/home/view/invoice_screen.dart';
import 'package:bold_driver/features/home/view/rental_chatscreen.dart';
import 'package:bold_driver/features/notifications/controller/notification_controller.dart';
import 'package:bold_driver/features/splash/model/splash_settings_model.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/cta_dialog/update_config.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gap/gap.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:just_audio/just_audio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:bold_driver/features/home/model/rideaccept_model.dart';
import 'package:get/get.dart';
import '../../../notification_service/notificationservice.dart';
import '../../../util/api/api_helper.dart';
import '../../../util/background_location/driver_location_service.dart';
import '../../../util/image_assets.dart';
import '../../authentication/model/driver_model.dart';
import '../model/afterpackageridemodel.dart';
import '../model/alllisting_model.dart';
import '../model/assignedListingVehicle_model.dart';
import '../model/fuelstation_model.dart';
import '../model/jumpstartconnection_notification_model.dart';
import '../view/specific_rental_view.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController with WidgetsBindingObserver {
  RxInt selectedIndex = 0.obs;
  IO.Socket? locationSocket;
  GoogleMapController? mapController;
  GoogleMapController? rideMapController;
  GoogleMapController? invoiceMapController;
  var initialPosition = const LatLng(37.7749, -122.4194).obs;
  var invoiceCurrentPosition = const LatLng(28.7041, 77.1025).obs;
  // marker and polyline variables for invoice map screen
  var invoicePolylines = <Polyline>{}.obs;
  var invoiceMarkers = <Marker>{}.obs;

  // San Francisco
  var markers = <Marker>{}.obs;
  var circles = <Circle>{}.obs;
  var rideMarkers = <Marker>{}.obs;
  var polylines = <Polyline>{}.obs;
  RxString driverStatus = 'OFFLINE'.obs;
  RxBool checkOnline = false.obs;
  RxDouble valueCheck = 0.0.obs;
  RxString tabBarSelection = 'Regular'.obs;
  AuthenticationController authenticationController =
      Get.put(AuthenticationController());
  NotificationController notificationController =
      Get.put(NotificationController());
  NotificationService notificationServices = NotificationService();
  StreamSubscription<Position>? positionStream;
  Rx<VehicleModel> vehicleInfo = VehicleModel().obs;
  var driverAnalytics = DriverAnalyticsModel().obs;

  // ride parameters for normal ride and packages ride and jumpstart and jumpstart connection
  Rx<RideAcceptedModel> currentNotificationRide = RideAcceptedModel().obs;
  Rx<AfterRideAcceptedModel> currentAcceptedRide = AfterRideAcceptedModel().obs;
  Rx<AfterPackageRideAcceptModel> currentAcceptedPackageRide =
      AfterPackageRideAcceptModel().obs;
  Rx<PackagesNotificationModel> packagesNotificationRide =
      PackagesNotificationModel().obs;
  Rx<JumpStartNotification> jumpstartNotificationRide =
      JumpStartNotification().obs;
  Rx<JumpStartConnectionNotification> jumpstartConnectionNotificationRide =
      JumpStartConnectionNotification().obs;

  // for fuelstation screen
  var gettingInfo = false.obs;
  var fuelStationData = FuelStationModel().obs;
  var listofTime = [].obs;

  // for fuelstation qr code
  final GlobalKey qrKey = GlobalKey();
  // QRViewController? controller;
  var scannedData = ''.obs;

  // for rentals/listings
  var allListings = AllListingsModel().obs;
  var specificListing = Listing().obs;
  GoogleMapController? vehicleLocationMapController;
  var vehiclePickupLocation = const LatLng(0, 0).obs;
  var vehiclePickupMarker = <Marker>{}.obs;
  var vehicleImages = [].obs;
  // for assigned listing vehicle
  var assignedVehicle = ApprovedListingModel().obs;

  // for documents tvde
  RxString tvdeDriverPic = ''.obs;
  RxBool isTvdeDriverFileFromPhone = false.obs;
  RxBool isTvdeDriverFileUploading = false.obs;
  // for documents driver licnese
  TextEditingController licenseNumber = TextEditingController();
  RxString licenseExpiryDate = ''.obs;
  RxString driversLicense = ''.obs;
  RxBool isDriverLicenseFileFromPhone = false.obs;
  RxBool isDriverLicenseFileUploading = false.obs;
  // for documents driver proof
  RxString proofOfIdentityDocType = ''.obs;
  RxString proofOfIdentity = ''.obs;
  RxBool isProofOfIdentityFromPhone = false.obs;
  RxBool isProofOfIdentityUploading = false.obs;
  // for documents criminal
  RxString criminalRecordExpiryDate = ''.obs;
  RxString criminalRecord = ''.obs;
  RxBool isCriminalFileFromPhone = false.obs;
  RxBool isCriminalFileUploading = false.obs;

  // new variables for new ui
  Rx<NewAssignedVehicle> newAssignedVehicle = NewAssignedVehicle().obs;
  Rx<NewGetAllListingVehicle> newGetAllListingVehicle =
      NewGetAllListingVehicle().obs;
  Rx<SpecificListingVehicleDetail> newSpecificListingVehicleDetail =
      SpecificListingVehicleDetail().obs;
  var requestRentalLoader = false.obs;
  var chatRentalLoader = false.obs;
  // rentals conversations variables
  var isLoadingOldMessages = false.obs;
  final ScrollController listingScrollController = ScrollController();
  var page = 1.obs;
  var limit = 10.obs; // Adjust as needed
  var conversationName = ''.obs;
  var conversationId = ''.obs;
  var conversationRecieverId = ''.obs;
  var conversationRecieverPic = ''.obs;
  Rx<RentalConversationModel> rentalConversationList =
      RentalConversationModel().obs;
  RxList<Result> groupedRentalConversationList = <Result>[].obs;

  // check app is in foreground or background
  var isAppInForeground = true.obs;
  // variables for normal ride
  var normalRideNotification = NormalRideRequest().obs;
  var afterAcceptNormalRide = AfterAcceptNormalRide().obs;

  // for rating variable and bottom sheet
  var rating = 0.obs;
  TextEditingController ratingController = TextEditingController();
  final RxBool isRateSheetOpen = false.obs;

  // timer for showing of request
  var timer = 30.obs;
  var isTimerEnded = false.obs;

  // variables to play sound
  RxBool isSoundPlay = false.obs;
  final AudioPlayer audioPlayer = AudioPlayer();

  // ride state booleans
  RxBool notAcceptedNotification = false.obs;
  RxBool gotRideNotification = false.obs;
  RxBool isNormalRide = false.obs;
  RxBool isRideAccepted = false.obs;
  RxBool isOnRouteDriver = false.obs;
  RxBool isDriverArrived = false.obs;
  RxBool isOTPValidate = false.obs;
  RxBool isOTPError = false.obs;
  RxString otpError = ''.obs;
  RxBool isOTPCorrect = false.obs;
  RxBool isRideStart = false.obs;
  RxBool isRideCompleted = false.obs;
  RxBool isJumpStart = false.obs;
  RxBool isJumpStartConnection = false.obs;
  Rx<LatLng> pickupLocation = const LatLng(37.7749, -122.4194).obs;
  Rx<LatLng> dropoffLocation = const LatLng(37.7749, -122.4194).obs;
  Rxn<LatLng> previousPosition = Rxn<LatLng>();
  Rxn<LatLng> carPreviousPosition = Rxn<LatLng>();

  // reasons of cancellation
  List<String> reasons = [
    "Smoking issue",
    "App or technical issue",
    "Traffic issue",
    "Customer asked to cancel",
    "Personal emergency",
    "Safety concern",
  ];
  var selectedReason = 'Smoking issue'.obs;

  // for expanding conatiner
  var isExpandedContainer = false.obs;
  var pagesLength = 1.obs;

  // for earning screen tab controller
  var selectedTab = 'Weekly'.obs;

  // boolean for price breakdown showing
  var dailyBreakdown = false.obs;
  var weeklyBreakdown = false.obs;
  var monthlyBreakdown = false.obs;

  // active trip id
  var activeTripId = ''.obs;

  // driver polyline encoded and eta(in seconds) and distance(in meters)
  var driverPolyline = ''.obs;
  var driverPolylineEta = 0.0.obs;
  var driverPolylineDistance = 0.0.obs;

  // for iterval of location updation and timer
  Timer? timerFunction;
  var timeoutInterval = 0.obs;

  // new variable which will be used for the all trip same everywhere
  Rx<ActiveTripModel> activeTripData = ActiveTripModel().obs;
  // variable for invoice of ride
  Rx<InvoiceModel> invoiceData = InvoiceModel().obs;

  // completer to handle driver location
  final Completer<void> initialPositionReady = Completer<void>();

  // initialize location unique id variable
  var locationUniqueIdCounter = 1.obs;

  // for earning section variable
  Rx<NewDriverAnalyticsModel> newDriverAnalytics =
      NewDriverAnalyticsModel().obs;
  Rx<DateTime> fromDate = DateTime.now().obs;
  Rx<DateTime> toDate = DateTime.now().obs;

  // for home screen earning section
  Rx<DateTime> homeFromDate = DateTime.now().obs;
  Rx<DateTime> homeToDate = DateTime.now().obs;
  Rx<NewDriverAnalyticsModel> homeDriverAnalytics =
      NewDriverAnalyticsModel().obs;

  // for earning graph data
  Rx<GraphDataModel> earningGraphData = GraphDataModel().obs;

  // for review box show
  RxBool isReviewBoxShow = false.obs;
  RxBool moreIssues = false.obs;
  var issuesList = [
    'Late arrival',
    'Food spill',
    'Smoking inside',
    'Bad attitude',
    'Verbal abuse',
    'Door slam',
    'Aggressive tone',
    'Luggage overload',
    'Route Dispute',
    'Forced route',
    'Spilled drink',
    'Pet mess',
    'Drunk Passenger',
    'Other',
    'Unsecured Child',
    'Uncooperative passenger',
  ].obs;
  RxList<String> selectedIssuesList = <String>[].obs;

  // for dropdown customs values on listings screen
  RxList<String> vehicleTypeOptions = ['Commission', 'Hire'].obs;
  RxnString selectedVehicleType = RxnString();
  RxList<String> fuelTypeOptions =
      ['Petrol', 'Diesel', 'Electric', 'Hybrid', 'Solar'].obs;
  RxnString selectedFuelType = RxnString();
  RxList<String> sortingOptions = ['Latest', 'Oldest'].obs;
  RxnString selectedSortOption = RxnString();
  RxList<String> areaListOptions = <String>[].obs;
  RxnString selectedAreaOption = RxnString();
  var listingsLoader = false.obs;

  // status loader for online and offline
  var statusLoader = false.obs;
  // accept organization loader
  var acceptOrganizationLoader = false.obs;
  // reject organization loader
  var rejectOrganizationLoader = false.obs;

  // button loader
  var buttonLoader = false.obs;
  // logout loader
  var logoutLoader = false.obs;
  // organization vehicle list loader
  var organizationVehicleLoading = false.obs;
  var switchOrganizationVehicleLoading = false.obs;
  var leaveOrganizationVehicleLoading = false.obs;
  var organizationVehiclePage = 1.obs;
  var organizationVehicleLimit = 10.obs;
  Rx<organization.OrganizationVehicleListModel> organizationVehicleListModel =
      organization.OrganizationVehicleListModel().obs;
  RxList<organization.Result> organizationVehicleListData =
      <organization.Result>[].obs;
  Rx<organization.Result> selectedVehicleForRide = organization.Result().obs;
  ScrollController organizationVehicleScrollController = ScrollController();

  RxnString eta = RxnString();
  RxnString km = RxnString();
  LatLng? pickupLatLngForETA;
  LatLng? dropOfLatLngForETA;

  Timer? pickupEtaTimer;
  Timer? dropOfEtaTimer;

  // timer for background location tracking
  Timer? backgroundLocationTimer;

  // for socket connection
  RxBool isSocketConnected = false.obs;

  // listing pagingation controller
  RxList<Results> listToDisplayRentals = <Results>[].obs;
  ScrollController listingPaginationController = ScrollController();
  var listingPaginationPage = 1.obs;
  var listingPaginationLimit = 10.obs;
  var loadMorePaginationLoader = false.obs;

  // prevent duplicate opening dialog
  var isCancelDialogOpen = false.obs;

  void startDropOfUpETATimer() {
    debugPrint("startDropOfUpETATimer: starts");
    dropOfLatLngForETA = dropoffLocation.value;
    dropOfEtaTimer?.cancel();

    dropOfEtaTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (dropOfLatLngForETA != null) {
        debugPrint("startDropOfUpETATimer: running after 10 sec");
        final result = await calculateEtaAndDistance(
            initialPosition.value, dropOfLatLngForETA!);

        if (result != null) {
          final etaSeconds = result['etaSeconds']!;
          final distanceMeters = result['distanceMeters']!;

          final minutes = etaSeconds ~/ 60;
          final seconds = etaSeconds % 60;
          final etaFormatted =
              '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

          final distanceKm = (distanceMeters / 1000).toStringAsFixed(2);

          eta.value = "$minutes";
          km.value = distanceKm;
          eta.refresh();
          km.refresh();
        }
      } else {
        dropOfEtaTimer?.cancel();
      }
    });
  }

  // when driver accept the ride and start en route
  void startPickUpETATimer() {
    debugPrint("startPickUpETATimer: starts");

    pickupLatLngForETA = pickupLocation.value;
    pickupEtaTimer?.cancel();

    pickupEtaTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (pickupLatLngForETA != null) {
        debugPrint("startPickUpETATimer: running after 10 sec");
        final result = await calculateEtaAndDistance(
            initialPosition.value, pickupLatLngForETA!);

        if (result != null) {
          final etaSeconds = result['etaSeconds']!;
          final distanceMeters = result['distanceMeters']!;

          final minutes = etaSeconds ~/ 60;
          final seconds = etaSeconds % 60;
          final etaFormatted =
              '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

          final distanceKm = (distanceMeters / 1000).toStringAsFixed(2);

          eta.value = "$minutes";

          km.value = distanceKm;
          eta.refresh();
          km.refresh();
        }
      } else {
        debugPrint("startPickUpETATimer: else canceled");
        pickupEtaTimer?.cancel();
      }
    });
  }

  void stopPickupEtaTimer() {
    debugPrint("startPickUpETATimer: stopPickupEtaTimer");
    pickupLatLngForETA = null;
    pickupEtaTimer?.cancel();
  }

  void stopDroOfEtaTimer() {
    debugPrint("startDropOfUpETATimer: stopDroOfEtaTimer");
    dropOfLatLngForETA = null;
    dropOfEtaTimer?.cancel();
  }

  void checkValues() {
    if (authenticationController.driverModel.value.id != null &&
        authenticationController.driverModel.value.id!.isNotEmpty) {
      tvdeDriverPic.value = authenticationController
              .driverModel.value.documents!.tevdCertificate!.url ??
          '';
      isTvdeDriverFileFromPhone.value = false;
      isTvdeDriverFileUploading.value = false;
      licenseNumber.text = authenticationController.driverModel.value.documents!
              .license!.attributes!.licenseNumber ??
          '';
      licenseExpiryDate.value = authenticationController.driverModel.value
                  .documents?.license?.attributes?.licenseExpiry !=
              null
          ? authenticationController
              .driverModel.value.documents!.license!.attributes!.licenseExpiry
              .toString()
          : '';
      driversLicense.value =
          authenticationController.driverModel.value.documents!.license!.url ??
              '';
      isDriverLicenseFileFromPhone.value = false;
      isDriverLicenseFileUploading.value = false;
      proofOfIdentityDocType.value = authenticationController.driverModel.value
              .documents!.proofOfIdentity!.attributes!.proofOfIdentityDocType ??
          '';
      proofOfIdentity.value = authenticationController
              .driverModel.value.documents!.proofOfIdentity!.url ??
          '';
      isProofOfIdentityFromPhone.value = false;
      isProofOfIdentityUploading.value = false;
      criminalRecordExpiryDate.value = authenticationController
                  .driverModel
                  .value
                  .documents
                  ?.criminalRecords
                  ?.attributes
                  ?.criminalRecordDocExpiry !=
              null
          ? authenticationController.driverModel.value.documents!
              .criminalRecords!.attributes!.criminalRecordDocExpiry!
              .toString()
          : '';
      criminalRecord.value = authenticationController
              .driverModel.value.documents!.criminalRecords!.url ??
          '';
      isCriminalFileFromPhone.value = false;
      isCriminalFileUploading.value = false;
    }
  }

  Future<void> checkActiveTrip() async {
    final tripId = authenticationController.box.read('rideId');
    if (tripId != null) {
      log('active trip id exists');
      activeTripId.value = tripId;
      activeTripId.refresh();
    }
  }

  Future<void> checkTimeoutInterval() async {
    final timeout = authenticationController.box.read('timeoutInterval');
    if (timeout != null) {
      log('✅ Timeout exists');
      timeoutInterval.value = timeout;
    } else {
      log('⛔ Timeout not found — defaulting to 10 seconds');
      timeoutInterval.value = 10; // Set default timeout
    }
    timeoutInterval.refresh();
  }

  Future<void> getDriverCache() async {
    final driverOnline = authenticationController.box.read('isOnline');
    if (driverOnline != null && driverOnline == true) {
      log('driver status ===== $driverOnline');
      driverStatus.value = 'ONLINE';
      driverStatus.refresh();
    } else {
      log('driver status ===== $driverOnline');
      driverStatus.value = 'OFFLINE';
      driverStatus.refresh();
    }
  }

  showRideRequest(String rideId) async {
    polylines.clear();
    rideMarkers.clear();
    driverPolyline.value = '';
    driverPolyline.refresh();
    driverPolylineEta.value = 0.0;
    driverPolylineEta.refresh();
    driverPolylineDistance.value = 0.0;
    driverPolylineDistance.refresh();
    activeTripId.value = rideId;
    activeTripId.refresh();
    await tripStatusApi(rideId: activeTripId.value);
  }

  @override
  void onInit() async {
    WidgetsBinding.instance.addObserver(this);
    log('driver access token ==== ${authenticationController.accessToken.value}');
    Settings? settings =
        authenticationController.getDriverSettings.value.data?.settings;
    if (settings != null) {
      log('settings ==== ${settings.toJson()}');
      print('settings ==== ${settings.toJson()}');
      checkAppUpdate(isDriver: true, settings: settings);
    }
    Map<String, dynamic> headers = {
      'authorization': authenticationController.accessToken.value,
      'entity': 'driver',
    };
    locationSocket = IO.io(
      locationWebSocketBaseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setExtraHeaders(headers)
          .enableForceNew()
          .build(),
    );
    log('location socket url ==== $locationWebSocketBaseUrl');
    locationSocket?.onConnect((_) {
      print('location socket connect');
      isSocketConnected.value = true;
      isSocketConnected.refresh();
    });

    locationSocket?.onDisconnect((_) {
      print('location socket disconnect');
      isSocketConnected.value = false;
      isSocketConnected.refresh();
    });

    // Listen for generic errors
    locationSocket!.on('on_error', (data) {
      log('location socket error == $data');
    });

    // 📥 Listen for new trip requests
    final driverId = authenticationController.newDriverModel.value.id;
    locationSocket?.on('get_new_request_$driverId', (data) {
      log('🚗 driver new request info ==== $data');

      if (data != null && data['ride_id'] != activeTripId.value) {
        print("🟢 show with Socket");
        showRideRequest(data['ride_id'] ?? "");
      } else {
        print("⚪️ show with Socket: Missed or duplicate");
      }
    });

    await Future.wait([
      getDriverCache(),
      checkActiveTrip(),
      checkTimeoutInterval(),
    ]);

    await _determinePosition();

    // 🔒 Wait until initialPosition is set before proceeding
    await initialPositionReady.future;

    print(
        'active initial position is ${initialPosition.value.latitude}, ${initialPosition.value.longitude}');
    notificationServices.firebaseInit();
    notificationServices.setupInteractMessage();

    // 📦 Handle offline payloads
    final raw = authenticationController.storageBox.read('unsent_payloads');
    final unsentPayloads = (raw is List)
        ? raw.whereType<Map>().map((e) => Map<String, dynamic>.from(e)).toList()
        : <Map<String, dynamic>>[];

    log('📦 Found ${unsentPayloads.length} unsent location payloads');

    if (activeTripId.value.isNotEmpty) {
      if (unsentPayloads.isNotEmpty) {
        final result = await offlineLocationSend(
          rideId: activeTripId.value,
          offlineLocation: unsentPayloads,
        );

        if (result) {
          authenticationController.storageBox.remove('unsent_payloads');
        }

        locationUniqueIdCounter.value = unsentPayloads.length + 1;
        locationUniqueIdCounter.refresh();
      }

      await tripStatusApi(rideId: activeTripId.value);
    } else {
      log('🚫 active trip id is empty');
    }

    // 🔊 Audio Setup
    await Future.wait([
      audioPlayer.setAudioSource(AudioSource.asset(audioSound)),
      audioPlayer.setLoopMode(LoopMode.one),
    ]);

    ever(isSoundPlay, (bool play) {
      if (play) {
        audioPlayer.play();
      } else {
        audioPlayer.pause();
        print('isSoundPlay FALSE: Attempting to pause sound via AudioService.');
      }
    });

    // 📊 Fetch analytics, version in parallel
    await Future.wait([
      getHomeDriverAnalytics(homeFromDate.value, homeToDate.value),
      updateVersionConfiguration(),
    ]);

    initActiveTripListener();
    initActiveTimerListener();

    listingScrollController.addListener(_scrollListener);
    listingPaginationController.addListener(scrollListener);
    organizationVehicleScrollController
        .addListener(organizationVehicleScrollListener);

    super.onInit();
  }

  void organizationVehicleScrollListener() async {
    if (organizationVehicleScrollController.position.pixels >=
        organizationVehicleScrollController.position.maxScrollExtent) {
      print("Reached bottom of the organization vehicle");
      if (organizationVehicleListModel.value.vehicles?.isNextPage == true) {
        organizationVehiclePage.value += 1;
        await getOrganizationVehicleList(
          page: organizationVehiclePage.value,
        );
      }
    }
  }

  Future<Position?> getLastStoredLocation() async {
    // It's good practice to check if location services are enabled
    // and if permissions are granted, though getLastKnownPosition
    // might still return a value even if not currently enabled/granted.
    // However, for reliable future use, these checks are crucial.
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('❌ Location services are disabled.');
        return null; // early exit, or show dialog to user
      }

      // Check current permission
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        // Request permission (only once here)
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('❌ Location permission denied by user.');
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('❌ Location permission permanently denied.');
        return null;
      }

      // Now safe to get location
      final position = await Geolocator.getLastKnownPosition();

      if (position != null) {
        print(
            '✅ Last Known Location: ${position.latitude}, ${position.longitude}');
        initialPosition.value = LatLng(position.latitude, position.longitude);
        if (!initialPositionReady.isCompleted) {
          initialPositionReady.complete(position);
        }
      } else {
        print('⚠️ No last known location available.');
      }

      return position;
    } catch (e) {
      print('🚨 Error getting last known location: $e');
      return null;
    }
  }

  void scrollListener() async {
    if (listingPaginationController.position.pixels >=
        listingPaginationController.position.maxScrollExtent) {
      print("Reached bottom of the listing");
      if (newGetAllListingVehicle.value.isNextPage == true) {
        print(
            "Reached bottom of the listing ${newGetAllListingVehicle.value.isNextPage}");

        listingPaginationPage.value += 1;
        listingPaginationLimit.value = 10;

        await getMoreRentalsListing(
            page: listingPaginationPage.value,
            limit: listingPaginationLimit.value,
            vehicleType: selectedVehicleType.value,
            city: selectedAreaOption.value,
            fuelType: selectedFuelType.value,
            sortBy: selectedSortOption.value);
      }
    }
  }

  void _handleDriverStatusChange(String status) {
    if (status == 'ONLINE') {
      // Cancel existing timer if any
      timerFunction?.cancel();

      log('⛔ Timer started because driver is online.');

      timerFunction = Timer.periodic(
        Duration(seconds: timeoutInterval.value),
        (timer) {
          log('timer === ${timer.tick}');

          String locationUniqueId = "0";
          if (activeTripId.value.isNotEmpty) {
            locationUniqueId = locationUniqueIdCounter.value.toString();
          }

          final payload = activeTripId.value.isNotEmpty
              ? {
                  "ride_id": activeTripId.value,
                  "longitude": initialPosition.value.longitude,
                  "latitude": initialPosition.value.latitude,
                  "location_timestamp":
                      (DateTime.now().millisecondsSinceEpoch ~/ 1000)
                          .toString(),
                  "location_unique_id": locationUniqueId,
                }
              : {
                  "longitude": initialPosition.value.longitude,
                  "latitude": initialPosition.value.latitude,
                  "location_timestamp":
                      (DateTime.now().millisecondsSinceEpoch ~/ 1000)
                          .toString(),
                  "location_unique_id": "0",
                };

          if (activeTripId.value.isNotEmpty) {
            List<Map<String, dynamic>> unsentPayloads = authenticationController
                    .storageBox
                    .read('unsent_payloads')
                    ?.cast<Map<String, dynamic>>() ??
                [];

            unsentPayloads.add(payload);
            authenticationController.storageBox
                .write('unsent_payloads', unsentPayloads);
          }
          log('payload === $payload');

          locationSocket!.emitWithAck(
            'location_update',
            payload,
            ack: (response) {
              if (response != null && response['status'] == 'ok') {
                print("✅ Location Update Acknowledged: $response");
                if (activeTripId.value.isNotEmpty) {
                  print("✅ Removing location payload");
                  // Remove the stored payload if ack is OK
                  List<Map<String, dynamic>> stored = authenticationController
                          .storageBox
                          .read('unsent_payloads')
                          ?.cast<Map<String, dynamic>>() ??
                      [];

                  stored.removeWhere(
                      (p) => p['location_unique_id'] == locationUniqueId);

                  authenticationController.storageBox
                      .write('unsent_payloads', stored);

                  // Increment only if acknowledged
                  locationUniqueIdCounter++;
                }
              } else {
                print("⚠️ No Acknowledgment Received!");
              }
            },
          );
        },
      );
    } else {
      if (timerFunction != null) {
        timerFunction!.cancel();
        timerFunction = null;
      }
      log('⛔ Timer stopped because driver is offline.');
    }
  }

  void initActiveTimerListener() {
    if (driverStatus.value == 'ONLINE') {
      // Optionally, run once immediately on init
      _handleDriverStatusChange(driverStatus.value);
    }
    // Listen for driverStatus changes reactively
    ever<String>(driverStatus, (status) {
      _handleDriverStatusChange(status);
    });
  }

  void initActiveTripListener() {
    // Check for cached value right away
    if (activeTripId.value.isNotEmpty) {
      _startListeningToRide(activeTripId.value);
    }

    // Also listen for future updates
    ever(activeTripId, (String id) {
      debugPrint('active trip id is $id');
      if (id.isNotEmpty) {
        _startListeningToRide(id);
      }
    });
  }

  void _startListeningToRide(String id) {
    // Remove any existing listener for this event
    locationSocket!.off('ride_$id');

    // Add a fresh listener
    locationSocket!.on('ride_$id', (data) async {
      debugPrint('✅ location socket received: $data');
      if (data != null && data['is_ride_updated'] == true) {
        debugPrint('✅ ride updated');
        await tripStatusApi(rideId: id);
      }
    });
  }

  void _scrollListener() async {
    if (listingScrollController.position.userScrollDirection ==
            ScrollDirection.forward &&
        listingScrollController.position.pixels <=
            listingScrollController.position.minScrollExtent + 100 &&
        !isLoadingOldMessages.value) {
      // Load older messages
      if (rentalConversationList.value.messages!.isNextPage == true) {
        isLoadingOldMessages.value = true; // Prevent multiple API calls
        page.value += 1;
        limit.value = 10;
        await getOldMessages(
            conversationId.value, page.value, limit.value, 'desc', false);
        isLoadingOldMessages.value = false; // Reset loading state
      }
    }
  }

  Future<bool> updateVersionConfiguration() async {
    try {
      final PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String version = packageInfo.version;
      var bodyData = {
        "app_version": version,
        "device_type": Platform.isAndroid ? "ANDROID" : "IOS",
      };
      print('update app version configuration body Data ===$bodyData');

      final res = await ClientService.patch(
        path: "provider/settings",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: bodyData,
      );
      print('update app version configuration body ===${res.body.toString()}');
      print(
          'update app version configuration status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Session Expired.');
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on updating app version');
        return false;
      }
    } catch (e) {
      print('Error update app version status ${e.toString()}');
      return false;
    }
  }

  void scrollToBottom() {
    if (listingScrollController.hasClients) {
      listingScrollController
          .jumpTo(listingScrollController.position.maxScrollExtent);
    }
  }

  // function to check state of app whether it is in background or foreground
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    switch (state) {
      case AppLifecycleState.resumed:
        final prefs = await SharedPreferences.getInstance();
        prefs.setString('accessToken', '');
        prefs.setString('rideId', '');
        stopDriverLocationTracking();
        isAppInForeground.value = true;
        print("App is in Foreground");
        if (isTimerEnded.value) {
          log('⛔ Timer ended due to app going into background.');
          isSoundPlay.value = false;
          isTimerEnded.value = false;
        }
        if (authenticationController.accessToken.value.isNotEmpty) {
          await authenticationController.getDriverInfo();
          await getDriverCache();
        }

        final backgroundRideData =
            authenticationController.storageBox.read('backgroundRideData') ??
                '';
        final backgroundRideId =
            authenticationController.storageBox.read('backgroundRideId') ?? '';
        if (backgroundRideData.toString().isNotEmpty &&
            backgroundRideId.toString().isNotEmpty) {
          log('Active Trip ID in background set is ${backgroundRideData.toString()}');
          final decodedData = jsonDecode(backgroundRideData);
          log('Active Trip ID status in background set is ${decodedData['status']}');

          activeTripData.value = ActiveTripModel.fromJson(decodedData);
          activeTripData.refresh();
          log('Active Trip ID in background set is ${activeTripData.value.data?.status}');
          activeTripId.value = backgroundRideId.toString() ?? '';
          activeTripId.refresh();
          final now = DateTime.now();
          final tripData = activeTripData.value.data;
          if (tripData?.requestedAt != null &&
              tripData?.timeLeftToRespond != null) {
            final createdAt = tripData!.requestedAt!.toLocal();
            final leftToRespondSeconds = tripData.timeLeftToRespond!;
            final elapsedSeconds = now.difference(createdAt).inSeconds;
            final remainingSeconds = leftToRespondSeconds - elapsedSeconds;

            debugPrint('⏳ Created at: $createdAt');
            debugPrint('⏳ Time left to respond: $leftToRespondSeconds seconds');
            debugPrint('⏳ Elapsed: $elapsedSeconds seconds');
            debugPrint('⏳ Remaining: $remainingSeconds seconds');

            if (remainingSeconds > 0) {
              final rideRequest = tripData.rideRequest;
              final pickupCoords = rideRequest?.pickupLocation?.coordinates;
              final dropoffPolyline = tripData.pickUpToDropOffPolyline;
              final stops = rideRequest?.optimizedStops ?? [];

              if (pickupCoords != null &&
                  pickupCoords.length == 2 &&
                  dropoffPolyline != null &&
                  polylines.isEmpty &&
                  rideMarkers.isEmpty) {
                final pickupLatLng = LatLng(pickupCoords[1], pickupCoords[0]);

                // Run async-heavy operations in parallel
                final results = await Future.wait([
                  getRouteCoordinates([initialPosition.value, pickupLatLng]),
                  Future.value(decodePoly(dropoffPolyline)),
                  calculateEtaAndDistance(initialPosition.value, pickupLatLng),
                  getEncodedRouteCoordinates(
                      [initialPosition.value, pickupLatLng]),
                ]);

                final driverToPickupRoute = results[0] as List<LatLng>;
                final dropoffRoute = results[1] as List<LatLng>;
                final etaDistance = results[2] as Map<String, dynamic>?;
                final encodedDriverPolyline = results[3] as String;

                driverPolyline.value = encodedDriverPolyline;
                driverPolyline.refresh();

                if (etaDistance != null) {
                  driverPolylineEta.value =
                      etaDistance['etaSeconds']?.toDouble() ?? 0.0;
                  driverPolylineEta.refresh();
                  driverPolylineDistance.value =
                      etaDistance['distanceMeters']?.toDouble() ?? 0.0;
                  driverPolylineDistance.refresh();
                }

                if (stops.isNotEmpty) {
                  for (var i = 0; i < stops.length; i++) {
                    final stop = stops[i];
                    final location = stop.location;

                    if (location?.latitude != null &&
                        location?.longitude != null) {
                      rideMarkers.add(
                        Marker(
                          markerId: MarkerId('stop_point_${i + 1}'),
                          position:
                              LatLng(location!.latitude!, location.longitude!),
                          infoWindow: InfoWindow(title: "Stop Point ${i + 1}"),
                          icon: AssetMapBitmap(
                            directionIcon.length > i
                                ? directionIcon[i]
                                : directionIcon.first,
                            height: 20,
                          ),
                        ),
                      );
                    }
                  }
                }

                if (driverToPickupRoute.isNotEmpty && dropoffRoute.isNotEmpty) {
                  final driverPolyline = Polyline(
                    polylineId: const PolylineId('driver_to_pickup'),
                    points: driverToPickupRoute,
                    color: Colorx.primary,
                    width: 10,
                  );

                  final dropPolyline = Polyline(
                    polylineId: const PolylineId('pickup_to_dropoff'),
                    points: dropoffRoute,
                    color: Color.fromRGBO(119, 119, 119, 1),
                    width: 10,
                  );

                  rideMarkers.add(Marker(
                    markerId: const MarkerId('driver_location'),
                    position: initialPosition.value,
                    infoWindow: const InfoWindow(title: "Driver Location"),
                    icon: AssetMapBitmap(carImage, height: 80),
                  ));

                  rideMarkers.add(Marker(
                    markerId: const MarkerId('pickup_location'),
                    position: pickupLatLng,
                    infoWindow: const InfoWindow(title: "Pickup Location"),
                    icon: AssetMapBitmap(pickupStart, height: 20),
                  ));

                  rideMarkers.add(Marker(
                    markerId: const MarkerId('dropoff_location'),
                    position: dropoffRoute.last,
                    infoWindow: const InfoWindow(title: "Dropoff Location"),
                    icon: AssetMapBitmap(dropoffEnd, height: 20),
                  ));

                  polylines.addAll([driverPolyline, dropPolyline]);
                  polylines.refresh();
                  update(); // Update the UI
                }
              }

              navigationToSpecificScreen(
                tripData.timeLeftToRespond ?? 0,
                tripData.status,
              );
            } else {
              authenticationController.storageBox.remove('backgroundRideData');
              authenticationController.storageBox.remove('backgroundRideId');
              if (isSoundPlay.value) {
                isSoundPlay.value = false;
                isSoundPlay.refresh();
              }

              if (!isAppInForeground.value) {
                isTimerEnded.value = true;
              }

              if (isRideAccepted.value) return;

              notAcceptedNotification.value = false;
              gotRideNotification.value = false;

              if (isTimerEnded.value) {
                locationSocket?.off('ride_${activeTripId.value}');
                activeTripId.value = '';
                activeTripId.refresh();
                isTimerEnded.value = false;
              }
              await Future.doWhile(() async {
                if (isRideAccepted.value || isTimerEnded.value) {
                  return false;
                }
                debugPrint(
                    "⏳ Waiting... checking if loader is still active (${buttonLoader.value})");
                await Future.delayed(const Duration(milliseconds: 200));
                return buttonLoader.value;
              });

              if (isRideAccepted.value || isTimerEnded.value) {
                return;
              }

              Future.delayed(const Duration(seconds: 2), () {
                if (isRideAccepted.value || isTimerEnded.value) {
                  return;
                }

                if (buttonLoader.value) return;

                acceptNormallRide(
                  rideReqId: activeTripId.value,
                  isAccept: false,
                  isTimeOut: true,
                  eta: 0.0,
                  distance: 0.0,
                ).then((value) {
                  locationSocket?.off('ride_${activeTripId.value}');
                  activeTripId.value = '';
                  activeTripId.refresh();
                  debugPrint('✅ ride rejected and socket off ');
                  notAcceptedNotification.value = false;
                  gotRideNotification.value = false;
                });
              });
            }
          }
        } else {
          authenticationController.storageBox.remove('backgroundRideId');
          authenticationController.storageBox.remove('backgroundRideData');
        }

        backgroundLocationTimer?.cancel();
        backgroundLocationTimer = null;

        ever(isSoundPlay, (bool play) {
          if (play) {
            audioPlayer.play();
          } else {
            audioPlayer.pause();
            print(
                'isSoundPlay FALSE: Attempting to pause sound via AudioService.');
          }
        });
        // Settings? settings =
        //     authenticationController.getDriverSettings.value.data?.settings;
        // if (settings != null) {
        //   log('settings ==== ${settings.toJson()}');
        //   print('settings ==== ${settings.toJson()}');
        //   checkAppUpdate(isDriver: true, settings: settings);
        // }

        print("app in resumed");
        break;
      case AppLifecycleState.inactive:
        print("app in inactive");
        break;
      case AppLifecycleState.paused:

        // audioPlayer.pause();
        // audioPlayer.dispose();
        isAppInForeground.value = false;
        print("App is in Background");

        backgroundLocationTimer =
            Timer.periodic(const Duration(seconds: 1), (timer) {
          // place the above code here
          // and cancel timer when ride ends
          if (activeTripId.isNotEmpty) {
            final now = DateTime.now();
            final tripData = activeTripData.value.data;
            if (tripData != null) {
              final encodedTripData = jsonEncode(activeTripData.value);
              authenticationController.storageBox
                  .write('backgroundRideData', encodedTripData);
              authenticationController.storageBox
                  .write('backgroundRideId', activeTripId.value);
              debugPrint(
                  '⏳ background set activeTripData at: $encodedTripData');
            }

            if (tripData?.requestedAt != null &&
                tripData?.timeLeftToRespond != null) {
              final createdAt = tripData!.requestedAt!.toLocal();
              final leftToRespondSeconds = tripData.timeLeftToRespond!;
              final elapsedSeconds = now.difference(createdAt).inSeconds;
              final remainingSeconds = leftToRespondSeconds - elapsedSeconds;

              debugPrint('⏳ Created at: $createdAt');
              debugPrint(
                  '⏳ Time left to respond: $leftToRespondSeconds seconds');
              debugPrint('⏳ Elapsed: $elapsedSeconds seconds');
              debugPrint('⏳ Remaining: $remainingSeconds seconds');

              if (remainingSeconds > 0) {
                debugPrint('⏳ keep the timer $remainingSeconds');
                if (audioPlayer.playing == false) {
                  audioPlayer.play();
                }
              } else {
                debugPrint('⏳ ride need to cancel ============');
                backgroundLocationTimer?.cancel();
                backgroundLocationTimer = null;

                authenticationController.storageBox
                    .remove('backgroundRideData');

                if (isSoundPlay.value) {
                  isSoundPlay.value = false;
                  isSoundPlay.refresh();
                }

                if (!isAppInForeground.value) {
                  isTimerEnded.value = true;
                }

                if (isRideAccepted.value) return;

                notAcceptedNotification.value = false;
                gotRideNotification.value = false;

                if (isTimerEnded.value) {
                  locationSocket?.off('ride_${activeTripId.value}');
                  activeTripId.value = '';
                  activeTripId.refresh();
                  isTimerEnded.value = false;
                }
              }
            }
          }
        });

        if (driverStatus.value == 'ONLINE') {
          final prefs = await SharedPreferences.getInstance();
          prefs.setString(
              'accessToken', authenticationController.accessToken.value);
          prefs.setString('rideId', activeTripId.value);
          startDriverLocationTracking();
        }

        if (isTimerEnded.value) {
          log('⛔ Timer ended due to app going into background.');
          isSoundPlay.value = false;
          isTimerEnded.value = false;
        }

        // Cancel the timer to stop emitting locations
        if (timerFunction != null) {
          timerFunction!.cancel();
          timerFunction = null;
          log('⛔ Timer stopped due to app going into background.');
        }
        print("app in paused");
        break;
      case AppLifecycleState.detached:
        if (activeTripId.value.isEmpty) {
          stopDriverLocationTracking();
        }
        print("app in detached");
        break;
      case AppLifecycleState.hidden:
        print("app in hidden");
        break;
    }
  }

  void checkDistance() {
    final double distance = Geolocator.distanceBetween(
      initialPosition.value.latitude,
      initialPosition.value.longitude,
      pickupLocation.value.latitude,
      pickupLocation.value.longitude,
    );
    if (distance <= 350.00) {
      log('350 meters remaining');
      isDriverArrived.value = true;
      isDriverArrived.refresh();
    } else {
      log('more than 350 meters remaining');
    }
  }

  void checkDistanceDropoff() {
    final double distance = Geolocator.distanceBetween(
      initialPosition.value.latitude,
      initialPosition.value.longitude,
      dropoffLocation.value.latitude,
      dropoffLocation.value.longitude,
    );
    if (distance <= 350.00) {
      log('drop off less than 350 meters');
      isRideCompleted.value = true;
      isRideCompleted.refresh();
    } else {
      log('drop off more than 350 meters');
    }
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void onRideMapCreated(GoogleMapController controller) {
    rideMapController = controller;
    update();
  }

  Future<BitmapDescriptor> createCustomMarkerIcon(String assetName) async {
    return await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(),
      assetName,
    );
  }

  _determinePosition() async {
    _tickerProvider = _TickerProvider();
    _carMoveController = AnimationController(
      vsync: _tickerProvider,
      duration: const Duration(milliseconds: 800),
    );
    // Test if location services are enabled.
    bool granted = await requestLocationAlways();

    log('granted in _determinePosition === $granted');
    if (!granted) {
      debugPrint("Location permission not granted. Cannot continue.");
      return;
    }

    positionStream = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.bestForNavigation,
      distanceFilter: 1,
    )).listen((Position position) async {
      print('longitude is ${position.longitude}');
      print('latitude is ${position.latitude}');
      final LatLng pos = LatLng(position.latitude, position.longitude);
      getHeatMap(pos);

      /// Only complete the first time actual position is received
      if (!initialPositionReady.isCompleted) {
        initialPositionReady.complete();
      }

      initialPosition.value = pos;
      initialPosition.refresh();
      double bearing = 0.0;
      if (carPreviousPosition.value != null) {
        bearing = getBearing(carPreviousPosition.value!, pos);
      }
      carPreviousPosition.value = pos;

      markers.clear();
      markers.add(Marker(
        markerId: const MarkerId('car_marker'),
        position: pos,
        icon: AssetMapBitmap(carImage, height: 80),
        rotation: bearing,
        flat: true,
        anchor: const Offset(0.5, 0.5),
        infoWindow: const InfoWindow(
          title: 'Car Location',
          snippet: 'Real-time position',
        ),
      ));
      circles.removeWhere((c) => c.circleId.value == 'radiusCircle');
      circles.add(
        Circle(
          circleId: const CircleId('radiusCircle'),
          center: pos,
          radius: 100,
          fillColor: Color(0xff18C4B8).withOpacity(0.2),
          strokeColor: Color(0xff18C4B8),
          strokeWidth: 2,
        ),
      );

      if (driverStatus.value == 'ONLINE') {
        final payload = activeTripId.value.isNotEmpty
            ? {
                "ride_id": activeTripId.value,
                "longitude": initialPosition.value.longitude,
                "latitude": initialPosition.value.latitude,
                "location_timestamp":
                    (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
                "location_unique_id": "0",
              }
            : {
                "longitude": initialPosition.value.longitude,
                "latitude": initialPosition.value.latitude,
                "location_timestamp":
                    (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
                "location_unique_id": "0",
              };
        log('payload === $payload');

        locationSocket?.emitWithAck(
          'location_update',
          payload,
          ack: (response) {
            if (response != null) {
              print("✅ Location Update Acknowledged: $response");
            } else {
              print("⚠️ No Acknowledgment Received!");
            }
          },
        );
      }

      if (isRideAccepted.value &&
          pickupLocation.value.latitude != 0.0 &&
          pickupLocation.value.longitude != 0.0) {
        checkDistance();
      }

      if (isRideStart.value &&
          dropoffLocation.value.latitude != 0.0 &&
          dropoffLocation.value.longitude != 0.0) {
        checkDistanceDropoff();
      }

      if ((isRideAccepted.value || isRideStart.value) && polylines.isNotEmpty) {
        moveCarToNewPosition(pos);
      }

      if (mapController != null) {
        try {
          mapController!.animateCamera(CameraUpdate.newLatLng(pos));
        } catch (e) {
          debugPrint("animateCamera failed: $e");
        }
      }
      if (rideMapController != null) {
        try {
          rideMapController!.animateCamera(CameraUpdate.newLatLng(pos));
        } catch (e) {
          debugPrint("animateCamera failed: $e");
        }
      }
    });
  }

  late AnimationController _carMoveController;
  late _TickerProvider _tickerProvider;

  void initCarAnimation(TickerProvider vsync) {
    _carMoveController = AnimationController(
        vsync: vsync, duration: const Duration(milliseconds: 800));
  }

  void disposeCarAnimation() {
    _carMoveController.dispose();
  }

  void trimPassedRoutePointsGradually(LatLng currentPosition,
      {double trimThresholdMeters = 5}) {
    if (polylines.isEmpty) {
      debugPrint("❌ No polyline available.");
      return;
    }

    final updatedPolylines = <Polyline>{};
    int totalBefore = polylines.fold(0, (sum, p) => sum + p.points.length);
    int totalTrimmed = 0;

    for (final poly in polylines) {
      final points = poly.points;
      if (points.length < 2) continue;

      // 1. Find closest point index to currentPosition
      int closestIndex = 0;
      double minDistance = double.infinity;

      for (int i = 0; i < points.length; i++) {
        final distance = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          points[i].latitude,
          points[i].longitude,
        );

        if (distance < minDistance) {
          minDistance = distance;
          closestIndex = i;
        }
      }

      // 2. Keep all points from closestIndex forward
      final trimmedPoints = points.sublist(closestIndex);

      totalTrimmed += closestIndex;

      if (trimmedPoints.length >= 2) {
        updatedPolylines.add(poly.copyWith(pointsParam: trimmedPoints));
      }

      debugPrint(
          "🔍 Closest point index: $closestIndex | Distance: ${minDistance.toStringAsFixed(2)} m");
    }

    polylines.value = updatedPolylines;

    int totalAfter = polylines.fold(0, (sum, p) => sum + p.points.length);

    debugPrint("🚗 Polyline Trim Summary:");
    debugPrint("• current position latlng: $currentPosition");
    debugPrint("• Total before trim: $totalBefore");
    debugPrint("• Points trimmed (passed): $totalTrimmed");
    debugPrint("• Remaining points: $totalAfter");

    if (polylines.isNotEmpty && polylines.first.points.isNotEmpty) {
      final first = polylines.first.points.first;
      debugPrint(
          "📍 First point after trim: ${first.latitude}, ${first.longitude}");
    }
  }

  Future<void> moveCarToNewPosition(LatLng newPosition) async {
    final prev = previousPosition.value;
    if (prev == null) {
      previousPosition.value = newPosition;
      _updateDriverMarker(newPosition, 0);
      return;
    }

    final bearing = getBearing(prev, newPosition);

    final tween = LatLngTween(begin: prev, end: newPosition)
        .chain(CurveTween(curve: Curves.easeInOut));

    final animation = _carMoveController.drive(tween);
    _carMoveController.reset();

    animation.addListener(() {
      final pos = animation.value;
      _updateDriverMarker(pos, bearing);
    });

    animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        previousPosition.value = newPosition;
        trimPassedRoutePointsGradually(newPosition);
      }
    });

    await _carMoveController.forward();
  }

  void _updateDriverMarker(LatLng position, double bearing) {
    rideMarkers.removeWhere((m) => m.markerId.value == 'driver_location');

    rideMarkers.add(
      Marker(
        markerId: const MarkerId('driver_location'),
        position: position,
        icon: AssetMapBitmap(carImage, height: 80),
        rotation: bearing,
        anchor: const Offset(0.5, 0.5),
        flat: true,
      ),
    );

    rideMarkers.refresh();
  }

  double getBearing(LatLng from, LatLng to) {
    return Geolocator.bearingBetween(
      from.latitude,
      from.longitude,
      to.latitude,
      to.longitude,
    );
  }

  @override
  void onClose() {
    if (locationSocket != null) {
      log('location socket disconnected');
      if (activeTripId.value.isNotEmpty) {
        locationSocket?.off('ride_${activeTripId.value}');
      }
      locationSocket?.off(
          'get_new_request_${authenticationController.newDriverModel.value.id}');
      locationSocket?.disconnect();
      locationSocket?.dispose();
      locationSocket = null;
    }
    if (positionStream != null) {
      log('disposed');
      positionStream?.cancel();
      positionStream = null;
    }
    stopPickupEtaTimer();
    stopDroOfEtaTimer();
    WidgetsBinding.instance.removeObserver(this);
    _carMoveController.dispose();
    _tickerProvider.dispose();
    listingScrollController.removeListener(_scrollListener);
    listingScrollController.dispose();
    organizationVehicleScrollController
        .removeListener(organizationVehicleScrollListener);
    organizationVehicleListData.clear();
    listingPaginationController.dispose();
    mapController?.dispose();

    audioPlayer.stop();
    audioPlayer.dispose();
    timerFunction?.cancel();
    super.onClose();
  }

  // Called when QR view is created
  // void onQRViewCreated(QRViewController controller) {
  //   this.controller = controller;
  // }

  void changeIndex(int index) {
    selectedIndex.value = index;
    selectedIndex.refresh();
  }

  // to get information of vehicle
  Future<bool> getVehicleInfo({String? vehicleId}) async {
    try {
      final res = await ClientService.post(
        fullPath:
            '${organizationBaseUrl}organizations/driver/get-assigned-vehicle/${authenticationController.newDriverModel.value.id}',
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'vehicle_id': vehicleId ?? '',
        },
      );
      log('information of vehicle body ===${res.body.toString()}');
      log('information of vehicle status ===${res.statusCode.toString()}');
      var decodedResponse = jsonDecode(res.body);
      if (res.statusCode == 200) {
        VehicleModel vehicleModel = VehicleModel.fromJson(decodedResponse);
        vehicleInfo.value = vehicleModel;
        return true;
      } else if (res.statusCode == 404) {
        VehicleModel vehicleModel = VehicleModel.fromJson(decodedResponse);
        vehicleInfo.value = vehicleModel;
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Getting Vehicle Information failed');
        return false;
      }
    } catch (e) {
      print('Error Vehicle Information status ${e.toString()}');
      return false;
    }
  }

  // to get information of vehicle
  Future<bool> getOrganizationVehicleList({
    int? page,
    String? search,
  }) async {
    try {
      organizationVehicleLoading.value = true;
      String url =
          '${organizationBaseUrl}organizations/driver/all-vehicles?assigned=false&page=$page&limit=10&status=APPROVED';
      if (search != null && search.isNotEmpty) {
        url += '&search=$search';
      }
      final res = await ClientService.post(fullPath: url, head: {
        "Authorization": "Bearer ${authenticationController.accessToken.value}",
        "Content-Type": "application/json",
      }, payload: {
        'organization_id':
            authenticationController.newDriverModel.value.organizationId ?? '',
      });
      log('all organization vehicle body ===${res.body.toString()}');
      log('all organization vehicle status ===${res.statusCode.toString()}');
      var decodedResponse = jsonDecode(res.body);
      if (res.statusCode == 200) {
        organizationVehicleListModel.value =
            organization.organizationVehicleListFromJson(res.body);
        organizationVehicleListModel.refresh();
        if (organizationVehicleListModel.value.vehicles?.results != null) {
          debugPrint('list is not empty');
          selectedVehicleForRide.value =
              organizationVehicleListModel.value.vehicles?.results?.first ??
                  organization.Result();
          if (search != null && search.isNotEmpty) {
            organizationVehicleListData.clear();
          }
          organizationVehicleListData.addAll(
              organizationVehicleListModel.value.vehicles?.results ?? []);
          print('After: ${organizationVehicleListData.length}');
          organizationVehicleListData.refresh();
        } else {
          debugPrint('list is empty');
          selectedVehicleForRide.value = organization.Result();
          selectedVehicleForRide.refresh();
        }
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Getting Organization Vehicle List failed');
        return false;
      }
    } catch (e) {
      print('Error Organization Vehicle List status ${e.toString()}');
      return false;
    } finally {
      organizationVehicleLoading.value = false;
    }
  }

  // to get information of vehicle
  Future<bool> switchOrganizationVehicle() async {
    try {
      switchOrganizationVehicleLoading.value = true;
      final res = await ClientService.post(
          fullPath:
              '${organizationBaseUrl}organizations/vehicle-assignments/assign-driver-to-vehicle',
          head: {
            "Authorization":
                "Bearer ${authenticationController.accessToken.value}",
            "Content-Type": "application/json",
          },
          payload: {
            'vehicle_id': selectedVehicleForRide.value.id ?? '',
            'organization_id':
                authenticationController.newDriverModel.value.organizationId ??
                    '',
            'driver_id': authenticationController.newDriverModel.value.id ?? '',
            'is_listing': false,
          });
      log('switch organization vehicle body ===${res.body.toString()}');
      log('switch organization vehicle status ===${res.statusCode.toString()}');
      var decodedResponse = jsonDecode(res.body);
      if (res.statusCode == 200) {
        await authenticationController.getDriverInfo();
        await getVehicleInfo(
            vehicleId: authenticationController.newDriverModel.value.vehicleId
                .toString());
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Vehicle assigned successfully.');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Switching Organization Vehicle failed');
        return false;
      }
    } catch (e) {
      print('Error Switching Organization Vehicle status ${e.toString()}');
      return false;
    } finally {
      switchOrganizationVehicleLoading.value = false;
    }
  }

  // to get information of vehicle
  Future<bool> leaveOrganizationVehicle() async {
    try {
      leaveOrganizationVehicleLoading.value = true;
      final res = await ClientService.post(
          fullPath:
              '${organizationBaseUrl}organizations/driver/remove/${authenticationController.newDriverModel.value.id}',
          head: {
            "Authorization":
                "Bearer ${authenticationController.accessToken.value}",
            "Content-Type": "application/json",
          },
          payload: {
            'organization_id':
                authenticationController.newDriverModel.value.organizationId ??
                    '',
          });
      log('leave organization vehicle body ===${res.body.toString()}');
      log('leave organization vehicle status ===${res.statusCode.toString()}');
      var decodedResponse = jsonDecode(res.body);
      if (res.statusCode == 200) {
        await authenticationController.getDriverInfo();
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Vehicle removed successfully.');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Leaving Organization Vehicle failed');
        return false;
      }
    } catch (e) {
      print('Error Switching Organization Vehicle status ${e.toString()}');
      return false;
    } finally {
      leaveOrganizationVehicleLoading.value = false;
    }
  }

  // to get status of driver in init state
  Future<bool> getDriverStatus() async {
    try {
      final res = await ClientService.get(
        path: "driver/currentStatus",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('body ===${res.body.toString()}');
      log('driver status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = json.decode(res.body);
        driverStatus.value = decodedResponse['currentStatus'];
        return true;
      } else if (res.statusCode == 440) {
        showSnackBar(Get.context!, 'Token Expired');
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(Get.context!, 'Getting Driver status failed');
        return false;
      }
    } catch (e) {
      print('Error getting driver status ${e.toString()}');
      return false;
    }
  }

  // to update the status of driver
  Future<bool> updateDriverStatus(String status) async {
    try {
      final res = await ClientService.post(
        path: "driver/updateStatus",
        queryParameters: {
          'status': status,
        },
        payload: {},
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
        },
      );
      log('body ===${res.body.toString()}');
      log('update driver status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = json.decode(res.body);
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(Get.context!, 'Getting Driver status failed');
        return false;
      }
    } catch (e) {
      print('Error getting driver status ${e.toString()}');
      return false;
    }
  }

  Future<void> animateToUserLocation() async {
    try {
      if (positionStream == null) {
        _determinePosition();
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      if (mapController != null) {
        try {
          mapController!.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: LatLng(position.latitude, position.longitude),
                zoom: 17.9,
              ),
            ),
          );
        } catch (e) {
          debugPrint("animateCamera failed: $e");
        }
      }
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  // for accepting the connection jumpstart
  Future<bool> acceptJumpStartConnection({
    required String rideId,
  }) async {
    try {
      print('ride id send $rideId');
      final res = await ClientService.post(
        path: "ride/driver/jumpstart/acceptConnection",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        payload: {
          'ride_id': rideId,
        },
      );
      log('body for jumpstart connection ===${res.body.toString()}');
      log('body for jumpstart connection ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(
            Get.context!, 'Error while connecting jumpstart ${res.body}');
        return false;
      }
    } catch (e) {
      print('Error while connecting jumpstart ${e.toString()}');
      return false;
    }
  }

  List<LatLng> decodePoly(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;
    while (index < len) {
      int shift = 0, result = 0;
      int b;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;
      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;
      LatLng point = LatLng(lat / 1E5, lng / 1E5);
      points.add(point);
    }
    return points;
  }

  // to get the image of place

  String getPhotoUrl(String? photoReference) {
    if (photoReference == null || photoReference.isEmpty) {
      return "https://via.placeholder.com/96x108";
    }
    return 'https://places.googleapis.com/v1/$photoReference/media?maxHeightPx=1080&maxWidthPx=1920&key=AIzaSyBMznrbcolmLKHSm1NiDfFtIsycVcOkz5A';
  }

  // for getting the fuel stations nearby
  Future<bool> getNearbyFuelStations() async {
    gettingInfo.value = true;
    final body = {
      "maxResultCount": 20,
      "locationRestriction": {
        "circle": {
          "center": {
            "latitude": initialPosition.value.latitude,
            "longitude": initialPosition.value.longitude,
          },
          "radius": 5000
        }
      },
      "excludedPrimaryTypes": [],
      "excludedTypes": [],
      "rankPreference": "DISTANCE",
      "includedPrimaryTypes": ["gas_station"],
    };

    final headers = {
      "X-Goog-Api-Key": dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '',
      'Accept': 'application/json',
    };

    try {
      final res = await ClientService.post(
        fullPath:
            "https://places.googleapis.com/v1/places:searchNearby?fields=places.location%2Cplaces.photos%2Cplaces.displayName%2Cplaces.primaryTypeDisplayName%2Cplaces.shortFormattedAddress%2Cplaces.international_phone_number",
        payload: body,
        head: headers,
      );

      if (res.statusCode == 200) {
        fuelStationData.value = FuelStationModel();
        final fuelStationModel = fuelStationModelFromJson(res.body);
        fuelStationData.value = fuelStationModel;
        fuelStationData.refresh();
        await getTimes(initialPosition.value.latitude,
            initialPosition.value.longitude, fuelStationModel.places!);
        gettingInfo.value = false;
        return true;
      } else {
        log('Error: ${res.statusCode} - ${res.body}');
        gettingInfo.value = false;
        return false;
      }
    } catch (e) {
      log('Exception: $e');
      gettingInfo.value = false;
      return false;
    } finally {
      gettingInfo.value = false;
    }
  }

  Future<bool> getTimes(
      double userLat, double userLng, List<Place> stations) async {
    const apiKey = "AIzaSyBMznrbcolmLKHSm1NiDfFtIsycVcOkz5A";

    // Create the destinations string from the stations' coordinates
    final destinations = stations
        .map((station) =>
            "${station.location!.latitude},${station.location!.longitude}")
        .join("|");

    final url =
        "https://maps.googleapis.com/maps/api/distancematrix/json?origins=$userLat,$userLng&destinations=$destinations&key=$apiKey";

    final response = await ClientService.get(fullPath: url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      // Check if rows are not empty and if elements are present in the response
      if (data["rows"] != null && data["rows"].isNotEmpty) {
        final elements = data["rows"][0]["elements"];

        if (elements != null && elements.isNotEmpty) {
          // Iterate over the elements to get the duration
          for (int i = 0; i < elements.length; i++) {
            final duration = elements[i]["duration"]?["text"];

            if (duration != null) {
              listofTime.add(duration);
              print("Time to Station ${i + 1}: $duration");
            } else {
              print("Duration not available for Station ${i + 1}");
            }
          }
          return true;
        } else {
          print("No elements found in the API response.");
          return false;
        }
      } else {
        print("No rows found in the API response.");
        return false;
      }
    } else {
      print("Failed to get times: ${response.statusCode}");
      return false;
    }
  }

  // to get assigned listing of rentals
  Future<String> getAssignedRentalsListing() async {
    try {
      final res = await ClientService.get(
        path: "ride/listings/approvedListing",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
        },
      );
      log('assigned rentals vehicle ===${res.body.toString()}');
      log('assigned rentals vehicle status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        if (decodedResponse['message']
            .toString()
            .contains('No approved listings found for this driver.')) {
          return 'No approved listings found for this driver.';
        } else {
          assignedVehicle.value = ApprovedListingModel();
          assignedVehicle.value = approvedListingModelFromJson(res.body);
          assignedVehicle.refresh();
          return 'Ok';
        }
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return 'Fail';
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return 'Fail';
      } else {
        showSnackBar(Get.context!, 'Getting assigned rentals vehicle failed');
        return 'Fail';
      }
    } catch (e) {
      print('Error getting assigned rentals vehicle ${e.toString()}');
      return 'Fail';
    }
  }

  // to get listing of rentals
  Future<bool> getRentalsListing() async {
    try {
      final res = await ClientService.get(
        path: "ride/listings",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
        },
      );
      log('rentals vehicle ===${res.body.toString()}');
      log('rentals vehicle status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        allListings.value = AllListingsModel();
        var decodedResponse = json.decode(res.body);
        allListings.value = allListingsModelFromJson(res.body);
        allListings.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(Get.context!, 'Getting rentals vehicle failed');
        return false;
      }
    } catch (e) {
      print('Error getting rentals vehicle ${e.toString()}');
      return false;
    }
  }

  // to request rental
  Future<bool> requestRentalsListing(String vehicleId) async {
    try {
      requestRentalLoader.value = true;
      String url =
          '${baseUrl}api/boldriders/ride/listing/$vehicleId/requestService';
      log('url is $url');
      final res = await http.patch(
        Uri.parse(url),
        headers: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
        },
      );
      log('request rentals vehicle ===${res.body.toString()}');
      log('request rentals vehicle status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showSnackBar(Get.context!, 'Getting request rentals vehicle failed');
        return false;
      }
    } catch (e) {
      print('Error getting request rentals vehicle ${e.toString()}');
      return false;
    } finally {
      requestRentalLoader.value = false;
    }
  }

  void onVehicleMapCreated(GoogleMapController controller) {
    vehicleLocationMapController = controller;
    update();
  }

  void getSpecificRental(Listing vehicle) {
    if (vehicle.pickupLocation == null ||
        vehicle.pickupLocation!.latitude == null ||
        vehicle.pickupLocation!.longitude == null) {
      showGetxSnackBar('Error', 'Vehicle location is not available.');
      return;
    }

    specificListing.value = vehicle;
    specificListing.refresh();

    vehiclePickupLocation.value = LatLng(
      vehicle.pickupLocation!.latitude!,
      vehicle.pickupLocation!.longitude!,
    );
    vehiclePickupLocation.refresh();

    vehiclePickupMarker
      ..clear()
      ..add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: vehiclePickupLocation.value,
          infoWindow: const InfoWindow(title: "Car location"),
          icon: AssetMapBitmap(
            dropoffEnd,
            height: 20,
          ),
        ),
      );

    Get.to(() => const SpecificRentalView());
  }

  // for uploading tvde documents
  void updateTvdeDriverPic() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      tvdeDriverPic.value = res.path;
      isTvdeDriverFileFromPhone.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  Future<bool> uploadTvdeDocuments() async {
    try {
      isTvdeDriverFileUploading.value = true;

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
      await addFileIfNotNull(tvdeDriverPic.value, 'tevd_certificate');

      log('tevd is ${tvdeDriverPic.value}');
      final res = await ClientService.multipartPost(
        path: "driver/documents",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          'Content-Type': 'multipart/form-data',
        },
        payload: {},
        files: files,
        fields: {},
      );
      log('body ===${res.body.toString()}');
      log('code ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var driverData = jsonDecode(res.body);
        if (driverData != null) {
          var encodedDriver = jsonEncode(driverData['user']);
          log('encoded driver data ====== $encodedDriver');
          authenticationController.storageBox
              .write('driverData', encodedDriver);
          DriverModel driver = DriverModel.fromJson(driverData['user']);
          authenticationController.driverModel.value = driver;
          authenticationController.driverModel.refresh();
          return true;
        } else {
          return false;
        }
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401) {
        authenticationController.refreshTokenApi();
        return false;
      } else {
        showGetxSnackBar('Error', res.body);
        return false;
      }
    } catch (e) {
      log('Error uploading tvde documents ${e.toString()}');
      return false;
    } finally {
      isTvdeDriverFileUploading.value = false;
    }
  }

  // for updating the driver license
  void updateLicenseExpiry() async {
    String? date = await pickDateString(Get.context!);
    if (date != null) {
      licenseExpiryDate.value = date;
    }
  }

  void updateDriversLicense() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      driversLicense.value = res.path;
      isDriverLicenseFileFromPhone.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  Future<bool> uploadLicenseDocuments() async {
    try {
      isDriverLicenseFileUploading.value = true;

      if (isDriverLicenseFileFromPhone.value) {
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
        await addFileIfNotNull(driversLicense.value, 'license');

        log('tevd is ${driversLicense.value}');
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            'Content-Type': 'multipart/form-data',
          },
          payload: {
            "license_number": licenseNumber.text,
            "license_expiry": licenseExpiryDate.value,
          },
          files: files,
          fields: {
            "license_number": licenseNumber.text,
            "license_expiry": licenseExpiryDate.value,
          },
        );
        log('body ===${res.body.toString()}');
        log('code ===${res.statusCode.toString()}');
        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      } else {
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            'Content-Type': 'multipart/form-data',
          },
          payload: {
            "license_number": licenseNumber.text,
            "license_expiry": licenseExpiryDate.value,
          },
          fields: {
            "license_number": licenseNumber.text,
            "license_expiry": licenseExpiryDate.value,
          },
        );
        log('body ===${res.body.toString()}');
        log('code ===${res.statusCode.toString()}');
        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else if (res.statusCode == 440) {
          authenticationController.logOutWithTokenExpire();
          return false;
        } else if (res.statusCode == 401) {
          authenticationController.refreshTokenApi();
          return false;
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      }
    } catch (e) {
      log('Error uploading driver license documents ${e.toString()}');
      return false;
    } finally {
      isDriverLicenseFileUploading.value = false;
    }
  }

  // for updating thedriver proof documents
  void updateProofOfIdentityDocType(String proofOfIdentityDoc) {
    proofOfIdentityDocType.value = proofOfIdentityDoc;
  }

  void updateProofOfIdentity() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      proofOfIdentity.value = res.path;
      isProofOfIdentityFromPhone.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  Future<bool> uploadProofDocuments() async {
    try {
      isProofOfIdentityUploading.value = true;

      if (isProofOfIdentityFromPhone.value) {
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
        await addFileIfNotNull(proofOfIdentity.value, 'proof_of_identity');

        log('tevd is ${driversLicense.value}');
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            'Content-Type': 'multipart/form-data',
          },
          payload: {
            "proof_of_identity_doc_type": proofOfIdentityDocType.value,
          },
          files: files,
          fields: {
            "proof_of_identity_doc_type": proofOfIdentityDocType.value,
          },
        );
        log('body ===${res.body.toString()}');
        log('code ===${res.statusCode.toString()}');
        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else if (res.statusCode == 440) {
          authenticationController.logOutWithTokenExpire();
          return false;
        } else if (res.statusCode == 401) {
          authenticationController.refreshTokenApi();
          return false;
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      } else {
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            "Content-Type": "application/json",
          },
          payload: {
            "proof_of_identity_doc_type": proofOfIdentityDocType.value,
          },
          fields: {
            "proof_of_identity_doc_type": proofOfIdentityDocType.value,
          },
        );

        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else if (res.statusCode == 440) {
          authenticationController.logOutWithTokenExpire();
          return false;
        } else if (res.statusCode == 401) {
          authenticationController.refreshTokenApi();
          return false;
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      }
    } catch (e) {
      log('Error uploading driver license documents ${e.toString()}');
      return false;
    } finally {
      isProofOfIdentityUploading.value = false;
    }
  }

  // for upload of driver criminal
  void updateCriminalRecordExpiryData() async {
    String? date = await pickDateString(Get.context!);
    if (date != null) {
      criminalRecordExpiryDate.value = date;
    }
  }

  void updateCriminalRecord() async {
    final res = await pickImage();
    // Check if the result is null before proceeding
    print('res is $res');
    if (res != null) {
      criminalRecord.value = res.path;
      isCriminalFileFromPhone.value = true;
      print('Profile picture updated with path: ${res.path}');
    } else {
      print('Image picking was canceled or failed.');
    }
  }

  Future<bool> uploadCriminalDocuments() async {
    try {
      isCriminalFileUploading.value = true;

      if (isCriminalFileFromPhone.value) {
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
        await addFileIfNotNull(criminalRecord.value, 'criminal_records');

        log('tevd is ${driversLicense.value}');
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            'Content-Type': 'multipart/form-data',
          },
          payload: {
            "criminal_record_doc_expiry": criminalRecordExpiryDate.value,
          },
          files: files,
          fields: {
            "criminal_record_doc_expiry": criminalRecordExpiryDate.value,
          },
        );
        log('body ===${res.body.toString()}');
        log('code ===${res.statusCode.toString()}');
        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else if (res.statusCode == 440) {
          authenticationController.logOutWithTokenExpire();
          return false;
        } else if (res.statusCode == 401) {
          authenticationController.refreshTokenApi();
          return false;
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      } else {
        final res = await ClientService.multipartPost(
          path: "driver/documents",
          head: {
            "Authorization":
                "Bearer ${authenticationController.driverModel.value.token}",
            "Content-Type": "application/json",
          },
          payload: {
            "criminal_record_doc_expiry": criminalRecordExpiryDate.value,
          },
          fields: {
            "criminal_record_doc_expiry": criminalRecordExpiryDate.value,
          },
        );

        if (res.statusCode == 200) {
          var driverData = jsonDecode(res.body);
          if (driverData != null) {
            var encodedDriver = jsonEncode(driverData['user']);
            log('encoded driver data ====== $encodedDriver');
            authenticationController.storageBox
                .write('driverData', encodedDriver);
            DriverModel driver = DriverModel.fromJson(driverData['user']);
            authenticationController.driverModel.value = driver;
            authenticationController.driverModel.refresh();
            return true;
          } else {
            return false;
          }
        } else if (res.statusCode == 440) {
          authenticationController.logOutWithTokenExpire();
          return false;
        } else if (res.statusCode == 401) {
          authenticationController.refreshTokenApi();
          return false;
        } else {
          showGetxSnackBar('Error', res.body);
          return false;
        }
      }
    } catch (e) {
      log('Error uploading driver license documents ${e.toString()}');
      return false;
    } finally {
      isCriminalFileUploading.value = false;
    }
  }

  //new functions for new ui to get listing of rentals
  Future<bool> newGetAssignedVehicle({bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath:
            '${organizationBaseUrl}organizations/driver/get-assigned-vehicle/${authenticationController.newDriverModel.value.id}',
        // path:
        //     "organizations/driver/get-assigned-vehicle/${authenticationController.newDriverModel.value.id}",
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newAssignedVehicle.value =
            NewAssignedVehicle.fromJson(decodedResponse['data']);
        newAssignedVehicle.refresh();
        return true;
      } else if (res.statusCode == 404) {
        newAssignedVehicle.value = NewAssignedVehicle();
        newAssignedVehicle.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await newGetAssignedVehicle(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in reset password');
        return false;
      }
    } catch (e) {
      print('Error getting rentals vehicle ${e.toString()}');
      return false;
    }
  }

  //new functions for new ui to get listing of rentals
  Future<bool> getListingsCities({bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath: '${organizationBaseUrl}organizations/vehicle-listings/cities',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('rentals cities list ===${res.body.toString()}');
      log('rentals cities list status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        final data = ListingsCityModel.fromJson(decodedResponse);
        log('rentals cities list ===${data.data?.length}');
        areaListOptions.value = data.data ?? [];
        areaListOptions.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getListingsCities(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting cities list');
        return false;
      }
    } catch (e) {
      print('Error getting rentals cities list ${e.toString()}');
      return false;
    }
  }

  Future<bool> getFuelTypesList({bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath:
            '${organizationBaseUrl}organizations/vehicle-brand-models/fuel-types',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('rentals fuel type list ===${res.body.toString()}');
      log('rentals fuel type list status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        final data = FuelTypeModel.fromJson(decodedResponse);
        debugPrint(
            'rentals fuel type list length ${decodedResponse['data'].length}');
        fuelTypeOptions.value = data.data ?? [];
        fuelTypeOptions.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getFuelTypesList(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting fuel type list');
        return false;
      }
    } catch (e) {
      print('Error getting fuel type list ${e.toString()}');
      return false;
    }
  }

  Map<String, String> vehicleTypeBackend = {
    'Commission': 'PERCENTAGE',
    'Hire': 'FIXED',
  };
  Map<String, String> sortingListType = {
    'Latest': 'desc',
    'Oldest': 'asc',
  };

  Future<bool> getMoreRentalsListing({
    bool isRefresh = false,
    String? fuelType,
    String? vehicleType,
    String? sortBy,
    String? city,
    int? limit,
    int? page,
    bool? mainPageLoader,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      loadMorePaginationLoader.value = true;
      listingsLoader.value = mainPageLoader ?? false;
      String baseUrl =
          '${organizationBaseUrl}organizations/vehicle-listings/get-listings?page=$page&limit=$limit';

      if (fuelType != null && fuelType.isNotEmpty) {
        baseUrl += '&fuel_type=${fuelType.toUpperCase()}';
      }
      if (sortBy != null && sortBy.isNotEmpty) {
        baseUrl += '&sortBy=${sortingListType[sortBy]}';
      }

      if (vehicleType != null && vehicleType.isNotEmpty) {
        baseUrl += '&payment_model=${vehicleTypeBackend[vehicleType]}';
      }
      if (city != null && city.isNotEmpty) {
        baseUrl += '&city=$city';
      }

      final res = await ClientService.get(
        fullPath: baseUrl,
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('rentals more Listing ===${res.body.toString()}');
      log('rentals more Listing status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newGetAllListingVehicle.value =
            NewGetAllListingVehicle.fromJson(decodedResponse['listings']);
        newGetAllListingVehicle.refresh();

        /// ✅ Just append the new results to display list
        final newItems = newGetAllListingVehicle.value.results ?? [];
        if (newItems.isNotEmpty) {
          listToDisplayRentals.addAll(newItems);
          listToDisplayRentals.refresh();
          log("✅ Appended ${newItems.length} items to display list (total: ${listToDisplayRentals.length})");
        } else {
          log("⚠️ No new rental items received.");
        }
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getMoreRentalsListing(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting all listing');
        return false;
      }
    } catch (e) {
      print('Error getting all listing vehicle ${e.toString()}');
      return false;
    } finally {
      loadMorePaginationLoader.value = false;
      listingsLoader.value = false;
    }
  }

  Future<bool> newGetRentalsListing(
      {String? fuelType,
      String? vehicleType,
      String? sortBy,
      String? city,
      bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      listingsLoader.value = true;
      String baseUrl =
          '${organizationBaseUrl}organizations/vehicle-listings/get-listings?page=1&limit=10';

      if (fuelType != null && fuelType.isNotEmpty) {
        baseUrl += '&vehicle_type=${fuelType.toUpperCase()}';
      }
      if (sortBy != null && sortBy.isNotEmpty) {
        baseUrl += '&sortBy=${sortingListType[sortBy]}';
      }

      if (vehicleType != null && vehicleType.isNotEmpty) {
        baseUrl += '&payment_model=${vehicleTypeBackend[vehicleType]}';
      }
      if (city != null && city.isNotEmpty) {
        baseUrl += '&city=$city';
      }

      debugPrint('baseUrl === $baseUrl');

      final res = await ClientService.get(
        fullPath: baseUrl,
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('res.body === ${res.body}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newGetAllListingVehicle.value =
            NewGetAllListingVehicle.fromJson(decodedResponse['listings']);
        newGetAllListingVehicle.refresh();
        listToDisplayRentals.clear();
        listToDisplayRentals
            .addAll(newGetAllListingVehicle.value.results ?? []);
        listToDisplayRentals.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await newGetRentalsListing(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting all listing');
        return false;
      }
    } catch (e) {
      print('Error getting all listing vehicle ${e.toString()}');
      return false;
    } finally {
      listingsLoader.value = false;
    }
  }

  Future<bool> newGetSpecificListing(String vehicleId,
      {bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath:
            '${organizationBaseUrl}organizations/driver/get-listing-vehicle/$vehicleId',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('specific Listing ===${res.body.toString()}');
      log('specific Listing status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newSpecificListingVehicleDetail.value =
            SpecificListingVehicleDetail.fromJson(decodedResponse['data']);
        newSpecificListingVehicleDetail.refresh();
        newSpecificRentalNavigation();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await newGetSpecificListing(vehicleId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting specific listing');
        return false;
      }
    } catch (e) {
      print('Error getting specific listing vehicle ${e.toString()}');
      return false;
    }
  }

  void newSpecificRentalNavigation() {
    final address =
        newSpecificListingVehicleDetail.value.organizationDetails?.address;
    final location = address?.location;

    if (address?.location?.coordinates == null ||
        address!.location!.coordinates!.length < 2) {
      showGetxSnackBar('Error', 'Vehicle location is not available.');
      return;
    }

    if (newSpecificListingVehicleDetail.value.vehicleListing != null &&
        newSpecificListingVehicleDetail.value.vehicleListing!.vehicleImages !=
            null) {
      vehicleImages.clear();
      final images =
          newSpecificListingVehicleDetail.value.vehicleListing!.vehicleImages!;
      if (images.front != null && images.front!.isNotEmpty) {
        vehicleImages.add(images.front!);
      }
      if (images.back != null && images.back!.isNotEmpty) {
        vehicleImages.add(images.back!);
      }
      if (images.side != null && images.side!.isNotEmpty) {
        vehicleImages.add(images.side!);
      }
      if (images.interior != null && images.interior!.isNotEmpty) {
        vehicleImages.add(images.interior!);
      }
      if (images.backSeat != null && images.backSeat!.isNotEmpty) {
        vehicleImages.add(images.backSeat!);
      }
      if (images.trunk != null && images.trunk!.isNotEmpty) {
        vehicleImages.add(images.trunk!);
      }
      vehicleImages.refresh();
    }

    log('lat of location is ${location!.coordinates![0]}');
    log('lng of location is ${location.coordinates![1]}');

    vehiclePickupLocation.value =
        LatLng(location.coordinates![0], location.coordinates![1]);
    vehiclePickupLocation.refresh();

    vehiclePickupMarker
      ..clear()
      ..add(
        Marker(
          markerId: const MarkerId('pickup'),
          position: vehiclePickupLocation.value,
          infoWindow: const InfoWindow(title: "Car location"),
          icon: AssetMapBitmap(
            dropoffEnd,
            height: 20,
          ),
        ),
      );
    vehiclePickupMarker.refresh();

    Get.to(() => const SpecificRentalView());
  }

  Future<bool> requestSpecificListing(String vehicleId, String organizationId,
      {bool? toChatScreen,
      bool? chatLoader,
      bool? buttonLoader,
      bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      requestRentalLoader.value = buttonLoader ?? false;
      chatRentalLoader.value = chatLoader ?? false;
      final res = await ClientService.post(
        fullPath:
            '${organizationBaseUrl}organizations/driver/listing-vehicle-requests',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
        payload: {
          "vehicle_id": vehicleId,
          "organization_id": organizationId,
        },
      );
      log('request specific vehicle ===${res.body.toString()}');
      log('request specific vehicle ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        if (toChatScreen == true) {
          conversationId.value =
              decodedResponse['data']['data']['conversation_id'];
          conversationRecieverId.value =
              decodedResponse['data']['data']['organization_id'];
          conversationName.value = decodedResponse['data']['data']
                  ['organization']['full_name'] ??
              '';
          conversationRecieverPic.value = decodedResponse['data']['data']
                  ['organization']['profile_pic'] ??
              '';
          await getOldMessages(
              conversationId.value, page.value, limit.value, 'desc', true);
        }
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await requestSpecificListing(vehicleId, organizationId,
              toChatScreen: toChatScreen,
              chatLoader: chatLoader,
              buttonLoader: buttonLoader,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in requesting listing');
        return false;
      }
    } catch (e) {
      print('Error requesting listing vehicle ${e.toString()}');
      return false;
    } finally {
      requestRentalLoader.value = false;
      chatRentalLoader.value = false;
    }
  }

  Future<bool> getOldMessages(
      String conversationId, int pag, int limi, String sortBy, bool firstTime,
      {bool? removeLastScreen, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      log('conversation id $conversationId');
      chatRentalLoader.value = true;
      if (firstTime) {
        page.value = 1;
        page.refresh();
        limit.value = 10;
        limit.refresh();
        groupedRentalConversationList.clear();
        rentalConversationList.value = RentalConversationModel();
        rentalConversationList.refresh();
      }
      final res = await ClientService.get(
        fullPath:
            '${chatBaseUrl}messages/get-messages/$conversationId?page=$pag&limit=$limi&sortBy=$sortBy',
        head: {
          "Content-Type": "application/json",
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
        },
      );
      log('get old messages ===${res.body.toString()}');
      log('get old messages ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        final List<Result> oldMessagesList =
            groupedRentalConversationList.isNotEmpty
                ? List.from(groupedRentalConversationList)
                : [];

        final rentalConversation =
            RentalConversationModel.fromJson(decodedResponse['data']);

        final groupedMessages =
            groupMessagesByDate(rentalConversation.messages!.results ?? []);

        groupedRentalConversationList.clear();
        groupedMessages.forEach((key, value) {
          groupedRentalConversationList.addAll(value);
        });

        if (oldMessagesList.isNotEmpty) {
          groupedRentalConversationList.insertAll(0, oldMessagesList);
        }

        groupedRentalConversationList
            .sort((a, b) => a.createdAt!.compareTo(b.createdAt!));

        rentalConversationList.value = rentalConversation;
        rentalConversationList.refresh();
        groupedRentalConversationList.refresh();

        if (firstTime) {
          removeLastScreen == true
              ? Get.off(() => RentalChatScreen())
              : Get.to(() => RentalChatScreen());
        }
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getOldMessages(
              conversationId, pag, limi, sortBy, firstTime,
              removeLastScreen: removeLastScreen, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in getting old messages');
        return false;
      }
    } catch (e) {
      print('Error getting old messages ${e.toString()}');
      return false;
    } finally {
      chatRentalLoader.value = false;
    }
  }

  Map<String, List<Result>> groupMessagesByDate(List<Result> messages) {
    Map<String, List<Result>> groupedMessages = {};

    for (var message in messages) {
      String dateKey = DateFormat('yyyy-MM-dd').format(message.createdAt!);
      if (!groupedMessages.containsKey(dateKey)) {
        groupedMessages[dateKey] = [];
      }
      groupedMessages[dateKey]!.add(message);
    }

    groupedMessages.forEach((key, value) {
      value.sort((a, b) => a.createdAt!.compareTo(b.createdAt!));
    });

    Map<String, List<Result>> sortedGroupedMessages = Map.fromEntries(
      groupedMessages.entries.toList()
        ..sort(
            (a, b) => DateTime.parse(a.key).compareTo(DateTime.parse(b.key))),
    );

    return sortedGroupedMessages;
  }

  // for accepting ride or automatice reject ride
  Future<bool> acceptNormallRide({
    String? rideReqId,
    bool? isAccept,
    bool? isTimeOut,
    double? eta,
    double? distance,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      if (activeTripId.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      var bodyData = {
        'is_accept': isAccept,
        "is_time_out": isTimeOut,
        "driver_polyline": driverPolyline.value,
        "eta": eta,
        "distance": distance,
      };
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/accept/$rideReqId',
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: bodyData,
      );

      debugPrint('✅ ride accept or reject body ===${res.body.toString()}');
      debugPrint(
          '✅ ride accept or reject status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 409) {
        locationSocket?.off('ride_${activeTripId.value}');
        debugPrint(
            'Socket listener for ride_${activeTripId.value} closed/unregistered.');
        activeTripId.value = '';
        activeTripId.refresh();
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in accepting ride');
        return false;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await acceptNormallRide(
              rideReqId: rideReqId,
              isAccept: isAccept,
              isTimeOut: isTimeOut,
              eta: eta,
              distance: distance,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong in accepting ride');
        return false;
      }
    } catch (e) {
      print('Error in accepting ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<bool> onRouteRide({
    required String rideId,
    required double latitude,
    required double longitude,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/onroute/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      log('body ===${res.body.toString()}');
      log('ride on route ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 400) {
        navigationToSpecificScreen(0, 'ONROUTE');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onRouteRide(
              rideId: rideId,
              latitude: latitude,
              longitude: longitude,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on route driver profile');
        return false;
      }
    } catch (e) {
      print('Error on route ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<void> startAutomatedRide(
      List<LatLng> routePoints,
      LatLng pickupLocation,
      LatLng currentDriverPosition,
      double thresholdDistance,
      {bool isRefresh = false}) async {
    for (LatLng nextPoint in routePoints) {
      double distance = Geolocator.distanceBetween(
          currentDriverPosition.latitude,
          currentDriverPosition.longitude,
          pickupLocation.latitude,
          pickupLocation.longitude);

      if (distance <= thresholdDistance) {
        log('✅ Driver is near pickup point!');
        isDriverArrived.value = true;
        isDriverArrived.refresh();
        break; // Stop moving when near pickup
      }

      await Future.delayed(
          const Duration(milliseconds: 500)); // Smooth animation delay

      // Move driver position step-by-step
      currentDriverPosition = nextPoint;

      // ✅ Fix: Remove past polyline points safely
      if (polylines.isNotEmpty) {
        Polyline firstPolyline = polylines.first;
        List<LatLng> updatedPoints =
            List.from(firstPolyline.points); // Copy list
        if (updatedPoints.isNotEmpty) {
          updatedPoints.removeAt(0); // Remove past point
        }

        // ✅ Fix: Remove & re-add polyline with updated points
        polylines.remove(firstPolyline);
        polylines.add(firstPolyline.copyWith(pointsParam: updatedPoints));
      }

      // ✅ Fix: Remove old marker & add new one
      rideMarkers
          .removeWhere((marker) => marker.markerId.value == 'driver_location');
      rideMarkers.add(Marker(
        markerId: const MarkerId('driver_location'),
        position: currentDriverPosition,
        infoWindow: const InfoWindow(title: "Driver"),
        icon: AssetMapBitmap(carImage, height: 20),
      ));

      update(); // Notify UI about the change

      locationSocket!.emitWithAck(
        'location_update',
        {
          "ride_id": activeTripId.value,
          "longitude": currentDriverPosition.longitude,
          "latitude": currentDriverPosition.latitude,
          "location_timestamp":
              (DateTime.now().millisecondsSinceEpoch ~/ 1000).toString(),
          "location_unique_id": "0",
        },
        ack: (response) {
          if (response != null) {
            print("✅ Location Update Acknowledged: $response");
          } else {
            print("⚠️ No Acknowledgment Received!");
          }
        },
      );
    }
  }

  Future<bool> onCancelRide({
    required String rideId,
    required String reason,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      print('ride id send $rideId');
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/cancel/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          "is_customer_cancelled": false,
          "cancelled_reason": reason,
        },
      );
      log('ride cancel body ===${res.body.toString()}');
      log('ride cancel status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onCancelRide(
              rideId: rideId, reason: reason, isRefresh: true);
        } else {
          authenticationController.logOutWithTokenExpire();
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on cancel ride ');
        return false;
      }
    } catch (e) {
      print('Error on cancel ride ${e.toString()}');
      return false;
    }
  }

  Future<bool> onArrivedRide({
    required String rideId,
    required double latitude,
    required double longitude,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      print('ride id send $rideId');
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/arrived/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      log('ride arrived body ===${res.body.toString()}');
      log('ride arrived status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 400) {
        navigationToSpecificScreen(0, 'ARRIVED');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onArrivedRide(
              rideId: rideId,
              latitude: latitude,
              longitude: longitude,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on arrived ride ');
        return false;
      }
    } catch (e) {
      print('Error on arrived ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<bool> onValidateRide({
    required String rideId,
    required String otp,
    required double latitude,
    required double longitude,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/validate/$rideId',
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'pin': int.parse(otp),
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      debugPrint('ride validate body ===${res.body.toString()}');
      debugPrint('ride validate status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onValidateRide(
              rideId: rideId,
              otp: otp,
              latitude: latitude,
              longitude: longitude,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        otpError.value = decodedResponse['message'] ?? 'Invalid PIN';
        // showSnackBar(
        //     Get.context!,
        //     decodedResponse['message'] ??
        //         'Something went wrong on validating ride ');
        return false;
      }
    } catch (e) {
      print('Error on validating ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<bool> onStartRide({
    required String rideId,
    required double latitude,
    required double longitude,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/start/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      log('ride start body ===${res.body.toString()}');
      log('ride start status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 400) {
        navigationToSpecificScreen(0, 'ONGOING');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onStartRide(
              rideId: rideId,
              latitude: latitude,
              longitude: longitude,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on starting ride ');
        return false;
      }
    } catch (e) {
      print('Error on starting ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<bool> onFinishRide({
    required String rideId,
    required double latitude,
    required double longitude,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      buttonLoader.value = true;
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/finish/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
      debugPrint('✅ ride finish body ===${res.body.toString()}');
      debugPrint('✅ ride finish status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 400) {
        navigationToSpecificScreen(0, 'COMPLETED');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onFinishRide(
              rideId: rideId,
              latitude: latitude,
              longitude: longitude,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        // check if ride is COMPLETED already
        if (activeTripData.value.data?.status == "COMPLETED") {
          navigationToSpecificScreen(
            0,
            "COMPLETED",
          );
          return true;
        }
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on finishing ride ');
        return false;
      }
    } catch (e) {
      print('Error on finishing ride ${e.toString()}');
      return false;
    } finally {
      buttonLoader.value = false;
    }
  }

  Future<bool> onRatingRide({
    required String rideId,
    required int rating,
    required String comments,
    bool isRefresh = false,
  }) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      print('ride id send $rideId');
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}ride/ratings/add-review/driver/$rideId',
        // path: "ride/acceptRide",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: comments.isEmpty
            ? {
                'rating': rating,
              }
            : {
                'rating': rating,
                'comment': comments,
              },
      );
      log('ride review body ===${res.body.toString()}');
      log('ride review status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await onRatingRide(
              rideId: rideId,
              rating: rating,
              comments: comments,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on reviewing ride ');
        return false;
      }
    } catch (e) {
      print('Error on reviewing ride ${e.toString()}');
      return false;
    }
  }

  Future<bool> acceptOrganizationInvite(
      {required String invitationId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      print('invitation id send $invitationId');
      acceptOrganizationLoader.value = true;
      final res = await ClientService.post(
        path: "driver-invitations/accept/$invitationId",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {},
      );
      log('invitation id accepted body ===${res.body.toString()}');
      log('invitation id accepted status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Invitation accepted');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await acceptOrganizationInvite(
              invitationId: invitationId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on accepting invitation id organization ');
        return false;
      }
    } catch (e) {
      print('Error on accepting organization invite ${e.toString()}');
      return false;
    } finally {
      acceptOrganizationLoader.value = false;
    }
  }

  Future<bool> declineOrganizationInvite(
      {required String invitationId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      print('invitation id send $invitationId');
      rejectOrganizationLoader.value = true;
      final res = await ClientService.post(
        path: "driver-invitations/reject/$invitationId",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {},
      );
      log('invitation id rejected body ===${res.body.toString()}');
      log('invitation id rejected status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        showSnackBar(
            Get.context!, decodedResponse['message'] ?? 'Invitation declined');
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await declineOrganizationInvite(
              invitationId: invitationId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on rejected invitation id organization ');
        return false;
      }
    } catch (e) {
      print('Error on rejected organization invite ${e.toString()}');
      return false;
    } finally {
      rejectOrganizationLoader.value = false;
    }
  }

  Future<bool> putUpdateDriverStatus(
      {double? longitude,
      double? latitude,
      bool? online,
      bool showMessage = true,
      bool? logout,
      bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      statusLoader.value = logout ?? false ? false : true;
      final res = await ClientService.put(
        path: "drivers/status",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          "longitude": longitude,
          "latitude": latitude,
          "online": online,
        },
      );
      log('update driver body ===${res.body.toString()}');
      log('update driver status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        showMessage == true
            ? showSnackBar(Get.context!,
                decodedResponse['message'] ?? 'Driver status updated')
            : null;
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await putUpdateDriverStatus(
              longitude: longitude,
              latitude: latitude,
              online: online,
              showMessage: showMessage,
              logout: logout,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on updating driver status');
        return false;
      }
    } catch (e) {
      print('Error on updating driver status ${e.toString()}');
      return false;
    } finally {
      statusLoader.value = false;
    }
  }

  Future<List<LatLng>> getRouteCoordinates(List<LatLng> locations) async {
    final headers = {
      "X-Goog-Api-Key": dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '',
      'Content-Type': 'application/json',
      'X-Goog-FieldMask':
          'routes.duration,routes.distanceMeters,routes.polyline.encodedPolyline'
    };

    const String mainApi =
        'https://routes.googleapis.com/directions/v2:computeRoutes';

    var response =
        await ClientService.post(fullPath: (mainApi), head: headers, payload: {
      "origin": {
        "location": {
          "latLng": {
            "latitude": locations.first.latitude,
            "longitude": locations.first.longitude
          }
        }
      },
      "destination": {
        "location": {
          "latLng": {
            "latitude": locations.last.latitude,
            "longitude": locations.last.longitude
          }
        }
      },
      "travelMode": "DRIVE",
      "routingPreference": "TRAFFIC_AWARE",
      "computeAlternativeRoutes": false,
      "routeModifiers": {
        "avoidTolls": false,
        "avoidHighways": false,
        "avoidFerries": false
      },
      "languageCode": "en-US",
      "units": "IMPERIAL"
    });

    Map data = json.decode(response.body);
    print('data is $data');
    if (data["routes"] != null && data["routes"].isNotEmpty) {
      String encodedPolyline = data["routes"][0]["polyline"]["encodedPolyline"];
      return decodePolyline(
          encodedPolyline); // Decode the polyline into LatLng points
    } else {
      return [];
    }
  }

  Future<String> getEncodedRouteCoordinates(List<LatLng> locations) async {
    final headers = {
      "X-Goog-Api-Key": dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '',
      'Content-Type': 'application/json',
      'X-Goog-FieldMask':
          'routes.duration,routes.distanceMeters,routes.polyline.encodedPolyline'
    };

    const String mainApi =
        'https://routes.googleapis.com/directions/v2:computeRoutes';

    var response =
        await ClientService.post(fullPath: mainApi, head: headers, payload: {
      "origin": {
        "location": {
          "latLng": {
            "latitude": locations.first.latitude,
            "longitude": locations.first.longitude
          }
        }
      },
      "destination": {
        "location": {
          "latLng": {
            "latitude": locations.last.latitude,
            "longitude": locations.last.longitude
          }
        }
      },
      "travelMode": "DRIVE",
      "routingPreference": "TRAFFIC_AWARE",
      "computeAlternativeRoutes": false,
      "routeModifiers": {
        "avoidTolls": false,
        "avoidHighways": false,
        "avoidFerries": false
      },
      "languageCode": "en-US",
      "units": "IMPERIAL"
    });

    Map data = json.decode(response.body);
    print('data is $data');

    if (data["routes"] != null && data["routes"].isNotEmpty) {
      return data["routes"][0]["polyline"]["encodedPolyline"];
    } else {
      return "";
    }
  }

  // Decode the polyline points from Google Directions API response
  List<LatLng> decodePolyline(String polyline) {
    List<LatLng> polylineCoordinates = [];
    int index = 0, len = polyline.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = polyline.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = polyline.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      polylineCoordinates.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return polylineCoordinates;
  }

  Future<Map<String, int>?> calculateEtaAndDistance(
      LatLng origin, LatLng destination) async {
    final apiKey = 'AIzaSyBZ-8DWmwHZb-0EVH5Xo4O922FxzU0u7h8';
    final url = Uri.parse(
      'https://maps.googleapis.com/maps/api/distancematrix/json'
      '?origins=${origin.latitude},${origin.longitude}'
      '&destinations=${destination.latitude},${destination.longitude}'
      '&mode=driving&key=$apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final rows = data['rows'];
      if (rows != null && rows.isNotEmpty) {
        final elements = rows[0]['elements'];
        if (elements != null && elements.isNotEmpty) {
          final element = elements[0];
          final durationSec = element['duration']['value']; // in seconds
          final distanceMeters = element['distance']['value']; // in meters
          return {
            'etaSeconds': durationSec,
            'distanceMeters': distanceMeters,
          };
        }
      }
    }

    log('❌ Failed to calculate ETA and distance');
    return null;
  }

  Future<bool> tripStatusApi({String? rideId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath: '${rideServiceBaseUrl}ride/$rideId',
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );

      debugPrint('✅ get trip details body === ${res.body}');
      log('✅ get trip details body === ${res.body}');
      debugPrint('✅ get trip details status === ${res.statusCode}');

      final decodedResponse = json.decode(res.body);

      if (res.statusCode == 200) {
        final tripData = activeTripModelFromJson(res.body);
        activeTripData.value = tripData;
        activeTripData.refresh();

        final rideRequest = tripData.data?.rideRequest;
        final pickupCoords = rideRequest?.pickupLocation?.coordinates;
        final dropoffPolyline = tripData.data?.pickUpToDropOffPolyline;
        final stops = rideRequest?.optimizedStops ?? [];

        if (pickupCoords != null &&
            pickupCoords.length == 2 &&
            dropoffPolyline != null &&
            polylines.isEmpty &&
            rideMarkers.isEmpty) {
          final pickupLatLng = LatLng(pickupCoords[1], pickupCoords[0]);

          // Run async-heavy operations in parallel
          final results = await Future.wait([
            getRouteCoordinates([initialPosition.value, pickupLatLng]),
            Future.value(decodePoly(dropoffPolyline)),
            calculateEtaAndDistance(initialPosition.value, pickupLatLng),
            getEncodedRouteCoordinates([initialPosition.value, pickupLatLng]),
          ]);

          final driverToPickupRoute = results[0] as List<LatLng>;
          final dropoffRoute = results[1] as List<LatLng>;
          final etaDistance = results[2] as Map<String, dynamic>?;
          final encodedDriverPolyline = results[3] as String;

          driverPolyline.value = encodedDriverPolyline;
          driverPolyline.refresh();

          if (etaDistance != null) {
            driverPolylineEta.value =
                etaDistance['etaSeconds']?.toDouble() ?? 0.0;
            driverPolylineEta.refresh();
            driverPolylineDistance.value =
                etaDistance['distanceMeters']?.toDouble() ?? 0.0;
            driverPolylineDistance.refresh();
          }

          if (stops.isNotEmpty) {
            for (var i = 0; i < stops.length; i++) {
              final stop = stops[i];
              final location = stop.location;

              if (location?.latitude != null && location?.longitude != null) {
                rideMarkers.add(
                  Marker(
                    markerId: MarkerId('stop_point_${i + 1}'),
                    position: LatLng(location!.latitude!, location.longitude!),
                    infoWindow: InfoWindow(title: "Stop Point ${i + 1}"),
                    icon: AssetMapBitmap(
                      directionIcon.length > i
                          ? directionIcon[i]
                          : directionIcon.first,
                      height: 20,
                    ),
                  ),
                );
              }
            }
          }

          if (driverToPickupRoute.isNotEmpty && dropoffRoute.isNotEmpty) {
            final driverPolyline = Polyline(
              polylineId: const PolylineId('driver_to_pickup'),
              points: driverToPickupRoute,
              color: Colorx.primary,
              width: 10,
            );

            final dropPolyline = Polyline(
              polylineId: const PolylineId('pickup_to_dropoff'),
              points: dropoffRoute,
              color: Color.fromRGBO(119, 119, 119, 1),
              width: 10,
            );

            rideMarkers.add(Marker(
              markerId: const MarkerId('driver_location'),
              position: initialPosition.value,
              infoWindow: const InfoWindow(title: "Driver Location"),
              icon: AssetMapBitmap(carImage, height: 80),
            ));

            rideMarkers.add(Marker(
              markerId: const MarkerId('pickup_location'),
              position: pickupLatLng,
              infoWindow: const InfoWindow(title: "Pickup Location"),
              icon: AssetMapBitmap(pickupStart, height: 20),
            ));

            rideMarkers.add(Marker(
              markerId: const MarkerId('dropoff_location'),
              position: dropoffRoute.last,
              infoWindow: const InfoWindow(title: "Dropoff Location"),
              icon: AssetMapBitmap(dropoffEnd, height: 20),
            ));

            polylines.addAll([driverPolyline, dropPolyline]);
            polylines.refresh();
            update(); // Update the UI
          }
        }

        navigationToSpecificScreen(
          tripData.data?.timeLeftToRespond ?? 0,
          tripData.data?.status,
        );
        return true;
      } else if (res.statusCode == 404) {
        authenticationController.box.remove('rideId');
        locationSocket?.off('ride_${activeTripId.value}');
        activeTripId.value = '';
        activeTripId.refresh();
        showSnackBar(
          Get.context!,
          'Ride no longer available'.tr,
        );
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await tripStatusApi(
            rideId: rideId,
            isRefresh: true,
          );
        } else {
          return false;
        }
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else {
        showSnackBar(
          Get.context!,
          decodedResponse['message'] ??
              'Something went wrong fetching trip details',
        );
        return false;
      }
    } catch (e) {
      print('Error on getting trip details: $e');
      showSnackBar(Get.context!, 'Error getting trip details');
      return false;
    }
  }

  void navigationToSpecificScreen(int? timerLeft, String? status) async {
    if ((timerLeft ?? 0) > 0 && status == 'REQUESTING') {
      timer.value = timerLeft!;
      timer.refresh();
      isNormalRide.value = true;
      isNormalRide.refresh();
      isJumpStart.value = false;
      isJumpStart.refresh();
      gotRideNotification.value = true;
      gotRideNotification.refresh();
      isSoundPlay.value = true;
      isSoundPlay.refresh();
    } else if (status == 'ACCEPTED') {
      if (activeTripData.value.data != null &&
          activeTripData.value.data!.driverId ==
              authenticationController.newDriverModel.value.id) {
        isNormalRide.value = true;
        isNormalRide.refresh();
        isRideAccepted.value = true;
        isRideAccepted.refresh();
        isOnRouteDriver.value = true;
        isOnRouteDriver.refresh();
        isSoundPlay.value = false;
        isSoundPlay.refresh();
      } else {
        locationSocket?.off('ride_${activeTripId.value}');
        debugPrint(
            'Socket listener for ride_${activeTripId.value} closed/unregistered.');
        activeTripId.value = '';
        activeTripId.refresh();
        authenticationController.box.remove('rideId');
        isNormalRide.value = false;
        isNormalRide.refresh();
        isRideAccepted.value = false;
        isRideAccepted.refresh();
        notAcceptedNotification.value = false;
        notAcceptedNotification.refresh();
        gotRideNotification.value = false;
        gotRideNotification.refresh();
        isSoundPlay.value = false;
        isSoundPlay.refresh();
      }
    } else if (status == 'ONROUTE') {
      pickupLocation.value = LatLng(
        activeTripData.value.data!.rideRequest!.pickupLocation!.coordinates![1],
        activeTripData.value.data!.rideRequest!.pickupLocation!.coordinates![0],
      );

      pickupLocation.refresh();
      startPickUpETATimer();
      final driverToPickupRoute = await getRouteCoordinates(
          [initialPosition.value, pickupLocation.value]);

      final driverPolyline = Polyline(
        polylineId: const PolylineId('driver_to_pickup'),
        points: driverToPickupRoute,
        color: Colorx.primary,
        width: 10,
      );

      polylines.clear();
      polylines.add(driverPolyline);
      polylines.refresh();
      update();
      isNormalRide.value = true;
      isNormalRide.refresh();
      isRideAccepted.value = true;
      isRideAccepted.refresh();
      isOnRouteDriver.value = false;
      isOnRouteDriver.refresh();
      isDriverArrived.value = false;
      isDriverArrived.refresh();
      // Pass the polyline points as a List<LatLng> to startAutomatedRide

      if (isRideAccepted.value &&
          pickupLocation.value.latitude != 0.0 &&
          pickupLocation.value.longitude != 0.0) {
        checkDistance();
      }
    } else if (status == 'ARRIVED') {
      stopPickupEtaTimer();
      stopDroOfEtaTimer();

      isNormalRide.value = true;
      isNormalRide.refresh();
      isRideAccepted.value = true;
      isRideAccepted.refresh();
      isOnRouteDriver.value = false;
      isOnRouteDriver.refresh();
      isDriverArrived.value = true;
      isDriverArrived.refresh();
      isOTPValidate.value = true;
      isOTPValidate.refresh();
    } else if (status == 'VALIDATED') {
      isNormalRide.value = true;
      isNormalRide.refresh();
      isRideAccepted.value = true;
      isRideAccepted.refresh();
      isOnRouteDriver.value = false;
      isOnRouteDriver.refresh();
      isDriverArrived.value = true;
      isDriverArrived.refresh();
      isOTPValidate.value = true;
      isOTPValidate.refresh();
      isOTPCorrect.value = true;
      isOTPCorrect.refresh();
      isRideStart.value = false;
      isRideStart.refresh();
    } else if (status == 'ONGOING') {
      final rideRequest = activeTripData.value.data?.rideRequest;
      final stops = rideRequest?.optimizedStops ?? [];
      if (stops.isNotEmpty) {
        for (var i = 0; i < stops.length; i++) {
          final stop = stops[i];
          final location = stop.location;

          if (location?.latitude != null && location?.longitude != null) {
            rideMarkers.add(
              Marker(
                markerId: MarkerId('stop_point_${i + 1}'),
                position: LatLng(location!.latitude!, location.longitude!),
                infoWindow: InfoWindow(title: "Stop Point ${i + 1}"),
                icon: AssetMapBitmap(
                  directionIcon.length > i
                      ? directionIcon[i]
                      : directionIcon.first,
                  height: 20,
                ),
              ),
            );
          }
        }
      }
      final dropoffPolyline =
          activeTripData.value.data?.pickUpToDropOffPolyline;
      dropoffLocation.value = LatLng(
        activeTripData
            .value.data!.rideRequest!.dropoffLocation!.coordinates![1],
        activeTripData
            .value.data!.rideRequest!.dropoffLocation!.coordinates![0],
      );
      dropoffLocation.refresh();
      startDropOfUpETATimer();
      final dropoffRoute = decodePoly(dropoffPolyline ?? '');

      final dropPolyline = Polyline(
        polylineId: const PolylineId('pickup_to_dropoff'),
        points: dropoffRoute,
        color: Colorx.primary,
        width: 10,
      );

      polylines.clear();
      polylines.add(dropPolyline);
      polylines.refresh();
      update();
      isNormalRide.value = true;
      isNormalRide.refresh();
      isRideAccepted.value = true;
      isRideAccepted.refresh();
      isOnRouteDriver.value = false;
      isOnRouteDriver.refresh();
      isDriverArrived.value = true;
      isDriverArrived.refresh();
      isOTPValidate.value = true;
      isOTPValidate.refresh();
      isOTPCorrect.value = true;
      isOTPCorrect.refresh();
      isRideStart.value = true;
      isRideStart.refresh();
      isRideCompleted.value = false;
      isRideCompleted.refresh();

      if (isRideStart.value &&
          dropoffLocation.value.latitude != 0.0 &&
          dropoffLocation.value.longitude != 0.0) {
        checkDistanceDropoff();
      }
    } else if (status == 'CANCELED') {
      resetRideState(
        // clearTripId: !((activeTripData.value.data?.totalPrice ?? 0.0) > 0.0),
        clearTripId: true,
        isCustomerCancelled:
            activeTripData.value.data?.isCustomerCancelled ?? false,
        reason: activeTripData.value.data?.cancelledReason ?? 'Ride cancelled',
        dateTime: activeTripData.value.data?.acceptedAt,
        // goToRateRider: (activeTripData.value.data?.totalPrice ?? 0.0) > 0.0,
      );
      pickupLatLngForETA = null;
      dropOfLatLngForETA = null;
      stopPickupEtaTimer();
      stopDroOfEtaTimer();
    } else if (status == 'COMPLETED') {
      resetRideState(clearTripId: false, goToRateRider: true);
      pickupLatLngForETA = null;
      dropOfLatLngForETA = null;
      stopPickupEtaTimer();
      stopDroOfEtaTimer();
    }
  }

  void resetRideState(
      {required bool clearTripId,
      bool goToRateRider = false,
      bool isCustomerCancelled = false,
      String? reason,
      DateTime? dateTime}) async {
    locationSocket?.off('ride_${activeTripId.value}');
    debugPrint(
        'Socket listener for ride_${activeTripId.value} closed/unregistered.');
    if (clearTripId) {
      activeTripId.value = '';
      activeTripId.refresh();
      activeTripData.value = ActiveTripModel();
      activeTripData.refresh();
    }
    if (isCustomerCancelled) {
      cancelDialog(reason, dateTime);
    }
    authenticationController.box.remove('rideId');
    authenticationController.box.remove('unsent_payloads');
    authenticationController.box.remove('backgroundRideId');
    authenticationController.box.remove('backgroundRideData');

    isSoundPlay.value = false;
    locationUniqueIdCounter.value = 1;
    isRideAccepted.value = false;
    notAcceptedNotification.value = false;
    gotRideNotification.value = false;
    isNormalRide.value = false;
    isOnRouteDriver.value = false;
    isDriverArrived.value = false;
    isOTPError.value = false;
    otpError.value = '';
    isOTPValidate.value = false;
    isOTPCorrect.value = false;
    isRideStart.value = false;
    isRideCompleted.value = false;

    // Refresh all observables
    isSoundPlay.refresh();
    locationUniqueIdCounter.refresh();
    isRideAccepted.refresh();
    notAcceptedNotification.refresh();
    gotRideNotification.refresh();
    isNormalRide.refresh();
    isOnRouteDriver.refresh();
    isDriverArrived.refresh();
    isOTPError.refresh();
    otpError.refresh();
    isOTPValidate.refresh();
    isOTPCorrect.refresh();
    isRideStart.refresh();
    isRideCompleted.refresh();

    pickupLocation.value = LatLng(0.0, 0.0);
    pickupLocation.refresh();
    dropoffLocation.value = LatLng(0.0, 0.0);
    dropoffLocation.refresh();

    if (goToRateRider) {
      await getDriverInvoice(rideId: activeTripId.value).then((value) {
        if (value) {
          // goToInvoice();
          rating.value = 0;
          rateRiderBottomSheet();
        }
      });
    }
  }

  void rateRiderBottomSheet() {
    if (isRateSheetOpen.value) {
      log('bottom sheet already opened');
      return;
    }

    isRateSheetOpen.value = true;

    showModalBottomSheet(
        backgroundColor: Colors.white,
        isDismissible: false,
        context: Get.context!,
        isScrollControlled: true,
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              padding:
                  EdgeInsets.only(top: 24, left: 24, right: 24, bottom: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () {
                          Get.back();
                          rating.value = 0;
                          rating.refresh();
                          selectedIssuesList.clear();
                          selectedIssuesList.add('Late arrival');
                          moreIssues.value = false;
                          ratingController.clear();
                          activeTripId.value = '';
                          activeTripId.refresh();
                          authenticationController.getDriverInfo();
                          getHomeDriverAnalytics(
                              homeFromDate.value, homeToDate.value);
                          getDriverAnalytics(fromDate.value, toDate.value);
                          getDriverAnalyticsGraph();
                          Future.delayed(
                            Duration(seconds: 5),
                            () {
                              activeTripData.value = ActiveTripModel();
                              activeTripData.refresh();
                              log('Unsent payloads cleared');
                              authenticationController.storageBox
                                  .remove('unsent_payloads');
                            },
                          );
                        },
                        child: Text(
                          'Skip'.tr,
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
                  Obx(
                    () {
                      String getInitials(String? fullName) {
                        if (fullName == null || fullName.trim().isEmpty)
                          return '';
                        final names = fullName.trim().split(' ');
                        if (names.length == 1)
                          return names.first[0].toUpperCase();
                        return (names.first[0] + names.last[0]).toUpperCase();
                      }

                      final profilePic =
                          activeTripData.value.data?.customerInfo?.profilePic ??
                              '';
                      final fullName =
                          activeTripData.value.data?.customerInfo?.fullName ??
                              '';

                      return SizedBox(
                        width: 96,
                        height: 96,
                        child: CircleAvatar(
                          radius: 48,
                          backgroundColor: Colors.grey[200],
                          child: profilePic.isEmpty
                              ? Center(
                                  child: Text(
                                    getInitials(fullName),
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black54,
                                    ),
                                  ),
                                )
                              : ClipRRect(
                                  borderRadius: BorderRadius.circular(48),
                                  child: CachedNetworkImage(
                                    imageUrl: profilePic,
                                    width: 96,
                                    height: 96,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => Center(
                                      child: Text(
                                        getInitials(fullName),
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                    errorWidget: (context, url, error) =>
                                        Center(
                                      child: Text(
                                        getInitials(fullName),
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                  Gap(16),
                  Obx(
                    () => Text(
                      activeTripData.value.data?.customerInfo?.fullName ??
                          "Ashlynn Stanton",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600.0)
                        ],
                      ),
                    ),
                  ),
                  Gap(16),
                  Text(
                    'Rate your Rider'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                    ),
                  ),
                  Gap(16),
                  Center(
                    child: RatingBar.builder(
                      initialRating: rating.value.toDouble(),
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: false,
                      itemCount: 5,
                      itemSize: 40.0,
                      itemBuilder: (context, index) => const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rat) {
                        rating.value = rat.toInt();
                        rating.refresh();
                      },
                    ),
                  ),
                  Gap(20),
                  Obx(
                    () => rating.value == 0 || rating.value > 4
                        ? GestureDetector(
                            onTap: () =>
                                isReviewBoxShow.value = !isReviewBoxShow.value,
                            child: Text(
                              'Add your review'.tr,
                              style: TextStyle(
                                color: const Color(0xFF18C4B8),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF18C4B8),
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              Wrap(
                                spacing: 12, // horizontal spacing between chips
                                runSpacing: 9, // vertical spacing between rows
                                children: List.generate(
                                  moreIssues.value == false
                                      ? 8
                                      : issuesList.length,
                                  (index) {
                                    final issue = issuesList[index];
                                    return GestureDetector(
                                      onTap: () {
                                        if (!selectedIssuesList
                                                .contains(issue) &&
                                            selectedIssuesList.length >= 5) {
                                          showGetxSnackBar(
                                              'Note'.tr,
                                              'You can select up to 5 issues only.'
                                                  .tr);
                                        } else {
                                          if (selectedIssuesList
                                              .contains(issue)) {
                                            selectedIssuesList.remove(issue);
                                          } else {
                                            selectedIssuesList.add(issue);
                                          }
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 9),
                                        decoration: ShapeDecoration(
                                          color:
                                              selectedIssuesList.contains(issue)
                                                  ? const Color(0xFF18C4B8)
                                                  : Colors.white,
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              width: 1,
                                              color: const Color(0x4918C4B8),
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(999),
                                          ),
                                        ),
                                        child: Text(
                                          issue.tr,
                                          style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 500.0)
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              moreIssues.value == false
                                  ? Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Gap(24),
                                        GestureDetector(
                                          onTap: () => moreIssues.value = true,
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                'More issues'.tr,
                                                style: TextStyle(
                                                  color:
                                                      const Color(0xFF18C4B8),
                                                  fontSize: 10,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 400.0),
                                                  ],
                                                ),
                                              ),
                                              Gap(4),
                                              Icon(
                                                Icons.chevron_right_sharp,
                                                size: 16,
                                                color: Colorx.primary,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    )
                                  : SizedBox.shrink(),
                            ],
                          ),
                  ),
                  Obx(
                    () => isReviewBoxShow.value
                        ? Column(
                            children: [
                              Gap(30),
                              TextField(
                                onTapOutside: (event) {
                                  FocusScope.of(context).unfocus();
                                },
                                controller: ratingController,
                                maxLines: 4,
                                decoration: InputDecoration(
                                    hintText: 'Add your review here...'.tr,
                                    hintStyle: TextStyle(
                                      color: Color(0xFFAAAAAA),
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: <FontVariation>[
                                        FontVariation('wght', 400.0)
                                      ],
                                    )),
                              ),
                            ],
                          )
                        : SizedBox.shrink(),
                  ),
                  Gap(40),
                  Container(
                    height: 46,
                    padding: const EdgeInsets.all(10),
                    decoration: ShapeDecoration(
                      color: const Color(0xFFEEEEEE),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      '€ ${(activeTripData.value.data?.payToDriver ?? 0.0).toStringAsFixed(2)} - ${((activeTripData.value.data?.rideRequest?.totalEta ?? 0) / 60).round()} min',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF111111),
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                  ),
                  Gap(30),
                  FilledButton(
                      onPressed: () async {
                        if (rating.value == 0) {
                          showGetxSnackBar('Feedback Required'.tr,
                              'Please provide a rating.'.tr);
                        } else if (rating.value >= 1 &&
                            rating.value <= 4 &&
                            selectedIssuesList.isEmpty) {
                          showGetxSnackBar(
                              'Feedback Required'.tr,
                              'Please provide rating and reason for your review.'
                                  .tr);
                        } else {
                          print('pressed');
                          if (ratingController.text.isEmpty) {
                            ratingController.text =
                                selectedIssuesList.join(', ');
                          }
                          authenticationController.getDriverInfo();
                          getHomeDriverAnalytics(
                              homeFromDate.value, homeToDate.value);
                          getDriverAnalytics(fromDate.value, toDate.value);
                          getDriverAnalyticsGraph();
                          await onRatingRide(
                                  rideId: activeTripId.value,
                                  rating: rating.value,
                                  comments: ratingController.text)
                              .then(
                            (value) {
                              if (value) {
                                Get.back();
                                rating.value = 0;
                                rating.refresh();
                                selectedIssuesList.clear();
                                selectedIssuesList.add('Late arrival');
                                moreIssues.value = false;
                                ratingController.clear();
                                activeTripId.value = '';
                                activeTripId.refresh();
                                Future.delayed(
                                  Duration(seconds: 5),
                                  () {
                                    activeTripData.value = ActiveTripModel();
                                    activeTripData.refresh();
                                    log('Unsent payloads cleared');
                                    authenticationController.storageBox
                                        .remove('unsent_payloads');
                                  },
                                );
                              }
                            },
                          );
                        }
                      },
                      style: FilledButton.styleFrom(
                        fixedSize: Size(Get.size.width, 56),
                      ),
                      child: Text("Done".tr))
                ],
              ),
            ),
          );
        }).whenComplete(() {
      log('bottom sheet closed');
      isRateSheetOpen.value = false;
    });
  }

  Future<bool> getDriverInvoice(
      {String? rideId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath: '${rideServiceBaseUrl}ride/invoice/$rideId',
        // path: "drivers/status",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('get driver invoice body ===${res.body.toString()}');
      log('get driver invoice status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        invoiceData.value = invoiceModelFromJson(res.body);
        invoiceData.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getDriverInvoice(rideId: rideId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Something went wrong on getting driver invoice');
        return false;
      }
    } catch (e) {
      print('Error on getting driver invoice ${e.toString()}');
      return false;
    }
  }

  // to send the location stored in local storage
  Future<bool> offlineLocationSend(
      {String? rideId, List? offlineLocation, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final List<Map<String, dynamic>> formattedLocations =
          (offlineLocation ?? []).map((location) {
        return {
          'ride_id': location['ride_id'].toString(),
          'longitude': location['longitude'] is String
              ? double.parse(location['longitude'])
              : location['longitude'],
          'latitude': location['latitude'] is String
              ? double.parse(location['latitude'])
              : location['latitude'],
          'updated_at': location['location_timestamp'] is String
              ? int.parse(location['location_timestamp'])
              : location['location_timestamp'],
          'location_unique_id': location['location_unique_id'] is String
              ? int.parse(location['location_unique_id'])
              : location['location_unique_id'],
        };
      }).toList();

      final bodyData = {
        'locations': formattedLocations,
      };

      log('offline location body data === ${bodyData.toString()}');

      final res = await ClientService.put(
        fullPath: '${rideServiceBaseUrl}ride/offline-locations/$rideId',
        // path: "drivers/analytics",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: bodyData,
      );
      log('driver offline location body ===${res.body.toString()}');
      log('driver offline location status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await offlineLocationSend(
              rideId: rideId,
              offlineLocation: offlineLocation,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(
            Get.context!,
            decodedResponse['message'] ??
                'Sending Driver offline location failed');
        return false;
      }
    } catch (e) {
      print('Error sending driver offline location ${e.toString()}');
      return false;
    }
  }

  // to get status of driver in init state
  Future<bool> getDriverAnalytics(DateTime from, DateTime to,
      {bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final formattedFrom =
          DateFormat('yyyy-MM-dd').format(from); // "2025-06-11"

      final formattedTo = DateFormat('yyyy-MM-dd').format(to); // "2025-06-11"

      log('From Date: $fromDate');
      log('To Date: $toDate');

      final queryParams = {
        'service_type': tabBarSelection.value == 'Regular'
            ? 'REGULAR'
            : tabBarSelection.value == 'Bold miles'
                ? 'BOLD_MILES'
                : 'THIRD_PARTY',
        'from': formattedFrom,
        'to': formattedTo,
      };
      final res = await ClientService.get(
        path: "analytics/${authenticationController.newDriverModel.value.id}",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        queryParameters: queryParams,
      );
      log('driver analytics body ===${res.body.toString()}');
      log('driver analytics status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        newDriverAnalytics.value = newDriverAnalyticsModelFromJson(res.body);
        newDriverAnalytics.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getDriverAnalytics(from, to, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Getting Driver analytics failed');
        return false;
      }
    } catch (e) {
      print('Error getting analytics status ${e.toString()}');
      return false;
    }
  }

  // to get graph data of earning section
  Future<bool> getDriverAnalyticsGraph({bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }

      final res = await ClientService.get(
        path: "analytics/weekly/earnings-breakdown",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('driver graph body ===${res.body.toString()}');
      log('driver graph status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        earningGraphData.value = graphDataModelFromJson(res.body);
        earningGraphData.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getDriverAnalyticsGraph(isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Getting Driver graph data failed');
        return false;
      }
    } catch (e) {
      print('Error getting driver graph data ${e.toString()}');
      return false;
    }
  }

  // to get status of driver in init state
  Future<bool> getHomeDriverAnalytics(DateTime from, DateTime to,
      {bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final formattedFrom =
          DateFormat('yyyy-MM-dd').format(from); // "2025-06-11"

      final formattedTo = DateFormat('yyyy-MM-dd').format(to); // "2025-06-11"

      log('From Home Date: $from');
      log('To Home Date: $to');

      final queryParams = {
        'service_type': tabBarSelection.value == 'Regular'
            ? 'REGULAR'
            : tabBarSelection.value == 'Bold miles'
                ? 'BOLD_MILES'
                : 'THIRD_PARTY',
        'from': formattedFrom,
        'to': formattedTo,
      };
      final res = await ClientService.get(
        path: "analytics/${authenticationController.newDriverModel.value.id}",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        queryParameters: queryParams,
      );
      log('home driver analytics body ===${res.body.toString()}');
      log('home driver analytics status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        homeDriverAnalytics.value = newDriverAnalyticsModelFromJson(res.body);
        homeDriverAnalytics.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getHomeDriverAnalytics(from, to, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Getting Driver analytics failed');
        return false;
      }
    } catch (e) {
      print('Error getting analytics status ${e.toString()}');
      return false;
    }
  }

// Helper to get ordinal suffix (st, nd, rd, th)
  String getDayWithSuffix(int day) {
    if (day >= 11 && day <= 13) return '${day}th';
    switch (day % 10) {
      case 1:
        return '${day}st';
      case 2:
        return '${day}nd';
      case 3:
        return '${day}rd';
      default:
        return '${day}th';
    }
  }

  String formatToMonthDayYear(DateTime date) {
    return DateFormat('MMMM d, yyyy').format(date);
  }

  String formatWeekRange(DateTime startDate) {
    final endDate = startDate.add(const Duration(days: 7));

    final startDay = startDate.day;
    final endDay = endDate.day;

    final startMonth = DateFormat('MMM').format(startDate);
    final endMonth = DateFormat('MMM').format(endDate);
    final year = startDate.year;

    if (startMonth == endMonth) {
      return '$startDay–$endDay $startMonth $year';
    } else {
      return '$startDay $startMonth–$endDay $endMonth $year';
    }
  }

  String formatToMonth(DateTime date) {
    return DateFormat('MMMM yyyy').format(date); // e.g., April
  }

  Future<bool> driverInvoiceSeen(
      {String? rideId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.put(
        fullPath: '${rideServiceBaseUrl}ride/invoice/$rideId',
        // path: "drivers/status",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {},
      );
      log('driver invoice seen body ===${res.body.toString()}');
      log('driver invoice seen status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await driverInvoiceSeen(rideId: rideId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      print('Error on driver invoice seen ${e.toString()}');
      return false;
    }
  }

  Future<bool> getHeatMap(LatLng position, {bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.post(
        fullPath: '${rideServiceBaseUrl}heatmaps',
        // path: "drivers/status",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
        payload: {
          "longitude": position.longitude,
          "latitude": position.latitude,
        },
      );

      log('heat maps response body ===${res.body.toString()}');
      log('heat maps response status ===${res.statusCode.toString()}');
      var decodedResponse = json.decode(res.body);
      if (res.statusCode == 200) {
        final heatMap = heatMapsModelFromJson(res.body);
        final locations = heatMap.data?.locations ?? [];

        if (locations.isEmpty) {
          debugPrint("⚠️ No heatmap locations provided.");
          return false;
        }
        // 🧹 Remove old heat map circles only
        circles.removeWhere((c) => c.circleId.value.startsWith('heat_map_'));

        for (var i = 0; i < locations.length; i++) {
          final center = locations[i].center;

          if (center != null && center.length == 2) {
            final latitude = center[1]; // Y = latitude
            final longitude = center[0]; // X = longitude

            final circle = Circle(
              circleId: CircleId('heat_map_${i + 1}'),
              center: LatLng(latitude, longitude),
              radius: 60,
              fillColor: const Color.fromRGBO(217, 217, 217, 1),
              strokeColor: const Color.fromRGBO(221, 32, 37, 1),
              strokeWidth: 2,
            );
            circles.add(circle);
            debugPrint("🧭 Circle added at $latitude, $longitude");
          } else {
            debugPrint("❌ Invalid center: $center");
          }
        }
        circles.refresh();

        debugPrint("✅ Total circles now: ${circles.length}");

        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getHeatMap(position, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!,
            decodedResponse['message'] ?? 'Getting heat maps failed');
        return false;
      }
    } catch (e) {
      print('Error on heat maps response ${e.toString()}');
      return false;
    }
  }

  void cancelDialog(String? reason, DateTime? dateTime) {
    if (isCancelDialogOpen.value) {
      debugPrint('dialog already opened');
      return;
    }
    isCancelDialogOpen.value = true;

    showDialog(
      context: Get.context!,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding:
              EdgeInsets.only(top: 20, left: 23, right: 23, bottom: 30),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(cancelImage),
              Gap(24),
              Text(
                'Ride Cancelled by Rider'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              Gap(32),
              dateTime != null
                  ? Column(
                      children: [
                        Text(
                          'Reason for cancellation'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF18C4B8),
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Gap(8),
                        Text(
                          reason?.replaceAll('_', ' ') ??
                              'Reason for cancellation'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              Gap(30),
              FilledButton(
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.width, 48),
                ),
                onPressed: () {
                  Get.back();
                },
                child: Text(
                  'Go Home'.tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 700.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ).then((value) {
      debugPrint('dialog closed');
      isCancelDialogOpen.value = false;
    });
  }

  // function for invoice screen
  String formatAppBarDateTime(DateTime dateTime) {
    // Format for "2 Aug, 6:17 AM/PM"
    DateFormat dateFormat = DateFormat('d MMM,yyyy, h:mma');

    // Convert the DateTime object to the desired format
    return dateFormat.format(dateTime);
  }

  void onInvoiceMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void goToInvoice() async {
    invoiceMarkers.clear();
    invoicePolylines.clear();
    invoiceCurrentPosition.value = LatLng(
        activeTripData
                .value.data?.rideRequest?.pickupLocation?.coordinates?[1] ??
            0.0,
        activeTripData
                .value.data?.rideRequest?.pickupLocation?.coordinates?[0] ??
            0.0);
    invoiceCurrentPosition.refresh();
    await mapWithPolyline(
        LatLng(
            activeTripData
                    .value.data?.rideRequest?.pickupLocation?.coordinates?[1] ??
                0.0,
            activeTripData
                    .value.data?.rideRequest?.pickupLocation?.coordinates?[0] ??
                0.0),
        LatLng(
            activeTripData.value.data?.rideRequest?.dropoffLocation
                    ?.coordinates?[1] ??
                0.0,
            activeTripData.value.data?.rideRequest?.dropoffLocation
                    ?.coordinates?[0] ??
                0.0));
    Get.to(() => const InvoiceScreen());
  }

  mapWithPolyline(LatLng pickUpLocation, LatLng dropoffLocation) async {
    _setMarkers(pickUpLocation, dropoffLocation);
    await updatePolyline(pickUpLocation, dropoffLocation);
  }

  void _setMarkers(LatLng pickUpLocation, LatLng dropoffLocation) {
    // Set Pickup Marker
    invoiceMarkers.add(
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickUpLocation,
        infoWindow: const InfoWindow(title: "Pickup Location"),
        icon: AssetMapBitmap(pickuppng, height: 30),
      ),
    );

    // Set Dropoff Marker
    invoiceMarkers.add(
      Marker(
        markerId: const MarkerId('dropoff'),
        position: dropoffLocation,
        infoWindow: const InfoWindow(title: "Dropoff Location"),
        icon: AssetMapBitmap(dropoffpng, height: 30),
      ),
    );
  }

  Future<void> updatePolyline(
      LatLng pickUpLocation, LatLng dropoffLocation) async {
    List<LatLng> routeCoordinates =
        await getRouteCoordinates([pickUpLocation, dropoffLocation]);

    if (routeCoordinates.isNotEmpty) {
      Polyline polyline = Polyline(
        polylineId: const PolylineId('route'),
        points: routeCoordinates,
        color: Colors.black,
        width: 5,
        patterns: [PatternItem.dash(20), PatternItem.gap(8)],
      );

      invoicePolylines.clear();
      invoicePolylines.add(polyline);
      update(); // Update the UI
    }
  }

  String getWeeklyPerformanceRating(int accepted, int total) {
    if (total == 0) return '☹️ Poor';

    final double percent = (accepted / total) * 100;

    if (percent >= 89) {
      return '🥳 Excellent';
    } else if (percent >= 80) {
      return '🤩 Great';
    } else if (percent >= 62) {
      return '😍 Good';
    } else if (percent >= 56) {
      return '😊 Average';
    } else if (percent >= 42) {
      return '🙂 Fair';
    } else {
      return '☹️ Poor';
    }
  }

  String getWeeklyPerformanceRatingWithoutEmoji(int accepted, int total) {
    if (total == 0) return 'Poor';

    final double percent = (accepted / total) * 100;

    if (percent >= 89) {
      return 'Excellent';
    } else if (percent >= 80) {
      return 'Great';
    } else if (percent >= 62) {
      return 'Good';
    } else if (percent >= 56) {
      return 'Average';
    } else if (percent >= 42) {
      return 'Fair';
    } else {
      return 'Poor';
    }
  }
}

/// Custom internal ticker provider
class _TickerProvider implements TickerProvider {
  final List<Ticker> _tickers = [];

  @override
  Ticker createTicker(TickerCallback onTick) {
    final ticker = Ticker(onTick);
    _tickers.add(ticker);
    return ticker;
  }

  void dispose() {
    for (final ticker in _tickers) {
      ticker.dispose();
    }
    _tickers.clear();
  }
}

class LatLngTween extends Tween<LatLng> {
  LatLngTween({required LatLng begin, required LatLng end})
      : super(begin: begin, end: end);

  @override
  LatLng lerp(double t) => LatLng(
        begin!.latitude + (end!.latitude - begin!.latitude) * t,
        begin!.longitude + (end!.longitude - begin!.longitude) * t,
      );
}

class Coordinate {
  final double latitude;
  final double longitude;

  const Coordinate({required this.latitude, required this.longitude});

  double distanceTo(Coordinate other) {
    return Geolocator.distanceBetween(
      latitude,
      longitude,
      other.latitude,
      other.longitude,
    );
  }

  LatLng toLatLng() => LatLng(latitude, longitude);
}
