import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/common/widgets/profile_item/send_request_button.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/public/controller/single_profile_controller.dart';
import 'package:vaishnav_bandhan/features/user_details/widget/profile_data_page.dart';
import 'package:screen_capture_restrictions/screen_capture_restrictions.dart';

import '../../../core/ads/ad_helper.dart';

class InfoPage extends StatefulWidget {
  final ProfileModel profile;
  final SingleProfileController controller;

  const InfoPage({super.key, required this.profile, required this.controller});

  static const routeName = '/infopage:id';
  static const String infoRouteName = '/home/userPage/infoPage';

  static const String homeNavBarPage = '/home/infoPage';
  static const String manageProfile = '/home/manageProfile/infoPage';

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  BannerAd? _moread;

  @override
  void initState() {
    enableScreenshotRestrict();
    if (!kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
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
              ad.dispose();
              _moread?.dispose();
            },
          ),
        ).load();
      });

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
    _moread?.dispose();
    disposeSecureScreen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('More Info', style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.bgColor,
        actions: [
          SendRequestButton(controller: widget.controller),
          const SizedBox(width: 6),
        ],
      ),
      body: ProfileDataPart(
        profile: widget.profile,
        controller: widget.controller,
      ),
    );
  }
}

//---------------------------------------------------------------send Request page --------------------------------------
