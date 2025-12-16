import 'package:vaishnav_bandhan/core/ads/ad_helper.dart';
import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/animated_send_icon.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/like_button.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/image_provider.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/widget/about_yourself_widget.dart';
import 'package:vaishnav_bandhan/features/user_details/widget/key_value_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:screen_capture_restrictions/screen_capture_restrictions.dart';

class ProfileDataPart extends StatefulWidget {
  final SingleProfileController controller;

  final ProfileModel profile;
  const ProfileDataPart({
    super.key,
    required this.profile,
    required this.controller,
  });

  @override
  State<ProfileDataPart> createState() => _ProfileDataPartState();
}

class _ProfileDataPartState extends State<ProfileDataPart> {
  BannerAd? _moread;
  @override
  void initState() {
    enableScreenshotRestrict();
    if (!kIsWeb) {
      BannerAd(
        adUnitId: AdHelper.moreInfoAd,
        request: const AdRequest(),
        size: AdSize.banner,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            setState(() {
              _moread = ad as BannerAd;
            });
          },
          onAdFailedToLoad: (ad, err) {
            print(err);
            ad.dispose();
            _moread?.dispose();
          },
        ),
      ).load();

      // Load NativeAd
    }
    super.initState();
  }

  Future enableScreenshotRestrict() async {
    await ScreenCaptureRestrictions.enableSecure();
  }

  Future disposeSecureScreen() async {
    await ScreenCaptureRestrictions.disableSecure();
  }

  @override
  void dispose() {
    disposeSecureScreen();
    _moread?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    String age1 = Utils.calculateAge(profile.dateOfBirth);
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              InkWell(
                onTap: () {
                  context.push(
                    AppRoute.viewImagePage,
                    extra: profile.profileImagePath,
                  );
                },
                child: YImage(
                  width: double.infinity,
                  height: 350,
                  url: profile.profileImagePath,
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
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
                            onTap: () async {
                              await widget.controller.findLikedOrNot();
                              await widget.controller.changeLike();
                              await widget.controller.findLikedOrNot();
                            },
                            isLiked: widget.controller.model.value.liked,
                            loading: widget.controller.isLikeLoading.value,
                          ),
                        ),
                      ),
                      Transform.rotate(
                        angle: 12.2,
                        child: IconButton(
                          iconSize: 28,
                          onPressed: () => Utils.shareProfile(profile, age1),
                          color: Colors.white,
                          icon: const AnimatedSendIcon(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          kIsWeb
              ? const SizedBox()
              : _moread != null
              ? Container(
                  color: Colors.white,
                  height: _moread!.size.height.toDouble(),
                  width: double.infinity,
                  child: AdWidget(ad: _moread!),
                )
              : const SizedBox.shrink(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personal Information :',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.bgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const GapWidget(size: -10),
                KeyValueWidget(title: 'Name:', value: profile.fullName),
                KeyValueWidget(
                  title: 'Date of Birth:',
                  value: Utils.formateDate(profile.dateOfBirth),
                ),
                KeyValueWidget(title: 'Gender:', value: profile.selectGender),
                KeyValueWidget(
                  title: 'Marrital Status:',
                  value: profile.maritalStatus,
                ),
                KeyValueWidget(
                  title: 'Height:',
                  value: '${profile.height} feet',
                  initialValue: profile.height,
                ),
                KeyValueWidget(
                  title: 'Weight:',
                  value: '${profile.weight} Kg',
                  initialValue: profile.weight,
                ),
                KeyValueWidget(
                  title: 'Education:',
                  value: '${profile.education} ',
                ),
                KeyValueWidget(
                  title: 'Occupation:',
                  value: '${profile.occupation} ',
                ),
                KeyValueWidget(title: 'Income:', value: '${profile.income} '),
                KeyValueWidget(
                  title: 'Self Gotra:',
                  value: '${profile.selfGotra} ',
                ),
                KeyValueWidget(
                  title: 'Matarnal Gotra:',
                  value: '${profile.maternalGotra} ',
                ),
                KeyValueWidget(
                  title: 'Manglik:',
                  value: '${profile.manglik ? "Yes" : "No"} ',
                ),
                KeyValueWidget(title: 'City:', value: '${profile.city} '),
                const GapWidget(size: -10),
                Text(
                  'Family details :',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.bgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                KeyValueWidget(
                  title: 'Father Name:',
                  value: '${profile.father} ',
                ),
                KeyValueWidget(
                  title: 'Father Occupation:',
                  value: '${profile.fatherOccupation} ',
                ),
                KeyValueWidget(
                  title: 'Mother Name:',
                  value: '${profile.mother} ',
                ),
                KeyValueWidget(
                  title: 'Mother Occupation:',
                  value: '${profile.motherOccupation} ',
                ),
                KeyValueWidget(title: 'Brother:', value: '${profile.brother} '),
                KeyValueWidget(title: 'Sister:', value: '${profile.sister} '),
                const GapWidget(size: -10),
                Text(
                  'Contact details :',
                  style: TextStyle(
                    fontSize: 20,
                    color: AppColors.bgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const GapWidget(size: -5),
                KeyValueWidget(
                  title: 'Contact Number:',
                  value: '${profile.contactNo} ',
                ),
                KeyValueWidget(title: 'Email Id:', value: '${profile.email} '),
                KeyValueWidget(title: 'Address:', value: '${profile.address} '),
                const GapWidget(),
                AboutYourselfWidget(text: profile.aboutYourself),
                const GapWidget(),
                const GapWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
