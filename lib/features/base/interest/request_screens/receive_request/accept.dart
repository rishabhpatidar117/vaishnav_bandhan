import 'package:vaishnav_bandhan/core/common/models/user/request_model/request_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/show_confirmation.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/interest/controller/interest_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../public/controller/single_profile_controller.dart';

class Acceptreq extends StatefulWidget {
  const Acceptreq({super.key});
  static const routeName = "/accept";

  @override
  State<Acceptreq> createState() => _AcceptreqState();
}

class _AcceptreqState extends State<Acceptreq> {
  final InterestController _interestController = InterestController.instance;
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => (_interestController.acceptedRequestList.isEmpty)
          ? const Center(child: Text("No Profile accepted till yet"))
          : ListView.builder(
              itemCount: _interestController.acceptedRequestList.length,
              itemBuilder: (context, index) {
                return AcceptedReqPage(
                  user: _interestController.acceptedRequestList[index],
                  controller: _interestController,
                );
              },
            ),
    );
  }
}

//----------------------------------Accept Request Page ------------------------------
class AcceptedReqPage extends StatelessWidget {
  final RequestModel user;
  final InterestController controller;

  const AcceptedReqPage({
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
    print(fullName);
    return ProfileItem(
      profile: user.profile,
      changeIsFavorite: () async {
        await profileController.findLikedOrNot();
        await profileController.changeLike();
        await profileController.findLikedOrNot();
      },
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                InfoPage(controller: profileController, profile: user.profile),
          ),
        );
      },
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
