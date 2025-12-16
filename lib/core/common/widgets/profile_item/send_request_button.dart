import 'package:vaishnav_bandhan/features/base/bio/screens/select_user_bottom_sheet.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repository/user_repository.dart';

class SendRequestButton extends StatelessWidget {
  final SingleProfileController controller;
  const SendRequestButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository.instance;
    bool isPersonalProfile =
        controller.model.value.userId ==
        userRepository.userModel.value.user?.id;
    return isPersonalProfile
        ? OutlinedButton.icon(
            onPressed: null,
            icon: Icon(
              controller.model.value.requestSent ? Icons.cancel : Icons.send,
            ),
            label: const Text('Send Request'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.grey.shade400,
              backgroundColor: Colors.grey.shade300,
            ),
          )
        : Obx(
            () => OutlinedButton.icon(
              onPressed: () async {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => BottomSheet(
                    onClosing: () {},
                    builder: (_) =>
                        YSelectUserBottomSheet(profileController: controller),
                  ),
                );
              },
              icon: Icon(
                controller.model.value.requestSent ? Icons.cancel : Icons.send,
              ),
              label: Text(
                controller.model.value.requestSent
                    ? 'Cancel request'
                    : 'Send Request',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: controller.model.value.requestSent
                    ? Colors.red
                    : Colors.green,
                side: BorderSide(
                  width: 2,
                  color: controller.model.value.requestSent
                      ? Colors.red
                      : Colors.green,
                ),
              ),
            ),
          );
  }
}
