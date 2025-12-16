// To parse this JSON data, do
//
//     final socialLinkModel = socialLinkModelFromJson(jsonString);

import 'dart:convert';

SocialLinkModel socialLinkModelFromJson(String str) => SocialLinkModel.fromJson(json.decode(str));

String socialLinkModelToJson(SocialLinkModel data) => json.encode(data.toJson());

class SocialLinkModel {
  bool status;
  Data data;

  SocialLinkModel({
    required this.status,
    required this.data,
  });

  factory SocialLinkModel.fromJson(Map<String, dynamic> json) => SocialLinkModel(
    status: json["status"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "data": data.toJson(),
  };
}

class Data {
  int id;
  String facebook;
  String youtube;
  String instagram;
  String whatappGroup;
  String telegramGroup;
  DateTime createdAt;
  DateTime updatedAt;

  Data({
    required this.id,
    required this.facebook,
    required this.youtube,
    required this.instagram,
    required this.whatappGroup,
    required this.telegramGroup,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    facebook: json["facebook"],
    youtube: json["youtube"],
    instagram: json["instagram"],
    whatappGroup: json["whatapp_group"],
    telegramGroup: json["telegram_group"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "facebook": facebook,
    "youtube": youtube,
    "instagram": instagram,
    "whatapp_group": whatappGroup,
    "telegram_group": telegramGroup,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}
