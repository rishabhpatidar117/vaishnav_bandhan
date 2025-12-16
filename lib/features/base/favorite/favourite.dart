// ignore_for_file: prefer_is_empty

import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';

import '../../user_details/screen/more_info.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  @override
  Widget build(BuildContext context) {
    final UserRepository userRepository = UserRepository.instance;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Favourite'),
        centerTitle: true,
        backgroundColor: AppColors.bgColor,
        actions: [
          IconButton(
            onPressed: () => userRepository.getLikedProfile(),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        if (userRepository.likedProfileList.isEmpty) {
          return const Center(child: Text("You don`t liked any profile yet."));
        } else {
          final likedProfilesList = userRepository.likedProfileList;
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ListView.separated(
                  separatorBuilder: (context, divide) {
                    return const SizedBox();
                  },
                  itemCount: likedProfilesList.length,
                  itemBuilder: (context, index) {
                    final SingleProfileController singleProfileController =
                        SingleProfileController(likedProfilesList[index]);
                    return Padding(
                      padding: EdgeInsets.only(top: index == 0 ? 6 : 0),
                      child: ProfileItem(
                        profileController: singleProfileController,
                        profile: likedProfilesList[index],
                        changeIsFavorite: () async {
                          await singleProfileController.findLikedOrNot();
                          await singleProfileController.changeLike();
                        },
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => InfoPage(
                                controller: singleProfileController,
                                profile: likedProfilesList[index],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              if (userRepository.isLoading.isTrue)
                Loader(userRepository.isLoading.value),
            ],
          );
        }
      }),
    );
  }
}
