class UserModel {
  final String? phoneNumber;
  final bool? isPhoneVerified;
  final bool? isNew;
  final String? email;
  final String? emailToken;
  final bool? emailVerified;
  final String? name;
  final String? profilePicPath;
  final String? tvdeDriverPic;
  final bool? isTvdeDriverPicVerified;
  final String? driversLicense;
  final bool? isDriversLicenseVerified;
  final String? proofOfIdentity;
  final bool? isProofOfIdentityVerified;
  final String? criminalRecord;
  final bool? isCriminalRecordVerified;
  final String? licenseNumber;
  final String? licenseExpiryDate;
  final String? proofOfIdentityDocType;
  final String? criminalRecordExpiryDate;
  final String? driverFcmToken;

  UserModel({
    this.phoneNumber,
    this.isPhoneVerified,
    this.isNew,
    this.email,
    this.emailToken,
    this.emailVerified,
    this.name,
    this.profilePicPath,
    this.tvdeDriverPic,
    this.isTvdeDriverPicVerified,
    this.driversLicense,
    this.isDriversLicenseVerified,
    this.proofOfIdentity,
    this.isProofOfIdentityVerified,
    this.criminalRecord,
    this.isCriminalRecordVerified,
    this.licenseNumber,
    this.licenseExpiryDate,
    this.criminalRecordExpiryDate,
    this.proofOfIdentityDocType,
    this.driverFcmToken,
  });

  // Add a copyWith method to help in updating the user state immutably
  UserModel copyWith({
    String? phoneNumber,
    bool? isPhoneVerified,
    bool? isNew,
    String? email,
    String? emailToken,
    bool? emailVerified,
    String? name,
    String? profilePicPath,
    String? tvdeDriverPic,
    bool? isTvdeDriverPicVerified,
    String? driversLicense,
    bool? isDriversLicenseVerified,
    String? proofOfIdentity,
    bool? isProofOfIdentityVerified,
    String? criminalRecord,
    bool? isCriminalRecordVerified,
    String? licenseNumber,
    String? licenseExpiryDate,
    String? proofOfIdentityDocType,
    String? criminalRecordExpiryDate,
    String? driverFcmToken,
  }) {
    return UserModel(
      phoneNumber: phoneNumber ?? this.phoneNumber,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
      isNew: isNew ?? this.isNew,
      email: email ?? this.email,
      emailToken: emailToken ?? this.emailToken,
      emailVerified: emailVerified ?? this.emailVerified,
      name: name ?? this.name,
      profilePicPath: profilePicPath ?? this.profilePicPath,
      tvdeDriverPic: tvdeDriverPic ?? this.tvdeDriverPic,
      isTvdeDriverPicVerified:
          isTvdeDriverPicVerified ?? this.isTvdeDriverPicVerified,
      driversLicense: driversLicense ?? this.driversLicense,
      isDriversLicenseVerified:
          isDriversLicenseVerified ?? this.isDriversLicenseVerified,
      proofOfIdentity: proofOfIdentity ?? this.proofOfIdentity,
      isProofOfIdentityVerified:
          isProofOfIdentityVerified ?? this.isProofOfIdentityVerified,
      criminalRecord: criminalRecord ?? this.criminalRecord,
      isCriminalRecordVerified:
          isCriminalRecordVerified ?? this.isCriminalRecordVerified,
      licenseNumber: licenseNumber ?? this.licenseNumber,
      licenseExpiryDate: licenseExpiryDate ?? this.licenseExpiryDate,
      proofOfIdentityDocType:
          proofOfIdentityDocType ?? this.proofOfIdentityDocType,
      criminalRecordExpiryDate:
          criminalRecordExpiryDate ?? this.criminalRecordExpiryDate,
      driverFcmToken: driverFcmToken ?? this.driverFcmToken,
    );
  }
}
