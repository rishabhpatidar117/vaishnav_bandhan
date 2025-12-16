import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/repository/public_repository.dart';
import 'package:get/get.dart';

class PublicController extends GetxController {
  final PublicRepository _publicRepository = PublicRepositoryImpl();
  final UserRepository _userRepository = UserRepository.instance;
  static PublicController get instance =>
      Get.isRegistered() ? Get.find() : Get.put(PublicController());
  final isLoading = false.obs;
  final isLoaded = false.obs;
  int currentPage = 1;
  bool canLoadMore = true;
  final verifiedProfileList = <ProfileModel>[].obs;

  @override
  void onInit() {
    _fetchProfilesList();
    super.onInit();
  }

  @override
  void dispose() {
    super.dispose();
    canLoadMore = true;
    currentPage = 1; // Reset the page number
  }

  refreshPage() async {
    currentPage = 1;
    canLoadMore = true;
    isLoaded.value = false;
    _fetchProfilesList();
  }

  Future<void> _fetchProfilesList() async {
    try {
      isLoading.value = true;
      final rexs = await _publicRepository.fetchProfilesList(
        _userRepository.token.value,
        currentPage,
        {},
      );
      verifiedProfileList.assignAll(rexs);
      if (rexs.length >= 10) {
        currentPage++;
      } else {
        canLoadMore = false;
      }
      shuffleList();
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> fetchMore() async {
  //   try {
  //     if (canLoadMore == false) {
  //       return;
  //     }
  //     if (isLoaded.value) return;
  //     if (isLoading.value) return;
  //     isLoading.value = true;
  //     final rexs = await _publicRepository.fetchProfilesList(
  //       _userRepository.token.value,
  //       currentPage,
  //       {},
  //     );
  //     if (rexs.isEmpty || rexs.length < 10) {
  //       canLoadMore = false;
  //       isLoaded.value = true;
  //       Utils.toastmessge("No more Biodata available.");
  //       rexs.shuffle();
  //       verifiedProfileList.addAll(rexs);
  //       // currentPage;
  //       return;
  //     }

  //     rexs.shuffle();
  //     verifiedProfileList.addAll(rexs);
  //     currentPage++;
  //     isLoading.value = false;
  //   } on ServerException catch (e) {
  //     Utils.toastmessge(e.message);
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }

  Future<void> fetchMore() async {
    if (!canLoadMore || isLoading.value) return;

    isLoading.value = true;

    await Future.delayed(const Duration(milliseconds: 300)); // debounce
    try {
      final rexs = await _publicRepository.fetchProfilesList(
        _userRepository.token.value,
        currentPage,
        {},
      );

      if (rexs.isEmpty || rexs.length < 10) {
        canLoadMore = false;
        Utils.toastmessge("No more Biodata available.");
      }

      rexs.shuffle();
      verifiedProfileList.addAll(rexs);

      if (rexs.length >= 10) {
        currentPage++;
      } else {
        isLoaded.value = true; // only set at end
      }
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      // release loading state after everything is done
      isLoading.value = false;
    }
  }

  shuffleList() {
    verifiedProfileList.shuffle();
  }

  // ==============================================
  // ==============================================
  Future<bool> findLikedOrNot(int id, String token) async =>
      await _publicRepository.findLikedOrNot(token, id);

  // ==============================================
  // ==============================================

  Future<bool> likeAProfile(bool change, int id, String token) async =>
      await _publicRepository.likeAProfile(change, token, id);

  // ==============================================
  // ==============================================

  Future<bool> sendRequest(
    String token,
    int receiverId,
    int receiverProfileId,
    int senderProfileId,
  ) async => await _publicRepository.sendRequest(
    token,
    receiverId,
    receiverProfileId,
    senderProfileId,
  );

  // ==============================================
  // ==============================================

  // ==============================================
  // ==============================================
}
