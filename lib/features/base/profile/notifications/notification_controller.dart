import 'package:get/get.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import '../../../../core/api/api.dart';
import '../../../../core/common/models/user/profile_model.dart';
import '../../../../data/repository/user_repository.dart';

class NotificationController extends GetxController {
  static NotificationController get instance =>
      Get.isRegistered<NotificationController>()
      ? Get.find<NotificationController>()
      : Get.put(NotificationController());

  final Api _api = Api();
  final recentApprovedProfileList = <ProfileModel>[].obs;
  final UserRepository _userRepository = UserRepository.instance;
  final isLoading = false.obs;
  final count = 0.obs;

  @override
  void onInit() {
    _initData();
    super.onInit();
  }

  Future<void> retry() async => await _initData();

  Future<void> _initData() async {
    try {
      isLoading.value = true;
      final res = await _api.get(
        "${Urls.baseURL}/new-member",
        token: _userRepository.token.value,
      );
      if (res.success) {
        count.value = res.response["count"];
        final userList = (res.data as List<dynamic>?)
            ?.map((e) => ProfileModel.fromMap(e))
            .toList();
        if (userList != null) {
          recentApprovedProfileList.assignAll(userList);
        } else {
          count.value = 0;
        }
      }
      isLoading.value = false;
    } catch (e) {
      count.value = 0;
      isLoading.value = false;
    }
  }
}
