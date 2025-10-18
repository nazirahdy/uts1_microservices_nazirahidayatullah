// To parse this JSON data, do
//
//     final modelDeleteKlinik = modelDeleteKlinikFromJson(jsonString);

import 'dart:convert';

ModelDeleteKlinik modelDeleteKlinikFromJson(String str) => ModelDeleteKlinik.fromJson(json.decode(str));

String modelDeleteKlinikToJson(ModelDeleteKlinik data) => json.encode(data.toJson());

class ModelDeleteKlinik {
  bool isSuccess;
  String message;

  ModelDeleteKlinik({
    required this.isSuccess,
    required this.message,
  });

  factory ModelDeleteKlinik.fromJson(Map<String, dynamic> json) => ModelDeleteKlinik(
    isSuccess: json["isSuccess"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "isSuccess": isSuccess,
    "message": message,
  };
}
