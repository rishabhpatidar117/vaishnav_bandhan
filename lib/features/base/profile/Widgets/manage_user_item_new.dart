import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/utils/image_provider.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/data/profiles_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/screens/update_profile.dart';
import 'package:flutter/material.dart';

import '../../../../core/common/widgets/animated_send_icon.dart';
import '../../../../core/utils/colors.dart';

class ManageProfileItems extends StatelessWidget {
  final ProfileModel profile;
  final Function()? onTap;

  final Function()? changeIsFavorite;
  final Function()? changeIsRequestSent;

  const ManageProfileItems({
    super.key,
    required this.profile,
    this.changeIsFavorite,
    this.changeIsRequestSent,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    String age = Utils.calculateAge(profile.dateOfBirth);
    return Container(
      height: 310,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1.2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            YImage(url: profile.profileImagePath, width: double.infinity),
            Padding(
              padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.width * 0.85,
                top: MediaQuery.of(context).size.width * 0.02,
              ),
              child: Column(
                children: [
                  PopupMenuButton(
                    color: Colors.white,
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem(
                          onTap: () {
                            ProfilesRepository.instance.setControllers(profile);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    UpdateProfile(profileModel: profile),
                              ),
                            );
                          },
                          child: const Text('Edit Profile'),
                        ),
                        PopupMenuItem(
                          onTap: () {
                            openDeleteProfileDialog(context);
                          },
                          child: const Text('Delete Profile'),
                        ),
                      ];
                    },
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
                //margin: EdgeInsets.only(bottom: 5),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10, left: 5, right: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  height: 130,
                  width: 400,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10, top: 2),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: (profile.fullName.length >= 24)
                                  ? Text(
                                      "${profile.fullName..substring(0, 24)}.. | $age",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                  : Text(
                                      "${profile.fullName} | $age years",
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
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Profession',
                                  style: TextStyle(fontSize: 12),
                                ),
                                (profile.occupation.length >= 15)
                                    ? Text(
                                        "${profile.occupation.substring(0, 15)}..",
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : Text(
                                        profile.occupation,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ],
                            ),
                            Column(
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
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'City',
                                  style: TextStyle(fontSize: 12),
                                ),
                                (profile.city.length >= 12)
                                    ? Text(
                                        "${profile.city.substring(0, 12)}..",
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                    : Text(
                                        profile.city,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Views',
                                  style: TextStyle(fontSize: 12),
                                ),
                                Text(
                                  profile.viewCount.toString(),
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        profile.isverified == false
                            ? Row(
                                children: [
                                  Text(
                                    'Your profile will be shown to users only after \n approval by the administrator.',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.bgColor,
                                    ),
                                  ),
                                ],
                              )
                            : const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.check_box, color: Colors.green),
                                    GapWidget(size: -8),
                                    Text(
                                      'Your Profile Approved',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                        // )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openDeleteProfileDialog(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Are you sure ?'),
          content: const Text('Are you sure you want to delete this profile ?'),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                Navigator.pop(context);
                UserRepository.instance.deleteProfile(profile.id);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}
