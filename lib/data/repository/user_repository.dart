import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/models/user/user_account_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/storage_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/data/profile_data_source.dart';
import 'package:get/get.dart';

import '../../core/api/api.dart';
import 'package:http/http.dart' as http;

class UserRepository extends GetxController {
  static UserRepository get instance => Get.isRegistered()
      ? Get.find()
      : Get.put(UserRepository(ProfileDataSourceImpl()));
  final StorageRepository _storageRepository = StorageRepository.instance;
  // final InterestController _interestController = InterestController.instance;

  final ProfileDataSource _profileDataSource;
  UserRepository(this._profileDataSource);
  void Function() get getLikedProfile => _getLikedProfile;
  final Api _api = Api();

  final userModel = UserAccountModel().obs;
  final userProfilesList = <ProfileModel>[].obs;
  final token = "".obs;

  final isLoading = false.obs;

  final likedProfileList = <ProfileModel>[].obs;

  /* get apperoved user list
  ///
  // static Future<List<UserModel>> getApprovedUserList() async {
  //   final Api api = Api();
  //   try {
  //     final response = await api.sendRequest.get(Urls.fetchApprovedUserList);
  //     ApiResponse res = ApiResponse.fromResponse(response.data);
  //     if (res.success) {
  //       return res.data.map((e) => UserModel.fromFireStore(e)).toList();
  //     } else {
  //       throw res.message;
  //     }
  //   } catch (e) {
  //     throw e.toString();
  //   }
  // }
  */

  @override
  void onInit() {
    super.onInit();
    _getDetails();
  }

  void updateToken(String token) => this.token.value = token;
  void updateAccountModel(UserAccountModel model) => userModel(model);

  Future<void> deleteProfile(int id) async {
    try {
      if (isLoading.isFalse) {
        isLoading.value = true;
        final response = await _profileDataSource.deleteProfile(
          id,
          token.value,
        );
        if (response) {
          _fetchProfiles();
        }
      }
    } on ServerException catch (e) {
      print("error at UserRepoGetProfile ${e.message}");
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getUserProfileList() async {
    try {
      if (isLoading.isFalse) {
        isLoading.value = true;
        await _fetchProfiles();
      }
    } catch (e) {
      print("error at UserRepoGetProfile $e");
    } finally {
      isLoading.value = false;
    }
  }

  void _getDetails() async {
    try {
      isLoading.value = true;
      token.value = await _storageRepository.readToken() ?? "";
      final user = await _storageRepository.readUser();
      userModel.value = UserAccountModel.fromRawJson(user);
      _fetchProfiles();
      _getLikedProfile();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _fetchProfiles() async {
    try {
      final response = await _profileDataSource.getUserCreatedProfileList(
        token.value,
      );
      userProfilesList.assignAll(response);
    } on ServerException catch (e) {
      print(e.message);
    } finally {
      isLoading.value = false;
      // _interestController.fetchRequests(true);
    }
  }

  Future<void> _fetchApprovedProfiles() async {
    try {
      var headers = {'Authorization': token.value};
      var request = http.Request('GET', Uri.parse(Urls.getApprovedList));
      request.headers.addAll(headers);
      http.StreamedResponse response = await request.send();

      if (response.statusCode == 200) {
        print(await response.stream.bytesToString());
      } else {
        print(response.reasonPhrase);
      }
    } on ServerException catch (e) {
      print(e.message);
    } finally {
      isLoading.value = false;
      // _interestController.fetchRequests(true);
    }
  }

  void _getLikedProfile() async {
    try {
      isLoading.value = true;
      final response = await _profileDataSource.fetchLikedProfileList(
        token.value,
      );
      likedProfileList.assignAll(response);
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    likedProfileList.clear();
    userModel.value = UserAccountModel();
    token.value = "";
    userProfilesList.clear();
    _storageRepository.clearData();
  }

  Future<void> getUserDetails({String? name, String? email}) async {
    try {
      isLoading.value = true;
      final re = await _api.get(Urls.getUserProfile, token: token.value);
      if (re.success) {
        print("re data  ${re.data}");
        final userData = JsonUser.fromJson(re.data);
        isLoading.value = false;
        final newUser = userModel.value.copyWith(user: userData);
        await _storageRepository.storeUser(newUser.toRawJson());
        userModel.value = newUser;
      } else {
        isLoading.value = false;
        Utils.toastmessge(re.message);
      }
    } on ServerException catch (e) {
      isLoading.value = false;
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  Future<String?> updateUserDetails({String? name, String? email}) async {
    try {
      isLoading.value = true;
      final re = await _api.put(
        Urls.updateUserProfile,
        data: {"user_name": name, "email": email},
        token: token.value,
      );
      if (re.success) {
        isLoading.value = false;
        Utils.successMessage(re.message);
        getUserDetails();
        return null;
      } else {
        isLoading.value = false;
        Utils.toastmessge(re.message);
        return re.message;
      }
    } on ServerException catch (e) {
      isLoading.value = false;
      Utils.toastmessge(e.message);
      return "error";
    } finally {
      isLoading.value = false;
    }
  }
}
