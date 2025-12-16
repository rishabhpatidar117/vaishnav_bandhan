// ignore_for_file: prefer_is_empty, use_build_context_synchronously

import 'package:vaishnav_bandhan/core/common/widgets/loader.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/public/controller/public_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'list_part.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});
  static const routename = '/UserPage';

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  @override
  Widget build(BuildContext context) {
    final PublicController publicController = PublicController.instance;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profiles'),
        backgroundColor: AppColors.bgColor,
        actions: [
          Obx(
            () => RefreshLoader(
              onTap: () => publicController.refreshPage(),
              loading: publicController.isLoading.value,
            ),
          ),
        ],
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 6),
        child: ListViewData(),
      ),
    );
  }
}
