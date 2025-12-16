import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../../core/common/models/user/request_model/request_model.dart';
import '../../controller/interest_controller.dart';

class SendReq extends StatefulWidget {
  const SendReq({super.key});

  @override
  State<SendReq> createState() => _SendReqState();
}

class _SendReqState extends State<SendReq> {
  final InterestController _interestController = InterestController.instance;
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _interestController.startListen();
    return Obx(
      () => (_interestController.sendedRequestList.isEmpty)
          ? const Center(child: Text("No Profile sended till yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _interestController.sendedRequestList.length,
              itemBuilder: (context, index) {
                return _SendedRequestPage(
                  user: _interestController.sendedRequestList[index],
                  controller: _interestController,
                );
              },
            ),
    );
  }
}

//-----------------------------------Pending Request UI Page --------------------
class _SendedRequestPage extends StatelessWidget {
  final RequestModel user;
  final InterestController controller;

  const _SendedRequestPage({required this.user, required this.controller});

  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository.instance;
    final SingleProfileController profileController = SingleProfileController(
      user.profile,
    );
    final fullName = userRepository.userProfilesList
        .firstWhere(
          (e) => e.id == user.senderProfileId,
          orElse: () => ProfileModel.empty(),
        )
        .fullName;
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
      button: Card(
        elevation: 8,
        margin: const EdgeInsets.all(0),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
        child: Container(
          decoration: BoxDecoration(
            // border: Border.all(color: Colors.black87),
            borderRadius: const BorderRadius.all(Radius.circular(30)),
            color: _getStatusColors(user.status),
          ),
          width: double.infinity,
          height: 35,
          child: Center(
            child: Text(
              user.status,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: _getStatusColors(user.status, true),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Color _getStatusColors(String status, [bool forText = false]) {
  switch (status) {
    case "pending":
      return forText ? Colors.black : Colors.yellow;
    case "rejected":
      return forText ? Colors.white : Colors.red;
    case "accepted":
      return forText ? Colors.white : const Color.fromARGB(255, 40, 134, 43);

    default:
      return forText ? Colors.white : Colors.black;
  }
}
