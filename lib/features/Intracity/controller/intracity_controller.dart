import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:bold_driver/features/Intracity/model/initiatechat_model.dart';
import 'package:bold_driver/features/Intracity/model/intercity_model.dart';
import 'package:bold_driver/features/Intracity/model/messages_model.dart';
import 'package:bold_driver/features/Intracity/model/specificintercitydetail_model.dart'
    as specificIntercityRide;
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/Intracity/view/chatscreen_view.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
// import 'package:qr_code_scanner/qr_code_scanner.dart';
import '../../../util/api/api_helper.dart';
import '../model/intercity_cancel_ride_model.dart'
    as intercity_cancel_ride_model;
import '../view/intercity_detail.dart';

class IntracityController extends GetxController {
  RxBool isCompleted = false.obs;
  RxBool isCanceled = false.obs;
  RxInt seats = 1.obs;
  RxString dateForIntercity = ''.obs;
  RxString timeForIntercity = ''.obs;
  RxBool isAgreeConditions = false.obs;
  TextEditingController amountController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  RxBool isRequestButton = false.obs;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  // QRViewController? qrController;
  RxString result = ''.obs;

  // list for showing intercity data
  var incomingRidesData = IntercityRideModel().obs;
  var completedRidesData = IntercityRideModel().obs;
  var canceledRidesData =
      intercity_cancel_ride_model.IntercityRideCancelModel().obs;
  var specificRide = Ride().obs;
  RxBool isLoading = false.obs;

  // list for showing specific intercity ride data
  var specificIntercityDetail =
      specificIntercityRide.SpecificIntercityRideModel().obs;
  // initiate chat data
  var initiateChatResponse = InitiateChatModel().obs;
  RxList<MessagesModel> messagesResponse = <MessagesModel>[].obs;

  // Observable variables
  var currentPickupPosition = const LatLng(31.5204, 74.3587).obs;
  var currentPickupAddress = 'Loading...'.obs;
  var currentDropoffPosition = const LatLng(31.5204, 74.3587).obs;
  var currentDropoffAddress = 'Loading...'.obs;
  var polylines = <Polyline>{}.obs;
  var markers = <Marker>{}.obs;
  HomeController homeController = Get.put(HomeController());

  GoogleMapController? pickupMapController;
  GoogleMapController? dropoffMapController;
  GoogleMapController? mapController;

  // variable for cancel intercity
  RxString selectedReason = ''.obs;
  RxBool isCanceling = false.obs;

  // List of reasons
  List<String> reasons = [
    "I have changed my mind",
    "Created by mistake",
    "I have some emergency",
    "I’m no more interested",
    "Other",
  ];

  // var remainingSeconds = 900.obs;
  var remainingSeconds = 3.obs;
  Timer? _timer;

  // void onQRViewCreated(QRViewController controller) {
  //   qrController = controller;
  //   qrController?.scannedDataStream.listen((scanData) async {
  //     log('ID======: ${scanData.code}');
  //     if (scanData.code != null) {
  //       qrController?.pauseCamera();
  //       await _handleQRData(scanData.code!);
  //     }
  //   });
  // }

  // Future<void> _handleQRData(String qrText) async {
  //   try {
  //     final regex = RegExp(r'ride_id:\s*([\w\d]+),\s*user_id:\s*([\w\d]+)');
  //     final match = regex.firstMatch(qrText);

  //     if (match != null) {
  //       final String rideId = match.group(1)!;
  //       final String userId = match.group(2)!;

  //       // Use the extracted values
  //       print('ID======: $rideId');
  //       print('ID======: $userId');

  //       final isBoarded = await boardPassenger(rideId: rideId, userId: userId);
  //       if (isBoarded) {
  //         log('Passenger successfully boarded. Fetching details...');
  //         final detail = await getSpecificDetail(isNavigate: false);
  //         log('Fetched details: $detail');
  //         Get.back(); // Go back only after successful detail fetch
  //       } else {
  //         log('Boarding failed, resuming camera...');
  //         qrController?.resumeCamera();
  //       }
  //     } else {
  //       log('No match found for QR data.');
  //       qrController?.resumeCamera();
  //     }
  //   } catch (e) {
  //     // Handle API call failure (optional)
  //     print('Error during API call: $e');
  //   }
  // }

