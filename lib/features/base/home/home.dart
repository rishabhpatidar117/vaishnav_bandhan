import 'package:get/get.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/features/base/home/home_slider/image_slider.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';

import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:vaishnav_bandhan/features/base/profile/notifications/notification_page.dart';
import 'package:vaishnav_bandhan/main.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/ads/ad_helper.dart';
import 'package:avatar_glow/avatar_glow.dart';
import 'package:http/http.dart' as http;

import '../../../core/api/urls.dart';
import '../../../core/common/models/user/socail_link_model.dart';
import '../profile/notifications/notification_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NotificationController _notificationController =
      NotificationController.instance;

  SocialLinkModel? socialLinkModel;
  BannerAd? _ad;
  @override
  void initState() {
    if (!kIsWeb) {
      BannerAd(
        adUnitId: AdHelper.homePageAdds,
        request: const AdRequest(),
        size: AdSize.banner,
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            setState(() {
              _ad = ad as BannerAd;
            });
          },
          onAdFailedToLoad: (ad, err) {
            print(err);
            ad.dispose();
          },
        ),
      ).load();
    }
    getSocialLink();
    super.initState();
  }

  Widget _body() {
    return Scaffold(
      appBar: AppBar(
        systemOverlayStyle: SystemUiOverlayStyle(
          //systemNavigationBarDividerColor: AppColors.bgColor,
          systemNavigationBarColor: AppColors.bgColor,
        ),
        automaticallyImplyLeading: false,
        title: const Text('Home'),
        centerTitle: true,
        backgroundColor: AppColors.bgColor,
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NotificationPage()),
              );
            },
            child: SizedBox(
              width: 80,
              child: Obx(
                () => Stack(
                  children: [
                    (_notificationController.count.value == 0)
                        ? const SizedBox.shrink()
                        : Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: EdgeInsets.only(bottom: 18, left: 10),
                              child: AvatarGlow(
                                startDelay: Duration(milliseconds: 1000),
                                glowColor: Colors.white,
                                duration: Duration(milliseconds: 2000),
                                repeat: true,
                                child: Icon(
                                  Icons.notifications,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                    if (_notificationController.count.value == 0)
                      Align(
                        alignment: AlignmentGeometry.center,
                        child: Icon(
                          Icons.notifications,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    if (_notificationController.count.value != 0)
                      Positioned(
                        top: 0,
                        right: 10,
                        child: Badge.count(
                          backgroundColor: Colors.blue,
                          count: _notificationController.count.value,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const GapWidget(),
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 1,
                          child: InkWell(
                            onTap: () {
                              context.go(AppRoute.home_userpage);
                            },
                            child: Container(
                              height: 180,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: const DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage(
                                    "assets/images/Capture.PNG",
                                  ),
                                ),
                                // color: Colors.blue,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                        const GapWidget(size: 0),
                        Flexible(
                          flex: 1,
                          child: InkWell(
                            onTap: () {
                              context.go(AppRoute.home_gotrpage);
                            },
                            child: Container(
                              height: 180,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                image: const DecorationImage(
                                  fit: BoxFit.cover,
                                  image: AssetImage(
                                    "assets/images/vaishnav.jpg",
                                  ),
                                ),
                                // color: Colors.blue,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const GapWidget(),
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Flexible(
                          flex: 1,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              boxShadow: List.from([
                                const BoxShadow(
                                  color: Colors.black,
                                  blurRadius: 5,
                                ),
                              ]),
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                            child: const Center(
                              child: Text(
                                'Bio',
                                style: TextStyle(
                                  //height: 1.5,
                                  fontSize: 27,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const GapWidget(),
                        Flexible(
                          flex: 1,
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              boxShadow: List.from([
                                const BoxShadow(
                                  color: Colors.black,
                                  blurRadius: 5,
                                ),
                              ]),
                              border: Border.all(color: Colors.black),
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white,
                            ),
                            child: const Center(
                              child: Text(
                                'Gotr',
                                style: TextStyle(
                                  //height: 1.5,
                                  fontSize: 27,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const GapWidget(size: 10),
                  const ImageSlider(),
                  const GapWidget(),
                  Padding(
                    padding: const EdgeInsets.only(right: 15.0, top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            _launchUrl(
                              Uri.parse(socialLinkModel!.data.whatappGroup),
                            );
                          },
                          child: Image.asset(
                            "assets/images/whatsapp.png",
                            width: 35,
                            height: 40,
                          ),
                        ),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () {
                            _launchUrl(
                              Uri.parse(socialLinkModel!.data.facebook),
                            );
                          },
                          child: Image.asset(
                            "assets/images/facebook.png",
                            width: 35,
                            height: 40,
                          ),
                        ),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () {
                            _launchUrl(
                              Uri.parse(socialLinkModel!.data.instagram),
                            );
                          },
                          child: Image.asset(
                            "assets/images/instagram.png",
                            width: 35,
                            height: 40,
                          ),
                        ),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () {
                            _launchUrl(
                              Uri.parse(socialLinkModel!.data.telegramGroup),
                            );
                          },
                          child: Image.asset(
                            "assets/images/telegram.png",
                            width: 35,
                            height: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: kIsWeb
                ? const SizedBox()
                : _ad != null
                ? Container(
                    color: Colors.white,
                    height: _ad!.size.height.toDouble(),
                    width: double.infinity,
                    child: AdWidget(ad: _ad!),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(Uri _url) async {
    print("urlr $_url");
    if (!await launchUrl(_url)) {
      throw Exception('Could not launch $_url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) {
        if (didPop) {
          return;
        }
        SystemNavigator.pop();
      },
      child: showUpgrade == false
          ? _body()
          : UpgradeAlert(barrierDismissible: true, child: _body()),
    );
  }

  Future<void> getSocialLink() async {
    var request = http.Request('GET', Uri.parse(Urls.getSocailLink));
    http.StreamedResponse response = await request.send();
    if (response.statusCode == 200) {
      socialLinkModel = socialLinkModelFromJson(
        await response.stream.bytesToString(),
      );
    } else {
      print(response.reasonPhrase);
    }
  }
}
