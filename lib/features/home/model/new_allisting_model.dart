class NewGetAllListingVehicle {
  List<Results>? results;
  int? page;
  int? limit;
  int? totalPages;
  int? totalResults;
  bool? isNextPage;
  bool? isPreviousPage;

  NewGetAllListingVehicle(
      {this.results,
      this.page,
      this.limit,
      this.totalPages,
      this.totalResults,
      this.isNextPage,
      this.isPreviousPage});

  NewGetAllListingVehicle.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(Results.fromJson(v));
      });
    }
    page = json['page'];
    limit = json['limit'];
    totalPages = json['totalPages'];
    totalResults = json['totalResults'];
    isNextPage = json['isNextPage'];
    isPreviousPage = json['isPreviousPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (results != null) {
      data['results'] = results!.map((v) => v.toJson()).toList();
    }
    data['page'] = page;
    data['limit'] = limit;
    data['totalPages'] = totalPages;
    data['totalResults'] = totalResults;
    data['isNextPage'] = isNextPage;
    data['isPreviousPage'] = isPreviousPage;
    return data;
  }
}

class Results {
  VehicleImages? vehicleImages;
  String? sId;
  OrganizationId? organizationId;
  VehicleId? vehicleId;
  String? fuelType;
  String? paymentModel;
  int? rentalAmountWeekly;
  int? profitShareRate;
  int? refundableDeposit;
  String? otherDriverCosts;
  String? otherBenefits;
  String? otherRequirements;
  String? termsAndConditions;
  bool? allTimeAccess;
  String? status;
  List<Benefits>? benefits;
  List<DriverRequirements>? driverRequirements;
  bool? isDeleted;
  int? iV;
  String? createdAt;
  String? updatedAt;

  Results(
      {this.vehicleImages,
      this.sId,
      this.organizationId,
      this.vehicleId,
      this.fuelType,
      this.paymentModel,
      this.rentalAmountWeekly,
      this.profitShareRate,
      this.refundableDeposit,
      this.otherDriverCosts,
      this.otherBenefits,
      this.otherRequirements,
      this.termsAndConditions,
      this.allTimeAccess,
      this.status,
      this.benefits,
      this.driverRequirements,
      this.isDeleted,
      this.iV,
      this.createdAt,
      this.updatedAt});

