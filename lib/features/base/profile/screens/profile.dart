// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/Widgets/icon_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:vaishnav_bandhan/features/base/profile/Widgets/user_plate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/common/models/user/socail_link_model.dart';
import '../../../../core/common/widgets/gap.dart';
import '../../../../core/provider/app_level_provider.dart';
import '../../../../core/utils/colors.dart';
import 'package:http/http.dart' as http;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  SocialLinkModel? socialLinkModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getSocialLink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[600],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.bgColor,
        centerTitle: true,
        surfaceTintColor: Colors.white,
        title: const Text("Your Profile", textAlign: TextAlign.center),
      ),
      body: Column(
        children: [
          const GapWidget(),
          // User YUserPlate
          const YUserPlate(),
          IconListTile(
            onTap: () {
              context.push(AppRoute.editprofile);
            },
            title: "Edit Profile",
            icon: Icons.upcoming,
          ),
          IconListTile(
            onTap: () {
              context.go(AppRoute.home_submitprofile);
            },
            title: "Submit Profile",
            icon: Icons.person,
          ),
          IconListTile(
            onTap: () {
              context.go(AppRoute.home_manageprofile);
            },
            title: "Manage Profile",
            icon: Icons.manage_accounts_outlined,
          ),
          IconListTile(
            title: "Log Out",
            onTap: () {
              logout();
              context.go(AppRoute.loginPage);
            },
            icon: Icons.logout,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15.0, top: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                InkWell(
                  onTap: () {
                    _launchUrl(Uri.parse(socialLinkModel!.data.whatappGroup));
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
                    _launchUrl(Uri.parse(socialLinkModel!.data.facebook));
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
                    _launchUrl(Uri.parse(socialLinkModel!.data.instagram));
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
                    _launchUrl(Uri.parse(socialLinkModel!.data.telegramGroup));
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
    );
  }

  Future<void> _launchUrl(Uri _url) async {
    if (!await launchUrl(_url)) {
      throw Exception('Could not launch $_url');
    }
  }

  void logout() {
    try {
      UserRepository.instance.logout();
      Provider.of<AppLevelProvider>(context, listen: false).changeUser(null);
      context.go(AppRoute.loginPage);
    } catch (e) {
      Utils.toastmessge(e.toString());
    }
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
