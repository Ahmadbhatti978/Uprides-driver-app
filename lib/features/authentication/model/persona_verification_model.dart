class PersonaVerificationModel {
  final String driverId;
  final String templateId;
  final String id;
  final String sessionToken;

  PersonaVerificationModel({
    required this.driverId,
    required this.templateId,
    required this.id,
    required this.sessionToken,
  });

  factory PersonaVerificationModel.fromJson(Map<String, dynamic> json, String driverId) {
    return PersonaVerificationModel(
      driverId: driverId,
      templateId: json['template_id'] ?? '',
      id: json['id'] ?? '',
      sessionToken: json['session_token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'driverId': driverId,
      'template_id': templateId,
      'id': id,
      'session_token': sessionToken,
    };
  }
}
