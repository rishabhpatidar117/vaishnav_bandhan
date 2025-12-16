import 'dart:convert';

class UserAccountModel {
  final JsonUser? user;
  final String? accessToken;
  final String? tokenType;

  UserAccountModel({this.user, this.accessToken, this.tokenType});

  UserAccountModel copyWith({
    JsonUser? user,
    String? accessToken,
    String? tokenType,
  }) => UserAccountModel(
    user: user ?? this.user,
    accessToken: accessToken ?? this.accessToken,
    tokenType: tokenType ?? this.tokenType,
  );

  factory UserAccountModel.fromRawJson(String str) =>
      UserAccountModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserAccountModel.fromJson(Map<String, dynamic> json) =>
      UserAccountModel(
        user: json["user"] == null ? null : JsonUser.fromJson(json["user"]),
        accessToken: json["access_token"],
        tokenType: json["token_type"],
      );

  Map<String, dynamic> toJson() => {
    "user": user?.toJson(),
    "access_token": accessToken,
    "token_type": tokenType,
  };
}

class JsonUser {
  final int? id;
  final String? role;
  final dynamic name;
  final String? phone;
  final dynamic email;
  final dynamic emailVerifiedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool status;
  final bool verified;
  final String? fcmToken;

  JsonUser({
    this.id,
    this.role,
    this.name,
    this.phone,
    this.email,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.status = false,
    this.verified = false,
    this.fcmToken,
  });

  JsonUser copyWith({
    int? id,
    String? role,
    dynamic name,
    String? phone,
    dynamic email,
    dynamic emailVerifiedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? status,
    bool? verified,
    String? fcmToken,
  }) => JsonUser(
    id: id ?? this.id,
    role: role ?? this.role,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    status: status ?? this.status,
    verified: verified ?? this.verified,
    fcmToken: fcmToken ?? this.fcmToken,
  );

  factory JsonUser.fromRawJson(String str) =>
      JsonUser.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory JsonUser.fromJson(Map<String, dynamic> json) => JsonUser(
    id: json["id"],
    role: json["role"],
    name: json["name"],
    phone: json["phone"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    status: json["status"] == "1" ? true : false,
    verified: json["verified"] == "1" ? true : false,
    fcmToken: json["fcm_token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "role": role,
    "name": name,
    "phone": phone,
    "email": email,
    "email_verified_at": emailVerifiedAt,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "status": status ? "1" : "0",
    "verified": verified ? "1" : "0",
    "fcm_token": fcmToken,
  };
}
