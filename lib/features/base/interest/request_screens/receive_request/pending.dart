import 'package:vaishnav_bandhan/core/common/models/user/request_model/request_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/utils/show_confirmation.dart';
import '../../controller/interest_controller.dart';

class PendingReq extends StatefulWidget {
  const PendingReq({super.key});
  static const routeName = "/pending";

  @override
  State<PendingReq> createState() => _PendingReqState();
}

class _PendingReqState extends State<PendingReq> {
  final InterestController _interestController = InterestController.instance;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => (_interestController.pendingRequestList.isEmpty)
          ? const Center(child: Text("No Profile received till yet"))
          : ListView.builder(
              itemCount: _interestController.pendingRequestList.length,
              itemBuilder: (context, index) {
                return _PendingReqPage(
                  user: _interestController.pendingRequestList[index],
                  controller: _interestController,
                );
              },
            ),
    );
  }
}

//-----------------------------------Pending Request UI Page --------------------
class _PendingReqPage extends StatelessWidget {
  final RequestModel user;
  final InterestController controller;

  const _PendingReqPage({required this.user, required this.controller});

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
      profileController: profileController,
      text: fullName,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                InfoPage(controller: profileController, profile: user.profile),
          ),
        );
      },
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
                  "accept",
                  () async {
                    try {
                      final res = await controller.acceptRequest(user.id);
                      if (res) {
                        await controller.fetchRequests();
                        Utils.successMessage("Profile Accepted successfully.");

                        Navigator.pop(context);
                      }
                    } on ServerException catch (e) {
                      Utils.toastmessge(e.message);
                    }
                  },
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Accept', style: TextStyle(fontSize: 15)),
              ),
            ),
          ),
          const GapWidget(),
          Flexible(
            child: SizedBox(
              width: double.infinity,
              height: 40,
              child: TextButton(
                onPressed: () => showConfirmation(
                  context,
                  controller,
                  "reject",
                  () async {
                    try {
                      final res = await controller.rejectRequest(user.id);
                      if (res) {
                        Utils.successMessage("Profile Rejected successfully.");
                        Navigator.pop(context);
                      }
                    } on ServerException catch (e) {
                      Utils.toastmessge(e.message);
                    }
                  },
                  Colors.red,
                ),
                style: TextButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Reject', style: TextStyle(fontSize: 15)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
