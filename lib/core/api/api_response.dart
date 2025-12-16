import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

class ApiResponse {
  final bool success;
  dynamic data;
  dynamic response;
  String message;

  ApiResponse({
    required this.success,
    this.data,
    required this.message,
    this.response,
  });
  factory ApiResponse.fromResponse(Response response, {Function()? callback}) {
    try {
      final data = response.data;

      // print("isDataFieldAvailable $isDataFieldAvailable va1 $va1 va2 $va2");
      final re = ApiResponse(
        success: (data['status'] != null && data['status'] is bool)
            ? data['status']
            : (data['success'] != null && data['success'] is bool)
            ? data['success']
            : response.statusCode == 200,
        data: data['data'],
        message: data["error"] ?? data["message"] ?? "Unknown error Occured.",
        response: data,
      );

      return re;
    } catch (e) {
      print(e);
      throw e.toString();
    }
  }
  factory ApiResponse.fromRawResponse(
    http.Response response, {
    Function()? callback,
  }) {
    try {
      final data1 = response.body;

      final data = jsonDecode(data1);
      final va1 = data is Map<String, dynamic>;
      final isDataFieldAvailable = va1 && data.containsKey('data');

      return ApiResponse(
        success:
            data['success'] ?? data['status'] ?? response.statusCode == 200,
        data: isDataFieldAvailable ? data['data'] : data,
        message: data["error"] ?? data["message"] ?? "Unknown error Occured.",
        response: data,
      );

      // final va2 = data.keys.contains("data")
      // print("isDataFieldAvailable $isDataFieldAvailable va1 $va1 va2 $va2");
    } catch (e) {
      throw e.toString();
    }
  }
}
