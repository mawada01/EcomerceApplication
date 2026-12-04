class RegistrationModel {
  String message;
  bool status;
  dynamic data;

  RegistrationModel({
    required this.message,
    required this.status,
    required this.data,
  });

  factory RegistrationModel.FromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      message: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
