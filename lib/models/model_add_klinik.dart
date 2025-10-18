// To parse this JSON data, do
//
//     final modelAddKlinik = modelAddKlinikFromJson(jsonString);

import 'dart:convert';

ModelAddKlinik modelAddKlinikFromJson(String str) => ModelAddKlinik.fromJson(json.decode(str));

String modelAddKlinikToJson(ModelAddKlinik data) => json.encode(data.toJson());

class ModelAddKlinik {
  bool isSuccess;
  String message;
  int employeeId;

  ModelAddKlinik({
    required this.isSuccess,
    required this.message,
    required this.employeeId,
  });

  factory ModelAddKlinik.fromJson(Map<String, dynamic> json) => ModelAddKlinik(
    isSuccess: json["isSuccess"],
    message: json["message"],
    employeeId: json["employee_id"],
  );

  Map<String, dynamic> toJson() => {
    "isSuccess": isSuccess,
    "message": message,
    "employee_id": employeeId,
  };
}
