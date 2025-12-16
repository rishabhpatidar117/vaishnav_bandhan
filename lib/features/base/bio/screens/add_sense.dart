//=======================================================================
import 'package:vaishnav_bandhan/core/ads/ad_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AddSense extends StatefulWidget {
  const AddSense({super.key});

  @override
  State<AddSense> createState() => _AddSenseState();
}

class _AddSenseState extends State<AddSense> {
  NativeAd? _userProfileAd;
  @override
  void initState() {
    if (!kIsWeb) {
      NativeAd(
        adUnitId: AdHelper.userPageAd,
        request: const AdRequest(),
        listener: NativeAdListener(
          onAdLoaded: (ad) {
            setState(() {
              _userProfileAd = ad as NativeAd;
            });
          },
          onAdFailedToLoad: (ad, err) {
            print(err);
          },
        ),
        nativeTemplateStyle: NativeTemplateStyle(
          templateType: TemplateType.medium,
        ),
      ).load();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 0,
        minHeight: 0,
        maxWidth: double.infinity,
        maxHeight: 350,
      ),
      child: _userProfileAd != null
          ? AdWidget(ad: _userProfileAd!)
          : const SizedBox(),
    );
  }
}
