// To parse this JSON data, do
//
//     final modelEditKlinik = modelEditKlinikFromJson(jsonString);

import 'dart:convert';

ModelEditKlinik modelEditKlinikFromJson(String str) => ModelEditKlinik.fromJson(json.decode(str));

String modelEditKlinikToJson(ModelEditKlinik data) => json.encode(data.toJson());

class ModelEditKlinik {
  bool isSuccess;
  String message;

  ModelEditKlinik({
    required this.isSuccess,
    required this.message,
  });

  factory ModelEditKlinik.fromJson(Map<String, dynamic> json) => ModelEditKlinik(
    isSuccess: json["isSuccess"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "isSuccess": isSuccess,
    "message": message,
  };
}
