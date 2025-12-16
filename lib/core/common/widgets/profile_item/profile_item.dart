import 'package:vaishnav_bandhan/core/common/widgets/animated_send_icon.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:vaishnav_bandhan/core/common/widgets/profile_item/like_button.dart';
import 'package:vaishnav_bandhan/core/utils/image_provider.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';

import '../../models/user/profile_model.dart';
import '../gap.dart';
import 'send_request_button.dart';

class ProfileItem extends StatelessWidget {
  final ProfileModel profile;
  final Function()? onTap;
  final SingleProfileController profileController;
  final VoidCallback changeIsFavorite;
  final Widget? button;

  final String? text;
  const ProfileItem({
    super.key,
    required this.profile,
    required this.changeIsFavorite,
    this.button,
    this.text,
    required this.profileController,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final age = Utils.calculateAge(profile.dateOfBirth);
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        height: 305,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 1.2),
          borderRadius: BorderRadius.circular(10),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              YImage(
                width: double.infinity,
                url: profile.profileImagePath,
                height: 305,
              ),
              Padding(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.83,
                  top: MediaQuery.of(context).size.height * 0.01,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 40,
                      child: Obx(
                        () => YLikeButton(
                          profileId: profile.id,
                          onTap: changeIsFavorite,
                          isLiked: profileController.profile.liked,
                          loading: profileController.isLikeLoading.value,
                        ),
                      ),
                    ),
                    Transform.rotate(
                      angle: 12.2,
                      child: IconButton(
                        iconSize: 28,
                        onPressed: () => Utils.shareProfile(profile, age),
                        color: Colors.white,
                        icon: const AnimatedSendIcon(),
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Card(
                  color: Colors.transparent,
                  elevation: 0,
                  child: Container(
                    margin: const EdgeInsets.only(
                      bottom: 10,
                      left: 7,
                      right: 7,
                    ),
                    padding: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                    ),
                    width: 350,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 10, top: 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: (profile.fullName.length <= 24)
                                    ? Text(
                                        "${profile.fullName} | $age",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : Text(
                                        "${profile.fullName.substring(0, 24)}... | $age years",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                '${profile.selfGotra} | ${profile.maritalStatus}',
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          const GapWidget(size: -7),
                          Row(
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Profession',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  (profile.occupation.length <= 15)
                                      ? Text(
                                          profile.occupation,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        )
                                      : Text(
                                          '${profile.occupation.substring(0, 15)}..',
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ],
                              ),
                              const GapWidget(size: 25),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Manglik',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  Text(
                                    profile.manglik ? "Yes" : "No",
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const GapWidget(size: 25),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      'City',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                    (profile.city.length <= 12)
                                        ? Text(
                                            profile.city,
                                            maxLines: 3,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          )
                                        : Text(
                                            '${profile.city.substring(0, 12)}...',
                                            maxLines: 3,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          button ??
                              Row(
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: onTap,
                                    icon: const Icon(Icons.send),
                                    label: const Text('More Info'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.blue,
                                      side: const BorderSide(
                                        width: 2,
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                  const GapWidget(size: 8),
                                  SendRequestButton(
                                    controller: profileController,
                                  ),
                                ],
                              ),
                          if (text != null) const GapWidget(size: -10),
                          if (text != null)
                            Row(
                              children: [
                                const Text(
                                  'For ',
                                  style: TextStyle(fontSize: 14),
                                ),
                                Text(
                                  '$text',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ),
                          if (text != null) const GapWidget(size: -10),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> shareProfile(String age1) async =>
      await Utils.shareProfile(profile, age1);
}
