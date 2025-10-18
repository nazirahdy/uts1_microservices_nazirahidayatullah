import 'dart:convert';

// REGISTER / LOGIN
ModelRegister modelRegisterFromJson(String str) => ModelRegister.fromJson(json.decode(str));
String modelRegisterToJson(ModelRegister data) => json.encode(data.toJson());

class ModelRegister {
  bool isSuccess;
  String message;

  ModelRegister({required this.isSuccess, required this.message});

  factory ModelRegister.fromJson(Map<String, dynamic> json) =>
      ModelRegister(isSuccess: json["isSuccess"], message: json["message"]);

  Map<String, dynamic> toJson() => {"isSuccess": isSuccess, "message": message};
}

// LOGIN
ModelLogin modelLoginFromJson(String str) => ModelLogin.fromJson(json.decode(str));
String modelLoginToJson(ModelLogin data) => json.encode(data.toJson());

class ModelLogin {
  bool isSuccess;
  String message;
  DataLogin data;

  ModelLogin({required this.isSuccess, required this.message, required this.data});

  factory ModelLogin.fromJson(Map<String, dynamic> json) => ModelLogin(
      isSuccess: json["isSuccess"], message: json["message"], data: DataLogin.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"isSuccess": isSuccess, "message": message, "data": data.toJson()};
}

class DataLogin {
  int id;
  String username;
  String email;
  String namaLengkap;

  DataLogin({required this.id, required this.username, required this.email, required this.namaLengkap});

  factory DataLogin.fromJson(Map<String, dynamic> json) => DataLogin(
      id: json["id"], username: json["username"], email: json["email"], namaLengkap: json["nama_lengkap"]);

  Map<String, dynamic> toJson() => {"id": id, "username": username, "email": email, "nama_lengkap": namaLengkap};
}

// KLINIK
ModelKlinik modelKlinikFromJson(String str) => ModelKlinik.fromJson(json.decode(str));
String modelKlinikToJson(ModelKlinik data) => json.encode(data.toJson());

class ModelKlinik {
  bool isSuccess;
  String message;
  List<DataKlinik> data;

  ModelKlinik({required this.isSuccess, required this.message, required this.data});

  factory ModelKlinik.fromJson(Map<String, dynamic> json) => ModelKlinik(
      isSuccess: json["isSuccess"],
      message: json["message"],
      data: List<DataKlinik>.from(json["data"].map((x) => DataKlinik.fromJson(x))));

  Map<String, dynamic> toJson() => {
    "isSuccess": isSuccess,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson()))
  };
}

class DataKlinik {
  int id;
  String namaKlinik;
  String alamat;
  String telepon;
  String tipe;

  DataKlinik({required this.id, required this.namaKlinik, required this.alamat, required this.telepon, required this.tipe});

  factory DataKlinik.fromJson(Map<String, dynamic> json) => DataKlinik(
      id: json["id"],
      namaKlinik: json["nama_klinik"],
      alamat: json["alamat"],
      telepon: json["telepon"],
      tipe: json["tipe"]);

  Map<String, dynamic> toJson() => {
    "id": id,
    "nama_klinik": namaKlinik,
    "alamat": alamat,
    "telepon": telepon,
    "tipe": tipe
  };
}
