import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/repository/public_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YSearchController extends GetxController {
  static YSearchController get instace =>
      Get.isRegistered() ? Get.find() : Get.put(YSearchController());
  final PublicRepositoryImpl _impl = PublicRepositoryImpl();

  final UserRepository _userRepository = UserRepository.instance;
  final isLoading = false.obs;
  TextEditingController locationController = TextEditingController();
  List<String> gender = ["Male", "Female"];
  List<String> maritStatus = ["Single", "Divorced", "Separated", "Wedowed"];
  final selectGender = "Male".obs;
  final selectMaritStatus = "Single".obs;
  int currentPage = 1;

  final verifiedProfileList = <ProfileModel>[].obs;
  final isLoaded = false.obs;
  bool canLoadMore = true;
  @override
  void dispose() {
    super.dispose();
    locationController.dispose();
    currentPage = 1;
  }

  search() {
    currentPage = 1;
    canLoadMore = true;
    isLoaded.value = false;
    _fetchProfilesList();
  }

  void clearFields() {
    locationController.text = "";
    currentPage = 1;
    verifiedProfileList.clear();
    isLoaded.value = false;
  }

  Future<void> _fetchProfilesList() async {
    try {
      if (canLoadMore == false) {
        return;
      }
      verifiedProfileList.clear();
      isLoading.value = true;
      final rexs = await _impl
          .fetchProfilesList(_userRepository.token.value, currentPage, {
            "city": locationController.text.trim(),
            "select_gender": selectGender.value,
            "marital_status": selectMaritStatus.value,
          });

      if (rexs.isEmpty || rexs.length < 10) {
        canLoadMore = false;
        isLoaded.value = true;
        Utils.toastmessge("No more Biodata available.");
        verifiedProfileList.addAll(rexs);
        // currentPage;
        return;
      } // no more data
      verifiedProfileList.addAll(rexs);
      currentPage++;
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchMore() async {
    try {
      if (canLoadMore == false) {
        return;
      }
      print('fetch more');
      if (isLoaded.value) return;
      print('fetch more $isLoaded');
      isLoading.value = true;
      final rexs = await _impl
          .fetchProfilesList(_userRepository.token.value, currentPage, {
            "city": locationController.text.trim(),
            "select_gender": selectGender.value,
            "marital_status": selectMaritStatus.value,
          });
      if (rexs.isEmpty || rexs.length < 10) {
        isLoaded.value = true;
        Utils.toastmessge("No more Biodata available.");
        return;
      } // no more data
      verifiedProfileList.addAll(rexs);
      currentPage++;
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }
}
