import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/models/user/request_model/request_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';

abstract interface class PublicRepository {
  Future<List<ProfileModel>> fetchProfilesList(
    String token,
    int page,
    Map<String, dynamic> message,
  );
  // Future<ProfileModel> fetchSingleProfile(String token, int id);
  Future<bool> findLikedOrNot(String token, int id);
  Future<bool> likeAProfile(bool like, String token, int id);
  Future<bool> sendRequest(
    String token,
    int receiverId,
    int receiverProfileId,
    int senderProfileId,
  );
  Future<List<RequestModel>> showPendingRequests(String token);
  Future<List<RequestModel>> showAcceptedRequests(String token);
  Future<List<RequestModel>> showRejectedRequests(String token);
  Future<bool> acceptRequest(String token, int id);
  Future<bool> rejectRequest(String token, int id);
  Future<List<RequestModel>> showSendedRequests(String token);
}

class PublicRepositoryImpl implements PublicRepository {
  final Api _api = Api();
  //================================================================================================
  //================================================================================================
  @override
  Future<List<ProfileModel>> fetchProfilesList(
    String token, [
    int page = 1,
    Map<String, dynamic> message = const {},
  ]) async {
    final response = await _api.get(
      '${Urls.getAllProfiles}?page=$page',
      token: token,
      data: message,
    );
    if (response.success) {
      return (response.data as List<dynamic>)
          .map((e) => ProfileModel.fromMap(e))
          .toList();
    } else {
      throw ServerException(response.message);
    }
  }

  //================================================================================================
  //================================================================================================

  @override
  Future<bool> findLikedOrNot(String token, int id) async {
    final response = await _api.post(
      Urls.findAProfileLikedOrNot,
      data: {"profile_id": id},
      token: token,
    );
    return response.data;
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<bool> sendRequest(
    String token,
    int receiverId,
    int receiverProfileId,
    int senderProfileId,
  ) async {
    final response = await _api.post(
      Urls.sendRequest,
      data: {
        "receiver_id": receiverId, // user id on which it is send
        "sender_profile_id": senderProfileId, // meri profiel ki id
        "receiver_profile_id": receiverProfileId, // profile id
      },
      token: token,
    );

    if (response.success) {
      return true;
    } else {
      throw ServerException(response.message);
    }
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<bool> likeAProfile(bool like, String token, int id) async {
    final response = await _api.post(
      Urls.likeAProfile,
      data: {"profile_id": id, "liked": like},
      token: token,
    );
    return response.success;
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<List<RequestModel>> showAcceptedRequests(String token) async {
    final response = await _api.get(Urls.showAcceptedRequests, token: token);

    return (response.data as List<dynamic>)
        .map((e) => RequestModel.fromJson(e))
        .toList();
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<List<RequestModel>> showPendingRequests(String token) async {
    final response = await _api.get(Urls.showPendingRequests, token: token);

    return (response.data as List<dynamic>)
        .map((e) => RequestModel.fromJson(e))
        .toList();
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<List<RequestModel>> showRejectedRequests(String token) async {
    final response = await _api.get(Urls.showRejectedRequests, token: token);

    return (response.data as List<dynamic>)
        .map((e) => RequestModel.fromJson(e))
        .toList();
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<bool> acceptRequest(String token, int id) async {
    final response = await _api.post(
      Urls.acceptRequest,
      token: token,
      data: {"request_id": id},
    );

    return response.success;
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<bool> rejectRequest(String token, int id) async {
    final response = await _api.post(
      Urls.rejectRequest,
      token: token,
      data: {"request_id": id},
    );
    return response.success;
  }

  //================================================================================================
  //================================================================================================
  @override
  Future<List<RequestModel>> showSendedRequests(String token) async {
    final response = await _api.get(Urls.showallsendedrequest, token: token);

    return (response.data as List<dynamic>)
        .map((e) => RequestModel.fromJson(e))
        .toList();
  }

  //================================================================================================
  //================================================================================================
}
