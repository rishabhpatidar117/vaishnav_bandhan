import 'package:dio/dio.dart' as dio;
import 'package:vaishnav_bandhan/core/api/api_response.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:http/http.dart' as http;
// import 'package:flutter/foundation.dart';
// import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Api {
  final dio.Dio _dio = dio.Dio(dio.BaseOptions(preserveHeaderCase: true));
  final http.Client _client = http.Client();

  http.Client get sendHttpRequest => _client;
  dio.Dio get sendRequest => _dio;

  /* // functions
  Future<ApiResponse> post(
    String url, {
    Map<String, dynamic>? data,
    // Map<String, String>? headers,
    String? token,
    bool isFormData = false,
  }) async {
    try {
      final res = await _client.post(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': token
        },
        body: data,
      );
      return ApiResponse.fromRawResponse(res);
    } on ServerException {
      rethrow;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
  */

  Future<ApiResponse> post(
    String url, {
    Map<String, dynamic>? data,
    dio.FormData? formData,
    Map<String, String>? params,
    String? token,
    // bool isFormData = false,
  }) async {
    try {
      final res = await _dio.post<Map<String, dynamic>>(
        url,
        data: formData ?? data,
        queryParameters: params,
        options: (token ?? "").generateOption("POST"),
      );
      final resp = ApiResponse.fromResponse(res);
      return resp;
    } on dio.DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        if (e.response?.data['message'] != null) {
          throw ServerException(e.response?.data['message']);
        } else if (e.response?.data['error'] != null) {
          throw ServerException(e.response?.data['error']);
        } else {
          throw ServerException(
            e.response?.statusMessage ?? "Cant reach to server.",
          );
        }
      } else {
        throw ServerException("Can`t reach Server. Pleae try again later");
      }
    }
  }

  Future<ApiResponse> get(
    String url, {
    Map<String, dynamic>? data,
    dio.FormData? formData,
    Map<String, String>? params,
    String? token,
    // bool isFormData = false,
  }) async {
    try {
      final res = await _dio.get<Map<String, dynamic>>(
        url,
        data: formData,
        queryParameters: params ?? data,
        options: (token ?? "").generateOption("GET"),
      );
      final resp = ApiResponse.fromResponse(res);
      return resp;
    } on dio.DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        if (e.response?.data['message'] != null) {
          throw ServerException(e.response?.data['message']);
        } else if (e.response?.data['error'] != null) {
          throw ServerException(e.response?.data['error']);
        } else {
          throw ServerException(
            e.response?.statusMessage ?? "Cant reach to server.",
          );
        }
      } else {
        throw ServerException("Can`t reach Server. Pleae try again later");
      }
    }
  }

  Future<ApiResponse> put(
    String url, {
    Map<String, dynamic>? data,
    dio.FormData? formData,
    Map<String, String>? params,
    String? token,
    // bool isFormData = false,
  }) async {
    try {
      final res = await _dio.put<Map<String, dynamic>>(
        url,
        data: formData ?? data,
        queryParameters: params,
        options: (token ?? "").generateOption("PUT"),
      );
      final resp = ApiResponse.fromResponse(res);
      return resp;
    } on dio.DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        if (e.response?.data['message'] != null) {
          throw ServerException(e.response?.data['message']);
        } else if (e.response?.data['error'] != null) {
          throw ServerException(e.response?.data['error']);
        } else {
          throw ServerException(
            e.response?.statusMessage ?? "Cant reach to server.",
          );
        }
      } else {
        throw ServerException("Can`t reach Server. Pleae try again later");
      }
    }
  }

  Future<ApiResponse> delete(
    String url, {
    Map<String, dynamic>? data,
    dio.FormData? formData,
    Map<String, String>? params,
    String? token,
    // bool isFormData = false,
  }) async {
    try {
      final res = await _dio.delete<Map<String, dynamic>>(
        url,
        data: formData ?? data,
        queryParameters: params,
        options: (token ?? "").generateOption("DELETE"),
      );
      final resp = ApiResponse.fromResponse(res);
      return resp;
    } on dio.DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        if (e.response?.data['message'] != null) {
          throw ServerException(e.response?.data['message']);
        } else if (e.response?.data['error'] != null) {
          throw ServerException(e.response?.data['error']);
        } else {
          throw ServerException(
            e.response?.statusMessage ?? "Cant reach to server.",
          );
        }
      } else {
        throw ServerException("Can`t reach Server. Pleae try again later");
      }
    }
  }
}


/**
 *  try {
      final res = await http.
      await _dio.post<Map<String, dynamic>>(
        url,
        data: data,
        queryParameters: params,
        options: (token ?? "").generateOption("POST"),
      );
      final resp = ApiResponse.fromResponse(res);
      return resp;
    } on dio.DioException catch (e) {
      if (e.response?.data is Map<String, dynamic>) {
        if (e.response?.data['message'] != null) {
          throw ServerException(e.response?.data['message']);
        } else if (e.response?.data['error'] != null) {
          throw ServerException(e.response?.data['error']);
        } else {
          throw ServerException(
              e.response?.statusMessage ?? "Cant reach to server.");
        }
      } else {
        throw ServerException("Can`t reach Server. Pleae try again later");
      }
    }
 */