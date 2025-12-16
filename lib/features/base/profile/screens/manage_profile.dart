import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/provider/app_level_provider.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/Widgets/manage_user_item_new.dart';

import '../../../../core/common/widgets/gap.dart';
import '../../../../core/utils/colors.dart';

class ManageProfile extends StatefulWidget {
  const ManageProfile({super.key});

  @override
  State<ManageProfile> createState() => _ManageProfileState();
}

class _ManageProfileState extends State<ManageProfile> {
  @override
  Widget build(BuildContext context) {
    Provider.of<AppLevelProvider>(context, listen: false);
    final UserRepository userRepository = UserRepository.instance;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        title: const Text('Manage Profile'),
        actions: [
          IconButton(
            onPressed: () => userRepository.getUserProfileList(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Obx(() {
          if (userRepository.userProfilesList.isNotEmpty) {
            return Stack(
              children: [
                ListView.separated(
                  separatorBuilder: (context, index) =>
                      const GapWidget(size: -6),
                  itemCount: userRepository.userProfilesList.length,
                  itemBuilder: (context, index) {
                    final profile = userRepository.userProfilesList[index];
                    return Padding(
                      padding: EdgeInsets.only(top: index == 0 ? 6 : 0),
                      child: ManageProfileItems(
                        profile: profile,
                        onTap: () async {
                          // context.go(InfoPage.manageProfile,
                          //     extra: profile);
                        },
                      ),
                    );
                  },
                ),
                Obx(() => Loader(userRepository.isLoading.value)),
              ],
            );
          } else {
            return const Center(child: Text("You dont created a profile yet."));
          }
        }),
      ),
    );
  }
}
