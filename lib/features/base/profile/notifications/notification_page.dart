import 'package:get/get.dart';
import 'package:vaishnav_bandhan/features/base/profile/notifications/notification_controller.dart';
import 'package:flutter/material.dart';
import '../../../../core/common/widgets/profile_item/profile_item.dart';
import '../../../../core/utils/colors.dart';
import '../../../public/controller/single_profile_controller.dart';
import '../../../user_details/screen/more_info.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final NotificationController _notificationController =
      NotificationController.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        title: const Text('Notification'),
      ),

      body: RefreshIndicator(
        onRefresh: () async => await _notificationController.retry(),
        child: Obx(
          () => Stack(
            children: [
              ListView(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ListView.separated(
                  separatorBuilder: (context, divide) {
                    return const SizedBox();
                  },
                  itemCount:
                      _notificationController.recentApprovedProfileList.length,
                  itemBuilder: (context, index) {
                    final SingleProfileController
                    singleProfileController = SingleProfileController(
                      _notificationController.recentApprovedProfileList[index],
                    );
                    return Padding(
                      padding: EdgeInsets.only(top: index == 0 ? 6 : 0),
                      child: ProfileItem(
                        profileController: singleProfileController,
                        profile: _notificationController
                            .recentApprovedProfileList[index],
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
                                profile: _notificationController
                                    .recentApprovedProfileList[index],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
