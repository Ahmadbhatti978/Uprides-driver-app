import 'package:bold_driver/features/authentication/model/driver_model.dart';
import 'package:bold_driver/features/home/model/rideaccept_model.dart';
import 'package:bold_driver/features/auth/repositories/auth_local.dart';
import 'package:flutter/material.dart';

late MediaQueryData mediaQuery;
late AuthLocalRepo authLocalRepo;
late String? fcmToken;
DriverModel? driverModel;
RideAcceptedModel? rideAcceptedModel;
