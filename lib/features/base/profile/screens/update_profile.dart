import 'package:vaishnav_bandhan/core/common/models/user/profile_model.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:flutter/material.dart';

import 'submit/submit_profile_form.dart';

class UpdateProfile extends StatelessWidget {
  final ProfileModel profileModel;
  const UpdateProfile({super.key, required this.profileModel});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.bgColor,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: SingleChildScrollView(
          child: SubmitProfileForm(isFromEditProfile: true),
        ),
      ),
    );
  }
}
