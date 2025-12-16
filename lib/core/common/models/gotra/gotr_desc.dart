import '../../../api/api.dart';
import '../../../api/urls.dart';
import 'dart:convert';

class DescriptionModel {
  final int? id;
  final String? details;

  DescriptionModel({
    this.id,
    this.details,
  });

  DescriptionModel copyWith({
    int? id,
    String? details,
  }) =>
      DescriptionModel(
        id: id ?? this.id,
        details: details ?? this.details,
      );

  factory DescriptionModel.fromRawJson(String str) =>
      DescriptionModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DescriptionModel.fromJson(Map<String, dynamic> json) =>
      DescriptionModel(
        id: json["id"],
        details: json["details"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "details": details,
      };
}

Future<List<DescriptionModel>> getDesc({String? token}) async {
  try {
    Api api = Api();
    final response = await api.post(
      Urls.gotraContent,
      token: token,
    );
    if (response.success) {
      return (response.data as List<dynamic>)
          .map((e) => DescriptionModel.fromJson(e))
          .toList();
    }
    return [];
  } catch (e) {
    // Utils.toastmessge(e.toString());
    rethrow;
  }
}