  // to get specific ride detail
  Future<bool> boardPassenger(
      {required String rideId, required String userId}) async {
    try {
      final res = await ClientService.post(
        path: "/ride/driver/intracity/board",
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        payload: {
          "rider_id": userId,
          "ride_id": rideId,
        },
      );
      log('getting board passenger ===${res.body.toString()}');
      log('getting board passenger status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(
            Get.context!, 'Getting board passenger failed ${res.body}');
        return false;
      }
    } catch (e) {
      print('Error getting board passenger ${e.toString()}');
      return false;
    }
  }

  // void pauseCamera() {
  //   qrController?.pauseCamera();
  // }

  // void resumeCamera() {
  //   qrController?.resumeCamera();
  // }

  void clearFields() {
    selectedReason.value = '';
    isAgreeConditions.value = false;
    seats.value = 1;
    dateForIntercity.value = '';
    timeForIntercity.value = '';
    amountController.clear();
    descriptionController.clear();
    isCompleted.value = false;
    isRequestButton.value = false;
  }

  @override
  void onInit() async {
    super.onInit();
    await updateRides();
    Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
    ).then(
      (value) {
        log('current location ${value.longitude}');
        currentPickupPosition.value = LatLng(value.latitude, value.longitude);
        currentPickupPosition.refresh();
        currentDropoffPosition.value = LatLng(value.latitude, value.longitude);
        currentDropoffPosition.refresh();
        updatePickupAddress(LatLng(value.latitude, value.longitude));
        updateDropoffAddress(LatLng(value.latitude, value.longitude));
      },
    );
    pickupMapController
        ?.animateCamera(CameraUpdate.newLatLng(currentPickupPosition.value));
    dropoffMapController
        ?.animateCamera(CameraUpdate.newLatLng(currentDropoffPosition.value));
  }

  @override
  void onClose() {
    super.onClose();
    _timer?.cancel();
    pickupMapController?.dispose();
    dropoffMapController?.dispose();
    // qrController?.dispose();
  }

  // Function to get month string
  String getMonthString(int month) {
    const monthNames = [
      "", // 0 index unused
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return monthNames[month];
  }

  // Function to format time in AM/PM
  String formatTime(DateTime dateTime) {
    int hour = dateTime.hour;
    String amPm = hour >= 12 ? 'PM' : 'AM';

    // Convert to 12-hour format
    hour = hour % 12;
    if (hour == 0) hour = 12; // Adjust hour 0 to 12 for PM/AM display

    return "${hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')} $amPm";
  }

  updateRides() async {
    isLoading.value = true;
    await getInterCityUpcomingRides();
    await getInterCityCompletedRides();
    await getInterCityCancelledRides();
    isLoading.value = false;
  }

  String convertMinutesToHoursAndMinutes(int totalMinutes) {
    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    String hourLabel = 'h';
    String minuteLabel = 'm';

    return "$hours $hourLabel $minutes $minuteLabel";
  }

  // Start the timer
  void startTimer() {
    // remainingSeconds.value = 900;
    remainingSeconds.value = 3;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--; // Decrease remaining time by 1 second
      } else {
        timer.cancel(); // Stop the timer when it reaches 0
        // Get.delete<HomeController>();
        homeController.selectedIndex.value = 0;
        Get.offAll(() =>
            const HomeBottomNavigationView()); // Navigate back when the timer ends
      }
    });
  }

  // Format seconds into MM:SS format
  String get formattedTime {
    int minutes = remainingSeconds.value ~/ 60;
    int seconds = remainingSeconds.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void setSelectedReason(String reason) {
    selectedReason.value = reason;
  }

  mapWithPolyline() async {
    _setMarkers();
    await updatePolyline();
  }

  Future<void> updatePolyline() async {
    List<LatLng> routeCoordinates = await getRouteCoordinates(
        [currentPickupPosition.value, currentDropoffPosition.value]);

    if (routeCoordinates.isNotEmpty) {
      Polyline polyline = Polyline(
        polylineId: const PolylineId('route'),
        points: routeCoordinates,
        color: Colors.black,
        width: 5,
        patterns: [PatternItem.dash(20), PatternItem.gap(8)],
      );

      polylines.clear();
      polylines.add(polyline);
      update(); // Update the UI
    }
  }

  void _setMarkers() {
    // Set Pickup Marker
    markers.add(
      Marker(
        markerId: const MarkerId('pickup'),
        position: currentPickupPosition.value,
        infoWindow: const InfoWindow(title: "Pickup Location"),
        icon: AssetMapBitmap(pickuppng, height: 30),
      ),
    );

    // Set Dropoff Marker
    markers.add(
      Marker(
        markerId: const MarkerId('dropoff'),
        position: currentDropoffPosition.value,
        infoWindow: const InfoWindow(title: "Dropoff Location"),
        icon: AssetMapBitmap(dropoffpng, height: 30),
      ),
    );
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

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void onMapDropoffCreated(GoogleMapController controller) {
    dropoffMapController = controller;
    update();
  }

  void onMapPickupCreated(GoogleMapController controller) {
    pickupMapController = controller;
    update();
  }

  // Method to update marker position
  void updateMarkerDropoffPosition(LatLng newPosition) async {
    currentDropoffPosition.value = newPosition;
    // await updateDropoffAddress(newPosition);
  }

  void updateMarkerPickoffPosition(LatLng newPosition) async {
    currentPickupPosition.value = newPosition;
    // await updatePickupAddress(newPosition);
  }

  // Reverse geocoding to get the address
  Future<void> updateDropoffAddress(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        currentDropoffAddress.value =
            "${place.street}, ${place.locality}, ${place.country}";
      }
    } catch (e) {
      currentDropoffAddress.value = "Unknown location";
    }
  }

  Future<void> updatePickupAddress(LatLng position) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        currentPickupAddress.value =
            "${place.street}, ${place.locality}, ${place.country}";
      }
    } catch (e) {
      currentPickupAddress.value = "Unknown location";
    }
  }

  void selectTimeForInterCity() async {
    String? selectedDate = await selectTime(Get.context!);

    if (selectedDate.isNotEmpty) {
      timeForIntercity.value = selectedDate;
    }
  }

  void selectDateForInterCity() async {
    String? selectedDate = await pickDateString(Get.context!);

    if (selectedDate != null) {
      DateTime parsedDate = DateTime.parse(selectedDate);

      String formattedDate = DateFormat('dd/MM/yyyy').format(parsedDate);

      dateForIntercity.value = formattedDate;
    }
  }

  String convertToISO8601() {
    try {
      // Parse the date in 'dd/MM/yyyy' format
      DateFormat dateFormat = DateFormat('dd/MM/yyyy');
      DateTime parsedDate = dateFormat.parse(dateForIntercity.value);

      // Parse the time in 'hh:mm a' format (for AM/PM)
      DateFormat timeFormat = DateFormat('hh:mm a');
      DateTime parsedTime = timeFormat.parse(timeForIntercity.value);

      // Combine the date and time into one DateTime object
      DateTime combinedDateTime = DateTime(
        parsedDate.year,
        parsedDate.month,
        parsedDate.day,
        parsedTime.hour,
        parsedTime.minute,
      );

      // Convert to ISO8601 format
      return combinedDateTime.toIso8601String();
    } catch (e) {
      print("Error parsing date and time: $e");
      return "";
    }
  }

  // for canceling ride
  Future<bool> cancelRide(String id, String reason) async {
    try {
      log('id is $id');
      log('reason is $reason');
      final url = Uri.parse('${baseUrl}api/boldriders/ride/$id/cancel');
      log('reason is $url');
      isCanceling.value = true;
      final res = await http.put(
        url,
        headers: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        body: jsonEncode(
          {
            'cancellation_reason': reason,
          },
        ),
      );
      log('CANCELED ride===${res.body.toString()}');
      log('CANCELED ride status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        return true;
      } else {
        showSnackBar(Get.context!, 'Cancel Intercity Ride Error ${res.body}');
        return false;
      }
    } catch (e) {
      print('Error cancelling ride ${e.toString()}');
      return false;
    } finally {
      isCanceling.value = false;
    }
  }

  // to get all cancelled rides
  Future<bool> getInterCityCancelledRides() async {
    try {
      final res = await ClientService.get(
        path: "/ride/driver/intracity",
        queryParameters: {
          "type": "CANCELED",
        },
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('get all intercity CANCELED ===${res.body.toString()}');
      log('get all intercity CANCELED status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        canceledRidesData.value =
            intercity_cancel_ride_model.IntercityRideCancelModel();
        var decodedResponse = jsonDecode(res.body);
        intercity_cancel_ride_model.IntercityRideCancelModel
            intercityRideModel =
            intercity_cancel_ride_model.IntercityRideCancelModel.fromJson(
                decodedResponse);
        canceledRidesData.value = intercityRideModel;
        canceledRidesData.refresh();
        return true;
      } else {
        showSnackBar(
            Get.context!, 'Getting All intercity cancelled ride failed');
        return false;
      }
    } catch (e) {
      print('Error getting all intercity cancelled ride ${e.toString()}');
      return false;
    }
  }

  // to get all rides
  Future<bool> getInterCityCompletedRides() async {
    try {
      final res = await ClientService.get(
        path: "/ride/driver/intracity",
        queryParameters: {
          "type": "completed",
        },
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('get all intercity completed ===${res.body.toString()}');
      log('get all intercity completed status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        completedRidesData.value = IntercityRideModel();
        var decodedResponse = jsonDecode(res.body);
        IntercityRideModel intercityRideModel =
            IntercityRideModel.fromJson(decodedResponse);
        completedRidesData.value = intercityRideModel;
        completedRidesData.refresh();
        return true;
      } else {
        showSnackBar(
            Get.context!, 'Getting All intercity completed ride failed');
        return false;
      }
    } catch (e) {
      print('Error getting all intercity completed ride ${e.toString()}');
      return false;
    }
  }

  // to get all upcoming rides
  Future<bool> getInterCityUpcomingRides() async {
    try {
      final res = await ClientService.get(
        path: "/ride/driver/intracity",
        queryParameters: {
          "type": "incomming",
        },
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('get all intercity ===${res.body.toString()}');
      log('get all intercity status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        incomingRidesData.value = IntercityRideModel();
        var decodedResponse = jsonDecode(res.body);
        IntercityRideModel intercityRideModel =
            IntercityRideModel.fromJson(decodedResponse);
        // Filter rides where completed is false (indicating PENDING)
        List<Ride> pendingRides = intercityRideModel.ride
                ?.where((ride) => ride.rideStatus == 'PENDING')
                .toList() ??
            [];

        incomingRidesData.value = IntercityRideModel(ride: pendingRides);
        incomingRidesData.refresh();
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting All intercity ride failed');
        return false;
      }
    } catch (e) {
      print('Error getting all intercity ride ${e.toString()}');
      return false;
    }
  }

  void selectedRide(Ride data) async {
    specificRide.value = data;
    specificRide.refresh();
    await getSpecificDetail(isNavigate: true);
  }

  // to get specific ride detail
  Future<bool> getSpecificDetail({required bool isNavigate}) async {
    try {
      final res = await ClientService.get(
        path: "/ride/driver/intracity/${specificRide.value.id}",
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('get specific intercity ===${res.body.toString()}');
      log('get specific intercity status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        specificIntercityDetail.value =
            specificIntercityRide.SpecificIntercityRideModel();
        var decodedResponse = jsonDecode(res.body);
        specificIntercityRide.SpecificIntercityRideModel
            specificIntercityRideModel =
            specificIntercityRide.SpecificIntercityRideModel.fromJson(
                decodedResponse);
        specificIntercityDetail.value = specificIntercityRideModel;
        specificIntercityDetail.refresh();
        isNavigate ? Get.to(() => const IntercityDetailView()) : null;
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting All intercity ride failed');
        return false;
      }
    } catch (e) {
      print('Error getting all intercity ride ${e.toString()}');
      return false;
    }
  }

  initateChat(String userId) async {
    await createChat(userId);
  }

  Future<bool> getOldMessages() async {
    try {
      final res = await ClientService.get(
        fullPath:
            'https://boldrides.com/api/boldriders/chat/messages/${initiateChatResponse.value.chat!.id}',
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
      );
      log('old chat ===${res.body.toString()}');
      log('old chat ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        messagesResponse.clear();
        var decodedResponse = jsonDecode(res.body);
        List<MessagesModel> tempList = [];
        for (var i = 0; i < decodedResponse.length; i++) {
          tempList.add(MessagesModel.fromJson(decodedResponse[i]));
        }
        messagesResponse.addAll(tempList);
        messagesResponse.refresh();
        Get.to(() => const ChatScreenView());
        return true;
      } else {
        showSnackBar(Get.context!, 'Can\'t get old chat');
        return false;
      }
    } catch (e) {
      print('Error getting old chat ${e.toString()}');
      return false;
    }
  }

  Future<bool> createChat(String userId) async {
    try {
      final res = await ClientService.post(
        // fullPath:
        //     'https://d73jqjcnwbjzrk5ycqlx52sgie.srv.us/api/boldriders/driver/initchat',
        path: "driver/initchat",
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        payload: {
          "user_id": userId,
        },
      );
      log('initate chat ===${res.body.toString()}');
      log('initate chat ===${res.statusCode.toString()}');
      if (res.statusCode == 201) {
        initiateChatResponse.value = InitiateChatModel();
        var decodedResponse = jsonDecode(res.body);
        InitiateChatModel initiateChatModel =
            InitiateChatModel.fromJson(decodedResponse);
        initiateChatResponse.value = initiateChatModel;
        initiateChatResponse.refresh();
        await getOldMessages();
        return true;
      } else {
        showSnackBar(Get.context!, 'Can\'t initate chat');
        return false;
      }
    } catch (e) {
      print('Error initate chat ${e.toString()}');
      return false;
    }
  }

  // to create intracity ride
  Future<bool> createIntraCityRide() async {
    try {
      isRequestButton.value = true;
      String dateinIso = convertToISO8601();
      log('date is $dateinIso');
      final res = await ClientService.post(
        path: "ride/driver/intracity",
        head: {
          "Authorization":
              "Bearer ${homeController.authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        payload: {
          "pickup_location": {
            "latitude": currentPickupPosition.value.latitude,
            "longitude": currentPickupPosition.value.longitude,
          },
          "drop_point": {
            "latitude": currentDropoffPosition.value.latitude,
            "longitude": currentDropoffPosition.value.longitude,
          },
          "charges": double.parse(amountController.text),
          "seats_available": seats.value,
          "dated": dateinIso,
          "description": descriptionController.text
        },
      );
      log('create intercity body ===${res.body.toString()}');
      log('create intercity status ===${res.statusCode.toString()}');
      if (res.statusCode == 201) {
        updateRides();
        clearFields();
        isRequestButton.value = false;
        return true;
      } else {
        showSnackBar(Get.context!, 'Can\'t create ride ${res.body}');
        return false;
      }
    } catch (e) {
      print('Error Creating ride ${e.toString()}');
      return false;
    } finally {
      isRequestButton.value = false;
    }
  }
}
