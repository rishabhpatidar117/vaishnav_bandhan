import 'package:dio/dio.dart';
import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';

abstract interface class ProfileDataSource {
  Future<void> createProfile(FormData doc, String token);
  Future<void> updateProfile(int id, FormData doc, String token);
  Future<bool> deleteProfile(int id, String token);
  Future<List<ProfileModel>> getUserCreatedProfileList(String token);
  Future<void> getProfileList(String token);
  Future<List<ProfileModel>> fetchLikedProfileList(String token);
}

class ProfileDataSourceImpl implements ProfileDataSource {
  final Api _api = Api();
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  @override
  Future<List<ProfileModel>> fetchLikedProfileList(String token) async {
    final response = await _api.get(Urls.likedProfileList, token: token);
    print("response from fetchLikedProfileList : \n");
    print(response);
    if (response.success) {
      return (response.data as List<dynamic>)
          .map((e) => ProfileModel.fromMap(e))
          .toList();
    } else {
      throw ServerException(response.message);
    }
  }

  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  @override
  Future<void> createProfile(FormData doc, String token) async {
    try {
      final res = await _api.post(
        Urls.createProfile,
        formData: doc,
        token: token,
      );

      if (res.success) {
      } else {
        throw ServerException(res.message);
      }
    } on DioException catch (e) {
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
    } catch (e) {
      rethrow;
    }
  }

  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  @override
  Future<bool> deleteProfile(int id, String token) async {
    try {
      final res = await _api.delete("${Urls.deleteProfile}/$id", token: token);

      return res.success;
    } on DioException catch (e) {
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
    } catch (e) {
      rethrow;
    }
  }
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------

  @override
  Future<void> getProfileList(String token) {
    throw UnimplementedError();
  }

  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  @override
  Future<List<ProfileModel>> getUserCreatedProfileList(String token) async {
    final response = await _api.get(
      Urls.getUserCreatedProfileList,
      token: token,
    );
    if (response.success) {
      final List<dynamic> lists = response.data;
      return lists.map((e) => ProfileModel.fromMap(e)).toList();
    } else {
      throw ServerException(response.message);
    }
  }

  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  //--------------------------------------------------------------------------------------------
  @override
  Future<void> updateProfile(int id, FormData doc, String token) async {
    try {
      await _api.post("${Urls.updateProfile}/$id", formData: doc, token: token);
    } on DioException catch (e) {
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
    } catch (e) {
      rethrow;
    }
  }
}

//--------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------
//--------------------------------------------------------------------------------------------
