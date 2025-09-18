import 'dart:convert';
import 'dart:developer';

import 'package:bold_driver/features/ride/model/ridehistory_model.dart';
import 'package:bold_driver/features/ride/model/specific_ridehistory_model.dart'
    as specific_ridehistory_model;
import 'package:bold_driver/features/ride/view/earn_detail.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/ride/model/allridehistory_model.dart';
import 'package:bold_driver/features/ride/model/cabridehistory_model.dart'
    as cab_ride_model;
import 'package:bold_driver/features/ride/model/intracityridehistory_model.dart'
    as intracity_ride_model;
import 'package:bold_driver/features/ride/model/packagesridehistory_model.dart'
    as packages_ride_model;
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

import '../../../util/image_assets.dart';

class RideController extends GetxController {
  AuthenticationController authenticationController =
      Get.find<AuthenticationController>();
  var allRideHistory = Allridehistorymodel().obs;
  var packagesRideHistory = packages_ride_model.Packagesridehistorymodel().obs;
  var cabRidesHistory = cab_ride_model.Cabridehistorymodel().obs;
  var intracityRideHistory =
      intracity_ride_model.Intracityridehistorymodel().obs;

  var specificCabRide = cab_ride_model.Ride().obs;
  RxBool isCabRide = false.obs;
  var specificIntracityRide = intracity_ride_model.Ride().obs;
  RxBool isIntercityRide = false.obs;
  var specificPackagesRide = packages_ride_model.Ride().obs;
  RxBool isPackageRide = false.obs;

  // map variables to show map points
  late GoogleMapController mapController;
  var currentPosition = const LatLng(28.7041, 77.1025).obs;
  var polylines = <Polyline>{}.obs;
  var markers = <Marker>{}.obs;

  // main screen map variables
  late GoogleMapController mainMapController;
  var mainCurrentPosition = const LatLng(28.7041, 77.1025).obs;
  var mainPolylines = <Polyline>{}.obs;
  var mainMarkers = <Marker>{}.obs;

  // new variables
  var sortBy = 'desc'.obs;
  var limit = 10.obs;
  var page = 1.obs;
  RxString filterText = 'Cab'.obs;
  RxBool openDrawer = false.obs;
  Rx<RideHistoryModel> newRideHistory = RideHistoryModel().obs;
  RxList<Result> rideHistory = <Result>[].obs;
  Rx<specific_ridehistory_model.SpecificRideHistoryModel>
      specificRideHistoryModel =
      specific_ridehistory_model.SpecificRideHistoryModel().obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  late ScrollController scrollController;
  RxString selectedType = 'All'.obs;

