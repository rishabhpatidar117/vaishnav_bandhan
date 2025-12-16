import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
// import 'package:uni_links/uni_links.dart';

import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/data/repository/storage_repository.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/base/profile/data/profile_data_source.dart';

import '../../core/provider/app_level_provider.dart';

//import '../user_gotr/more_info.dart';

//

//  adb shell am start -a android.intent.action.VIEW -d "https://vaishnavbandhan.in/infopage/gY29QUjk52rt1qpaiyjB"
class SplashScreen extends StatefulWidget {
  final String? id;
  const SplashScreen({super.key, this.id});

  static const routeName = "/";

  @override
  State<SplashScreen> createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppLevelProvider>(
        context,
        listen: false,
      ).initAppNotifications();
      Future.delayed(const Duration(seconds: 2), () {
        _redirect();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.bgColor,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/vabandhan.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  void _redirect() async {
    final ProfileDataSource profileDataSource = ProfileDataSourceImpl();
    final StorageRepository storageRepo = Get.put(StorageRepository());
    final token = await storageRepo.readToken();
    if (token == null || token.isEmpty) {
      if (widget.id != null && widget.id != "" && widget.id != null) {
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) context.go(AppRoute.loginPage, extra: widget.id);
        });
        return;
      } else {
        if (mounted) context.go(AppRoute.loginPage);
        return;
      }
    } else {
      Get.put(UserRepository(profileDataSource));
      if (widget.id != null && widget.id != "" && widget.id != null) {
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            context.go(AppRoute.home_userpage_redirect, extra: widget.id);
          }
        });
        return;
      } else {
        if (mounted) context.go(AppRoute.home);
        return;
      }
    }
  }
}
