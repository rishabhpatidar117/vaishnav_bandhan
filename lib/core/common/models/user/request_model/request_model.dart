import 'dart:convert';

import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';

class RequestModel {
  final int id;
  final int senderId;
  final int receiverId;
  final int senderProfileId;
  final int receiverProfileId;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final ProfileModel profile;

  RequestModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.senderProfileId,
    required this.receiverProfileId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.profile,
  });

  RequestModel copyWith({
    int? id,
    int? senderId,
    int? receiverId,
    int? senderProfileId,
    int? receiverProfileId,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    ProfileModel? profile,
  }) => RequestModel(
    id: id ?? this.id,
    senderId: senderId ?? this.senderId,
    receiverId: receiverId ?? this.receiverId,
    senderProfileId: senderProfileId ?? this.senderProfileId,
    receiverProfileId: receiverProfileId ?? this.receiverProfileId,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    profile: profile ?? this.profile,
  );

  factory RequestModel.fromRawJson(String str) =>
      RequestModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RequestModel.fromJson(Map<String, dynamic> json) => RequestModel(
    id: json["id"],
    senderId: json["sender_id"],
    receiverId: json["receiver_id"],
    senderProfileId: json["sender_profile_id"],
    receiverProfileId: json["receiver_profile_id"],
    status: json["status"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    profile: ProfileModel.fromMap(json["profile"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sender_id": senderId,
    "receiver_id": receiverId,
    "sender_profile_id": senderProfileId,
    "receiver_profile_id": receiverProfileId,
    "status": status,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "profile": profile.toMap(),
  };
}