  Results.fromJson(Map<String, dynamic> json) {
    vehicleImages = json["vehicle_images"] == null
        ? null
        : VehicleImages.fromJson(json["vehicle_images"]);
    sId = json['_id'];
    organizationId = json['organization_id'] != null
        ? OrganizationId.fromJson(json['organization_id'])
        : null;
    vehicleId = json['vehicle_id'] != null
        ? VehicleId.fromJson(json['vehicle_id'])
        : null;
    fuelType = json['fuel_type'];
    paymentModel = json['payment_model'];
    rentalAmountWeekly = json['rental_amount_weekly'];
    profitShareRate = json['profit_share_rate'];
    refundableDeposit = json['refundable_deposit'];
    otherDriverCosts = json['other_driver_costs'];
    otherBenefits = json['other_benefits'];
    otherRequirements = json['other_requirements'];
    termsAndConditions = json['terms_and_conditions'];
    allTimeAccess = json['all_time_access'];
    status = json['status'];
    if (json['benefits'] != null) {
      benefits = <Benefits>[];
      json['benefits'].forEach((v) {
        benefits!.add(Benefits.fromJson(v));
      });
    }
    if (json['driver_requirements'] != null) {
      driverRequirements = <DriverRequirements>[];
      json['driver_requirements'].forEach((v) {
        driverRequirements!.add(DriverRequirements.fromJson(v));
      });
    }
    isDeleted = json['is_deleted'];
    iV = json['__v'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (vehicleImages != null) {
      data['vehicle_images'] = vehicleImages!.toJson();
    }
    data['_id'] = sId;
    if (organizationId != null) {
      data['organization_id'] = organizationId!.toJson();
    }
    if (vehicleId != null) {
      data['vehicle_id'] = vehicleId!.toJson();
    }
    data['fuel_type'] = fuelType;
    data['payment_model'] = paymentModel;
    data['rental_amount_weekly'] = rentalAmountWeekly;
    data['profit_share_rate'] = profitShareRate;
    data['refundable_deposit'] = refundableDeposit;
    data['other_driver_costs'] = otherDriverCosts;
    data['other_benefits'] = otherBenefits;
    data['other_requirements'] = otherRequirements;
    data['terms_and_conditions'] = termsAndConditions;
    data['all_time_access'] = allTimeAccess;
    data['status'] = status;
    if (benefits != null) {
      data['benefits'] = benefits!.map((v) => v.toJson()).toList();
    }
    if (driverRequirements != null) {
      data['driver_requirements'] =
          driverRequirements!.map((v) => v.toJson()).toList();
    }
    data['is_deleted'] = isDeleted;
    data['__v'] = iV;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class VehicleImages {
  String? front;
  String? back;
  String? side;
  String? interior;
  String? backSeat;
  String? trunk;

  VehicleImages({
    this.front,
    this.back,
    this.side,
    this.interior,
    this.backSeat,
    this.trunk,
  });

  factory VehicleImages.fromJson(Map<String, dynamic> json) => VehicleImages(
        front: json["FRONT"],
        back: json["BACK"],
        side: json["SIDE"],
        interior: json["INTERIOR"],
        backSeat: json["BACK_SEAT"],
        trunk: json["TRUNK"],
      );

  Map<String, dynamic> toJson() => {
        "FRONT": front,
        "BACK": back,
        "SIDE": side,
        "INTERIOR": interior,
        "BACK_SEAT": backSeat,
        "TRUNK": trunk,
      };
}

class OrganizationId {
  String? sId;
  String? phone;
  int? iV;
  String? createdAt;
  String? designation;
  bool? isActive;
  bool? isBlocked;
  bool? isCompleted;
  bool? isDeleted;
  bool? isEmailVerified;
  bool? isPhoneVerified;
  LastLocation? lastLocation;
  String? organizationType;
  String? role;
  String? status;
  String? updatedAt;
  String? email;
  String? country;
  String? firstName;
  String? fullName;
  String? language;
  String? lastName;
  String? city;

  OrganizationId(
      {this.sId,
      this.phone,
      this.iV,
      this.createdAt,
      this.designation,
      this.isActive,
      this.isBlocked,
      this.isCompleted,
      this.isDeleted,
      this.isEmailVerified,
      this.isPhoneVerified,
      this.lastLocation,
      this.organizationType,
      this.role,
      this.status,
      this.updatedAt,
      this.email,
      this.country,
      this.firstName,
      this.fullName,
      this.language,
      this.lastName,
      this.city});

  OrganizationId.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    phone = json['phone'];
    iV = json['__v'];
    createdAt = json['createdAt'];
    designation = json['designation'];
    isActive = json['is_active'];
    isBlocked = json['is_blocked'];
    isCompleted = json['is_completed'];
    isDeleted = json['is_deleted'];
    isEmailVerified = json['is_email_verified'];
    isPhoneVerified = json['is_phone_verified'];
    lastLocation = json['last_location'] != null
        ? LastLocation.fromJson(json['last_location'])
        : null;
    organizationType = json['organization_type'];
    role = json['role'];
    status = json['status'];
    updatedAt = json['updatedAt'];
    email = json['email'];
    country = json['country'];
    firstName = json['first_name'];
    fullName = json['full_name'];
    language = json['language'];
    lastName = json['last_name'];
    city = json['city'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['phone'] = phone;
    data['__v'] = iV;
    data['createdAt'] = createdAt;
    data['designation'] = designation;
    data['is_active'] = isActive;
    data['is_blocked'] = isBlocked;
    data['is_completed'] = isCompleted;
    data['is_deleted'] = isDeleted;
    data['is_email_verified'] = isEmailVerified;
    data['is_phone_verified'] = isPhoneVerified;
    if (lastLocation != null) {
      data['last_location'] = lastLocation!.toJson();
    }
    data['organization_type'] = organizationType;
    data['role'] = role;
    data['status'] = status;
    data['updatedAt'] = updatedAt;
    data['email'] = email;
    data['country'] = country;
    data['first_name'] = firstName;
    data['full_name'] = fullName;
    data['language'] = language;
    data['last_name'] = lastName;
    data['city'] = city;
    return data;
  }
}

class LastLocation {
  String? type;
  List<double>? coordinates;

  LastLocation({
    this.type,
    this.coordinates,
  });

  factory LastLocation.fromJson(Map<String, dynamic> json) => LastLocation(
        type: json["type"],
        coordinates: json["coordinates"] == null
            ? []
            : List<double>.from(json["coordinates"]!.map((x) => x?.toDouble())),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "coordinates": coordinates == null
            ? []
            : List<dynamic>.from(coordinates!.map((x) => x)),
      };
}

class VehicleId {
  RideType? rideType;
  String? sId;
  String? organizationId;
  String? registrationNumber;
  String? vin;
  String? vehicleType;
  String? brandName;
  int? seats;
  String? vehicleImage;
  String? model;
  String? color;
  String? vehicleId;
  String? status;
  bool? isPetFriendly;
  bool? isAssist;
  bool? isJumpstart;
  bool? isListing;
  bool? isBoldMiles;
  int? rentalSecurityDeposit;
  int? rentalDailyCharges;
  bool? isActive;
  bool? isBlocked;
  int? iV;
  String? vehicleModel;

  VehicleId(
      {this.rideType,
      this.sId,
      this.organizationId,
      this.registrationNumber,
      this.vin,
      this.vehicleType,
      this.brandName,
      this.seats,
      this.vehicleImage,
      this.model,
      this.color,
      this.vehicleId,
      this.status,
      this.isPetFriendly,
      this.isAssist,
      this.isJumpstart,
      this.isListing,
      this.isBoldMiles,
      this.rentalSecurityDeposit,
      this.rentalDailyCharges,
      this.isActive,
      this.isBlocked,
      this.iV,
      this.vehicleModel});

  VehicleId.fromJson(Map<String, dynamic> json) {
    rideType = json['ride_type_category'] != null
        ? RideType.fromJson(json['ride_type_category'])
        : null;
    sId = json['_id'];
    organizationId = json['organization_id'];
    registrationNumber = json['registration_number'];
    vin = json['vin'];
    vehicleType = json['vehicle_type'];
    brandName = json['brand_name'];
    seats = json['seats'];
    vehicleImage = json['vehicle_image'];
    model = json['model'];
    color = json['color'];
    vehicleId = json['vehicle_id'];
    status = json['status'];
    isPetFriendly = json['is_pet_friendly'];
    isAssist = json['is_assist'];
    isJumpstart = json['is_jumpstart'];
    isListing = json['is_listing'];
    isBoldMiles = json['is_bold_miles'];
    rentalSecurityDeposit = json['rental_security_deposit'];
    rentalDailyCharges = json['rental_daily_charges'];
    isActive = json['is_active'];
    isBlocked = json['is_blocked'];
    iV = json['__v'];
    vehicleModel = json['vehicle_model'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (rideType != null) {
      data['ride_type'] = rideType!.toJson();
    }
    data['_id'] = sId;
    data['organization_id'] = organizationId;
    data['registration_number'] = registrationNumber;
    data['vin'] = vin;
    data['vehicle_type'] = vehicleType;
    data['brand_name'] = brandName;
    data['seats'] = seats;
    data['vehicle_image'] = vehicleImage;
    data['model'] = model;
    data['color'] = color;
    data['vehicle_id'] = vehicleId;
    data['status'] = status;
    data['is_pet_friendly'] = isPetFriendly;
    data['is_assist'] = isAssist;
    data['is_jumpstart'] = isJumpstart;
    data['is_listing'] = isListing;
    data['is_bold_miles'] = isBoldMiles;
    data['rental_security_deposit'] = rentalSecurityDeposit;
    data['rental_daily_charges'] = rentalDailyCharges;
    data['is_active'] = isActive;
    data['is_blocked'] = isBlocked;
    data['__v'] = iV;
    data['vehicle_model'] = vehicleModel;
    return data;
  }
}

class RideType {
  String? typeId;
  String? type;

  RideType({this.typeId, this.type});

  RideType.fromJson(Map<String, dynamic> json) {
    typeId = json['type_id'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type_id'] = typeId;
    data['type'] = type;
    return data;
  }
}

class Benefits {
  String? sId;
  String? benefit;
  String? type;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Benefits(
      {this.sId,
      this.benefit,
      this.type,
      this.isDeleted,
      this.createdAt,
      this.updatedAt,
      this.iV});

  Benefits.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    benefit = json['benefit'];
    type = json['type'];
    isDeleted = json['is_deleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['benefit'] = benefit;
    data['type'] = type;
    data['is_deleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}

class DriverRequirements {
  String? sId;
  String? requirement;
  String? type;
  bool? isDeleted;
  String? createdAt;
  String? updatedAt;
  int? iV;

  DriverRequirements(
      {this.sId,
      this.requirement,
      this.type,
      this.isDeleted,
      this.createdAt,
      this.updatedAt,
      this.iV});

  DriverRequirements.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    requirement = json['requirement'];
    type = json['type'];
    isDeleted = json['is_deleted'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['_id'] = sId;
    data['requirement'] = requirement;
    data['type'] = type;
    data['is_deleted'] = isDeleted;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['__v'] = iV;
    return data;
  }
}
