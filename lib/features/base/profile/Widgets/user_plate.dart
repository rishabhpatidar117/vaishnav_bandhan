import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YUserPlate extends StatelessWidget {
  const YUserPlate({super.key});
  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository.instance;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 18),
      padding: const EdgeInsets.symmetric(vertical: 9.0, horizontal: 15),
      child: Row(
        children: [
          const Hero(
            tag: 'UserProfile',
            child: CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 50),
            ),
          ),
          const GapWidget(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(
                () =>
                    Text("${userRepository.userModel.value.user?.name ?? ""}"),
              ),
              const GapWidget(size: -10),
              Obx(() => Text("${userRepository.userModel.value.user?.phone}")),
            ],
          ),
          const GapWidget(size: 9),
        ],
      ),
    );
  }
}