  @override
  void onInit() async {
    super.onInit();
    scrollController = ScrollController();
    scrollController.addListener(scrollListener);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void scrollListener() async {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent) {
      print("Reached bottom of the list");
      if (newRideHistory.value.data?.rides?.isNextPage == true) {
        page.value += 1;
        limit.value = 10;

        await getMoreRideHistory(
            limit: limit.value,
            page: page.value,
            sortBy: sortBy.value,
            rideService: rideServiceType[filterText.value],
            status: selectedType.value == 'All'
                ? ''
                : selectedType.value == 'Completed'
                    ? 'COMPLETED'
                    : 'CANCELED');
      }
    }
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void onMainMapCreated(GoogleMapController controller) {
    mainMapController = controller;
    update();
  }

  var rideServiceType = {
    'Cab': 'REGULAR',
    'Intercity': 'BOLD_MILES',
    'Jumpstart': 'JUMPSTART',
  };

  // to get all information of cab history
  Future<bool> getMoreRideHistory(
      {int? limit,
      int? page,
      String? sortBy,
      String? rideService,
      String? status,
      bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isLoadingMore.value = true;
      String baseUrl = '${rideServiceBaseUrl}ride/driver/history';

      String queryParams =
          'sortBy=$sortBy&limit=$limit&page=$page&ride_service=$rideService';

      if (status!.isNotEmpty) {
        queryParams += '&status=$status';
      }
      String fullUrl = '$baseUrl?$queryParams';
      final res = await ClientService.get(
        fullPath: fullUrl,
        // path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('ride history body ===${res.body.toString()}');
      log('ride history status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        newRideHistory.value = rideHistoryModelFromJson(res.body);
        newRideHistory.refresh();
        rideHistory.addAll(newRideHistory.value.data!.rides!.results!);
        rideHistory.refresh();
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getMoreRideHistory(
              limit: limit,
              page: page,
              sortBy: sortBy,
              rideService: rideService,
              status: status,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!, 'Getting all ride history failed');
        return false;
      }
    } catch (e) {
      print('Error getting all ride history ${e.toString()}');
      return false;
    } finally {
      isLoadingMore.value = false;
    }
  }

  // to get all information of cab history
  Future<bool> getRideHistory(
      {int? limit,
      int? page,
      String? sortBy,
      String? rideService,
      String? status,
      bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      isLoading.value = true;
      String baseUrl = '${rideServiceBaseUrl}ride/driver/history';

      String queryParams =
          'sortBy=$sortBy&limit=$limit&page=$page&ride_service=$rideService';

      if (status!.isNotEmpty) {
        queryParams += '&status=$status';
      }

      String fullUrl = '$baseUrl?$queryParams';

      final res = await ClientService.get(
        fullPath: fullUrl,
        // path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('ride history body ===${res.body.toString()}');
      log('ride history status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        newRideHistory.value = rideHistoryModelFromJson(res.body);
        newRideHistory.refresh();
        rideHistory.clear();
        rideHistory.addAll(newRideHistory.value.data!.rides!.results!);
        rideHistory.refresh();

        if (rideHistory.isNotEmpty) {
          log('have ride history');
          await selectMainRide(rideHistory.first);
        }

        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getRideHistory(
              limit: limit,
              page: page,
              sortBy: sortBy,
              rideService: rideService,
              status: status,
              isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!, 'Getting all ride history failed');
        return false;
      }
    } catch (e) {
      print('Error getting all ride history ${e.toString()}');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> getSpecificRideDetail(
      {String? rideId, bool isRefresh = false}) async {
    try {
      if (authenticationController.accessToken.value.isEmpty) {
        return false;
      }
      final res = await ClientService.get(
        fullPath: '${rideServiceBaseUrl}ride/driver/details/$rideId',
        // path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.accessToken.value}",
          "Content-Type": "application/json",
        },
      );
      log('ride specific detail body ===${res.body.toString()}');
      log('ride specific detail status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        specificRideHistoryModel.value = specific_ridehistory_model
            .specificRideHistoryModelFromJson(res.body);
        specificRideHistoryModel.refresh();
        selectRide(specificRideHistoryModel.value.data!);
        return true;
      } else if (res.statusCode == 440) {
        authenticationController.logOutWithTokenExpire();
        return false;
      } else if (res.statusCode == 401 && !isRefresh) {
        bool refresh = await authenticationController.refreshTokenApi();
        if (refresh) {
          return await getSpecificRideDetail(rideId: rideId, isRefresh: true);
        } else {
          return false;
        }
      } else {
        showSnackBar(Get.context!, 'Getting specific ride history failed');
        return false;
      }
    } catch (e) {
      print('Error getting specific ride history ${e.toString()}');
      return false;
    }
  }

  selectMainRide(Result ride) async {
    mainMarkers.clear();
    mainPolylines.clear();
    mainCurrentPosition.value = LatLng(
        ride.rideRequest!.pickupLocation!.coordinates![1],
        ride.rideRequest!.pickupLocation!.coordinates![0]);
    mainCurrentPosition.refresh();
    await mainMapWithPolyline(
        LatLng(ride.rideRequest!.pickupLocation!.coordinates![1],
            ride.rideRequest!.pickupLocation!.coordinates![0]),
        LatLng(ride.rideRequest!.dropoffLocation!.coordinates![1],
            ride.rideRequest!.dropoffLocation!.coordinates![0]));
  }

  mainMapWithPolyline(LatLng pickUpLocation, LatLng dropoffLocation) async {
    _setMainMarkers(pickUpLocation, dropoffLocation);
    await updateMainPolyline(pickUpLocation, dropoffLocation);
  }

  void _setMainMarkers(LatLng pickUpLocation, LatLng dropoffLocation) {
    // Set Pickup Marker
    mainMarkers.add(
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickUpLocation,
        infoWindow: const InfoWindow(title: "Pickup Location"),
        icon: AssetMapBitmap(pickuppng, height: 30),
      ),
    );

    // Set Dropoff Marker
    mainMarkers.add(
      Marker(
        markerId: const MarkerId('dropoff'),
        position: dropoffLocation,
        infoWindow: const InfoWindow(title: "Dropoff Location"),
        icon: AssetMapBitmap(dropoffpng, height: 30),
      ),
    );
  }

  Future<void> updateMainPolyline(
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

      mainPolylines.clear();
      mainPolylines.add(polyline);
      update(); // Update the UI
    }
  }

  void selectRide(specific_ridehistory_model.Data ride) async {
    markers.clear();
    polylines.clear();
    currentPosition.value = LatLng(
        ride.rideRequest!.pickupLocation!.coordinates![1],
        ride.rideRequest!.pickupLocation!.coordinates![0]);
    currentPosition.refresh();
    await mapWithPolyline(
        LatLng(ride.rideRequest!.pickupLocation!.coordinates![1],
            ride.rideRequest!.pickupLocation!.coordinates![0]),
        LatLng(ride.rideRequest!.dropoffLocation!.coordinates![1],
            ride.rideRequest!.dropoffLocation!.coordinates![0]));
    Get.to(() => const EarnDetail());
  }

  mapWithPolyline(LatLng pickUpLocation, LatLng dropoffLocation) async {
    _setMarkers(pickUpLocation, dropoffLocation);
    await updatePolyline(pickUpLocation, dropoffLocation);
  }

  void _setMarkers(LatLng pickUpLocation, LatLng dropoffLocation) {
    // Set Pickup Marker
    markers.add(
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickUpLocation,
        infoWindow: const InfoWindow(title: "Pickup Location"),
        icon: AssetMapBitmap(pickuppng, height: 30),
      ),
    );

    // Set Dropoff Marker
    markers.add(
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

      polylines.clear();
      polylines.add(polyline);
      update(); // Update the UI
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

  String formatAppBarDateTime(DateTime dateTime) {
    // Format for "2 Aug, 6:17 AM/PM"
    DateFormat dateFormat = DateFormat('d MMM,yyyy, h:mma');

    // Convert the DateTime object to the desired format
    return dateFormat.format(dateTime);
  }

  String formatDateTime(DateTime dateTime) {
    // Format for "2 Aug, 6:17 AM/PM"
    DateFormat dateFormat = DateFormat('d MMMM,yyyy, h:mm a');

    // Convert the DateTime object to the desired format
    return dateFormat.format(dateTime);
  }

  Future<void> getAllData() async {
    isLoading.value = true;
    // await getAllRides();
    await getPackagesRides();
    await getCabRide();
    await getIntracityRide();
    isLoading.value = false;
  }

  // to get all information of cab history
  Future<bool> getIntracityRide() async {
    try {
      final res = await ClientService.get(
        path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        queryParameters: {
          'type': "intracity",
        },
      );
      log('information of intracity ride body ===${res.body.toString()}');
      log('information of intracity ride status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        intracity_ride_model.Intracityridehistorymodel
            intracityridehistorymodel =
            intracity_ride_model.Intracityridehistorymodel.fromJson(
                decodedResponse);
        intracityRideHistory.value = intracityridehistorymodel;
        intracityRideHistory.refresh();
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting intracity Ride Information failed');
        return false;
      }
    } catch (e) {
      print('Error intracity Ride Information status ${e.toString()}');
      return false;
    }
  }

  // to get all information of cab history
  Future<bool> getCabRide() async {
    try {
      final res = await ClientService.get(
        path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        queryParameters: {
          'type': "cab",
        },
      );
      log('information of cab ride body ===${res.body.toString()}');
      log('information of cab ride status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        cab_ride_model.Cabridehistorymodel cabridehistorymodel =
            cab_ride_model.Cabridehistorymodel.fromJson(decodedResponse);
        cabRidesHistory.value = cabridehistorymodel;
        cabRidesHistory.refresh();
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting cab Ride Information failed');
        return false;
      }
    } catch (e) {
      print('Error cab Ride Information status ${e.toString()}');
      return false;
    }
  }

  // to get all information of ride
  Future<bool> getAllRides() async {
    try {
      final res = await ClientService.get(
        path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        queryParameters: {
          'type': "all",
        },
      );
      log('information of all ride body ===${res.body.toString()}');
      log('information of all ride status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        Allridehistorymodel allridehistorymodel =
            Allridehistorymodel.fromJson(decodedResponse);
        allRideHistory.value = allridehistorymodel;
        allRideHistory.refresh();
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting All Ride Information failed');
        return false;
      }
    } catch (e) {
      print('Error All Ride Information status ${e.toString()}');
      return false;
    }
  }

  // to get information of packages ride
  Future<bool> getPackagesRides() async {
    try {
      final res = await ClientService.get(
        path: "/driver/rides",
        head: {
          "Authorization":
              "Bearer ${authenticationController.driverModel.value.token}",
          "Content-Type": "application/json",
        },
        queryParameters: {
          'type': "packages",
        },
      );
      log('information of packages ride body ===${res.body.toString()}');
      log('information of packages ride status ===${res.statusCode.toString()}');
      if (res.statusCode == 200) {
        var decodedResponse = jsonDecode(res.body);
        packages_ride_model.Packagesridehistorymodel packagesridehistorymodel =
            packages_ride_model.Packagesridehistorymodel.fromJson(
                decodedResponse);
        packagesRideHistory.value = packagesridehistorymodel;
        packagesRideHistory.refresh();
        return true;
      } else {
        showSnackBar(Get.context!, 'Getting Packages Ride Information failed');
        return false;
      }
    } catch (e) {
      print('Error Packages Ride Information status ${e.toString()}');
      return false;
    }
  }
}
