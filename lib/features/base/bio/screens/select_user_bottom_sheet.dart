import 'package:cached_network_image/cached_network_image.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/failure/server_exception.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/features/base/bio/controller/y_select_user_bottom_sheet_controller.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class YSelectUserBottomSheet extends StatefulWidget {
  final SingleProfileController profileController;
  const YSelectUserBottomSheet({super.key, required this.profileController});

  @override
  State<YSelectUserBottomSheet> createState() => _YSelectUserBottomSheetState();
}

class _YSelectUserBottomSheetState extends State<YSelectUserBottomSheet> {
  final YSelectUserBottomSheetController bottomSheetController = Get.put(
    YSelectUserBottomSheetController(),
  );

  @override
  Widget build(BuildContext context) {
    bottomSheetController.updateList();
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: 50,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const GapWidget(),
                Text(
                  'Select a Profile',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.bgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const GapWidget(),
                Container(height: 2, color: Colors.grey),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 9,
                  ),
                  height: 310,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => const GapWidget(),
                    itemCount: bottomSheetController.profileList.length,
                    itemBuilder: (context, index) {
                      final profile = bottomSheetController.profileList[index];
                      return Material(
                        elevation: 5,
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                          ),
                          child: ListTile(
                            enabled: profile.isverified,
                            leading: CircleAvatar(
                              radius: 40,
                              backgroundImage: CachedNetworkImageProvider(
                                profile.profileImagePath,
                              ),
                            ),
                            title: Text(
                              profile.fullName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: profile.isverified
                                ? null
                                : const Text(
                                    "Profile is under review.",
                                    style: TextStyle(color: Colors.redAccent),
                                  ),
                            trailing: Obx(
                              () => Icon(
                                bottomSheetController.selectedIndex.value ==
                                        index
                                    ? Icons.check_box
                                    : Icons.check_box_outline_blank,
                                color: profile.isverified ? null : Colors.grey,
                              ),
                            ),
                            onTap: () => profile.isverified
                                ? bottomSheetController.setCurrentIndex(index)
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  height: 50,
                  width: MediaQuery.of(context).size.width,
                  child: Obx(
                    () => TextButton.icon(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          bottomSheetController.selectedIndex.value == 300
                              ? const Color.fromARGB(255, 243, 104, 94)
                              : AppColors.bgColor,
                        ),
                      ),
                      onPressed: () {
                        sendRequest();
                      },
                      icon: const Icon(Icons.send, color: Colors.white),
                      label: const Text(
                        'Send Request',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Obx(() => Loader(bottomSheetController.isLoading.value)),
      ],
    );
  }

  sendRequest() async {
    try {
      if (bottomSheetController.isLoading.value) return;
      if (bottomSheetController.selectedIndex.value == 300) {
        Utils.toastmessge('Please Select  a Profile');
      } else {
        bottomSheetController.setIsLoading(true);
        final res = await bottomSheetController.sendRequest(
          widget.profileController.model.value.userId,
          widget.profileController.model.value.id,
        );
        if (res) {
          Utils.successMessage("Request Sent Successfully.");
          if (mounted) Navigator.pop(context);
        } else {
          Utils.toastmessge("Failed to send request");
        }
      }
    } on ServerException catch (e) {
      Utils.toastmessge(e.message);
    } finally {
      bottomSheetController.setIsLoading(false);
    }
  }
}
