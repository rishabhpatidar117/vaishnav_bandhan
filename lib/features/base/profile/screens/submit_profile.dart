// import 'package:vaishnav_bandhan/features/base/profile/data/profiles_repository.dart';
import 'package:flutter/material.dart';

import 'package:vaishnav_bandhan/core/utils/colors.dart';

import 'submit/submit_profile_form.dart';

class SubmitProfile extends StatefulWidget {
  final bool isFromEditProfile;
  final String? userId;
  const SubmitProfile({super.key, this.isFromEditProfile = false, this.userId});

  static const editProfileRouteName = '/home/manageProfile/SubmitProfile';
  @override
  State<SubmitProfile> createState() => _SubmitProfileState();
}

class _SubmitProfileState extends State<SubmitProfile> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Profile'),
        backgroundColor: AppColors.bgColor,
        // actions: [
        // IconButton(
        //     onPressed: () {
        //       ProfilesRepository.instance.autoFill();
        //     },
        //     icon: const Icon(Icons.upcoming))
        // ],
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: SingleChildScrollView(
          child: SubmitProfileForm(isFromEditProfile: false),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
