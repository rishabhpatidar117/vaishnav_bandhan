import 'package:vaishnav_bandhan/core/common/models/user/request_model/request_model.dart';
import 'package:vaishnav_bandhan/core/common/models/user/user_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/show_confirmation.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/interest_controller.dart';

class RejectedReq extends StatefulWidget {
  final List<UserModel> users;
  const RejectedReq({super.key, required this.users});

  static const routeName = "/rejected";

  @override
  State<RejectedReq> createState() => _RejectedReqState();
}

class _RejectedReqState extends State<RejectedReq> {
  final InterestController _interestController = InterestController.instance;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => (_interestController.rejectedRequestList.isEmpty)
          ? const Center(child: Text("No Profile rejected till yet"))
          : ListView.builder(
              itemCount: _interestController.rejectedRequestList.length,
              itemBuilder: (context, index) {
                return RequestReqPage(
                  user: _interestController.rejectedRequestList[index],
                  controller: _interestController,
                );
              },
            ),
    );
  }
}

//--------------------------------Reject Request UI page----------------------------
class RequestReqPage extends StatelessWidget {
  final RequestModel user;
  final InterestController controller;
  const RequestReqPage({
    super.key,
    required this.user,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository.instance;
    final SingleProfileController profileController = SingleProfileController(
      user.profile,
    );
    final fullName = userRepository.userProfilesList
        .where((e) => e.id == user.receiverProfileId)
        .first
        .fullName;
    print("on Pending Screen for ${user.profile.city}  $fullName");
    return ProfileItem(
      profile: user.profile,
      changeIsFavorite: () async {
        await profileController.findLikedOrNot();
        await profileController.changeLike();
        await profileController.findLikedOrNot();
      },
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              InfoPage(controller: profileController, profile: user.profile),
        ),
      ),
      profileController: profileController,
      text: fullName,
      button: Row(
        children: [
          Flexible(
            child: SizedBox(
              width: double.infinity,
              height: 40,
              child: TextButton(
                onPressed: () => showConfirmation(
                  context,
                  controller,
                  "Accept",
                  () async {
                    try {
                      final res = await controller.acceptRequest(user.id);
                      if (res) {
                        Utils.successMessage("Profile Accepted successfully.");
                        Navigator.pop(context);
                      }
                    } on ServerException catch (e) {
                      Utils.toastmessge(e.message);
                    }
                  },
                  Colors.green,
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Accept', style: TextStyle(fontSize: 15)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
