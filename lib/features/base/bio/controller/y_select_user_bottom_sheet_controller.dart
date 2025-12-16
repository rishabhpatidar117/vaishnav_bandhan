import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/public_controller.dart';
import 'package:get/get.dart';

class YSelectUserBottomSheetController extends GetxController {
  final PublicController _publicController = PublicController.instance;
  final UserRepository _repository = UserRepository.instance;

  final selectedIndex = 300.obs;
  final profileList = <ProfileModel>[].obs;
  final isLoading = false.obs;
  updateList() {
    profileList.assignAll(_repository.userProfilesList);
    selectedIndex.value = 300;
  }

  setIsLoading(bool val) => isLoading.value = val;
  Future<bool> sendRequest(int receiverId, int receiverProfileId) async =>
      await _publicController.sendRequest(
        _repository.token.value,
        receiverId,
        receiverProfileId,
        _repository.userProfilesList[selectedIndex.value].id,
      );

  setCurrentIndex(int index) => selectedIndex.value = index;
}

/**
 * jsonEncode({
            "receiver_id": receiverId, // user id on which it is send
            "sender_profile_id": senderProfileId, // meri profiel ki id
            "receiver_profile_id": receiverProfileId // profile id
          }));

 */
