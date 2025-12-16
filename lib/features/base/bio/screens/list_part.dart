import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/profile_item.dart';
import 'package:vaishnav_bandhan/features/public/controller/public_controller.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/more_info.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'add_sense.dart';

class ListViewData extends StatefulWidget {
  const ListViewData({super.key});

  @override
  State<ListViewData> createState() => _ListViewDataState();
}

class _ListViewDataState extends State<ListViewData> {
  @override
  Widget build(BuildContext context) {
    final PublicController publicController = PublicController.instance;
    return Obx(() {
      if (publicController.isLoading.isTrue &&
          publicController.verifiedProfileList.isEmpty) {
        return const Loader(true);
      }
      return Stack(
        children: [
          LazyLoadScrollView(
            onEndOfPage: () => publicController.fetchMore(),
            child: ListView.separated(
              cacheExtent: 10,
              separatorBuilder: (__, ini) =>
                  (ini % 3 == 0) ? const AddSense() : const SizedBox(),
              itemCount: publicController.verifiedProfileList.length,
              itemBuilder: (context, index) {
                final SingleProfileController profileController =
                    SingleProfileController(
                      publicController.verifiedProfileList[index],
                    );
                return Padding(
                  padding: EdgeInsets.only(top: index == 0 ? 6 : 0),
                  child: ProfileItem(
                    profileController: profileController,
                    profile: publicController.verifiedProfileList[index],
                    changeIsFavorite: () async {
                      await profileController.findLikedOrNot();
                      await profileController.changeLike();
                      await profileController.findLikedOrNot();
                    },
                    onTap: () async {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => InfoPage(
                            controller: profileController,
                            profile:
                                publicController.verifiedProfileList[index],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          // Secondary Loader
          if (publicController.isLoading.isTrue &&
              publicController.verifiedProfileList.isNotEmpty)
            Align(
              alignment: Alignment.bottomCenter,
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: Colors.red,
                size: 60,
              ),
            ),
        ],
      );
    });
  }
}
