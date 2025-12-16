import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/public_controller.dart';

import 'package:get/get.dart';

class SingleProfileController extends GetxController {
  final ProfileModel profile;
  SingleProfileController(this.profile) {
    init();
  }

  final UserRepository _userRepository = UserRepository.instance;
  final PublicController _publicController = PublicController.instance;

  final Rx<ProfileModel> model = ProfileModel.empty().obs;
  final isLikeLoading = false.obs;
  final checkLike = false.obs;
  init() {
    model.value = profile;
  }

  listenToLikes() async {
    do {
      Future.delayed(const Duration(seconds: 10), () async {
        await findLikedOrNot();
      });
    } while (checkLike.value);
  }

  findLikedOrNot() async {
    try {
      isLikeLoading.value = true;
      final res = await _publicController.findLikedOrNot(
        profile.id,
        _userRepository.token.value,
      );
      model.value.liked = res;
      update();
    } on ServerException catch (e) {
      print(e.message);
    } finally {
      isLikeLoading.value = false;
      // Future.delayed(const Duration(seconds: 3), () => findLikedOrNot());
    }
  }

  changeLike() async {
    try {
      isLikeLoading.value = true;
      await _publicController.likeAProfile(
        !model.value.liked,
        profile.id,
        _userRepository.token.value,
      );
      final profile1 = _publicController.verifiedProfileList.singleWhere(
        (e) => profile.id == e.id,
      );
      profile1.liked = !model.value.liked;
      _userRepository.getLikedProfile();
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      isLikeLoading.value = false;
    }
  }
}
