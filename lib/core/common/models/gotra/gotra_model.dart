import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';

import '../../../api/urls.dart';
import 'dart:convert';

class GotraModel {
  final int? id;
  final String? gotraType;
  final String? gotraName1;
  final String? gotraName2;
  final String? gotraName3;
  final String? gotraName4;
  final String? gotraName5;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  GotraModel({
    this.id,
    this.gotraType,
    this.gotraName1,
    this.gotraName2,
    this.gotraName3,
    this.gotraName4,
    this.gotraName5,
    this.createdAt,
    this.updatedAt,
  });

  GotraModel copyWith({
    int? id,
    String? gotraType,
    String? gotraName1,
    String? gotraName2,
    String? gotraName3,
    String? gotraName4,
    String? gotraName5,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => GotraModel(
    id: id ?? this.id,
    gotraType: gotraType ?? this.gotraType,
    gotraName1: gotraName1 ?? this.gotraName1,
    gotraName2: gotraName2 ?? this.gotraName2,
    gotraName3: gotraName3 ?? this.gotraName3,
    gotraName4: gotraName4 ?? this.gotraName4,
    gotraName5: gotraName5 ?? this.gotraName5,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  factory GotraModel.fromRawJson(String str) =>
      GotraModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory GotraModel.fromJson(Map<String, dynamic> json) => GotraModel(
    id: json["id"],
    gotraType: json["gotraType"],
    gotraName1: json["gotraName1"],
    gotraName2: json["gotraName2"],
    gotraName3: json["gotraName3"],
    gotraName4: json["gotraName4"],
    gotraName5: json["gotraName5"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "gotraType": gotraType,
    "gotraName1": gotraName1,
    "gotraName2": gotraName2,
    "gotraName3": gotraName3,
    "gotraName4": gotraName4,
    "gotraName5": gotraName5,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

List<GotraModel>? _gotraList;

Future<List<GotraModel>> getGotra({String? token}) async {
  try {
    if (_gotraList != null) {
      return _gotraList!;
    }

    Api api = Api();
    final response = await api.get(Urls.gotraUrl, token: token);
    if (response.success) {
      final list = (response.data as List<dynamic>)
          .map((e) => GotraModel.fromJson(e))
          .toList();
      _gotraList = list;
      return list;
    }

    throw ServerException(response.message);
  } catch (e) {
    // Utils.toastmessge(e.toString());
    rethrow;
  }
}
