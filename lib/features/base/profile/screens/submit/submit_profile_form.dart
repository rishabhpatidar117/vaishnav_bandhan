import 'package:cached_network_image/cached_network_image.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/features/base/profile/Widgets/profile_text_field.dart';
import 'package:vaishnav_bandhan/features/base/profile/data/profiles_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/common/widgets/gap.dart';
import '../../../bio/screens/add_sense.dart';

class SubmitProfileForm extends StatefulWidget {
  final bool isFromEditProfile;
  const SubmitProfileForm({super.key, required this.isFromEditProfile});

  @override
  State<SubmitProfileForm> createState() => _SubmitProfileFormState();
}

class _SubmitProfileFormState extends State<SubmitProfileForm> {
  final ProfilesRepository profilesRepository = ProfilesRepository.instance;
  @override
  void initState() {
    if (!widget.isFromEditProfile) profilesRepository.clearControllers();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: profilesRepository.formSumbitKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GapWidget(),
          Center(
            child: Stack(
              children: [
                InkWell(
                  onTap: () {
                    profilesRepository.pickimage();
                  },
                  child: Obx(
                    () => CircleAvatar(
                      radius: 50,
                      backgroundImage:
                          widget.isFromEditProfile &&
                              (profilesRepository.imageUrl.isNotEmpty) &&
                              profilesRepository.isImageSelected.value == false
                          ? CachedNetworkImageProvider(
                              profilesRepository.imageUrl.value,
                            )
                          : (profilesRepository.isImageSelected.isFalse)
                          // ? NetworkImage('${model?.url}') as ImageProvider
                          ? const AssetImage("assets/images/user.jpg")
                                as ImageProvider
                          : FileImage(profilesRepository.selectImage!),
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 0,
                  right: 0,
                  child: Icon(Icons.add, size: 30),
                ),
              ],
            ),
          ),
          const Center(
            child: Text(
              'Upload Image',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const GapWidget(),
          // Text(
          //   'Who do you want to create the account for?',
          //   style: TextStyle(
          //       fontSize: 16,
          //       color: AppColors.black,
          //       fontWeight: FontWeight.bold),
          // ),
          // GapWidget(
          //   size: -10,
          // ),
          // Container(
          //   decoration: BoxDecoration(
          //       border: Border.all(
          //         color: Colors.grey,
          //         width: 2,
          //       ),
          //       borderRadius: BorderRadius.circular(10)),
          //   child: Padding(
          //     padding: const EdgeInsets.all(5),
          //     child: DropdownButtonHideUnderline(
          //       child: Obx(
          //         () => DropdownButton(
          //           hint: Text(
          //             'Select',
          //             style: TextStyle(color: AppColors.black),
          //           ),
          //           dropdownColor: AppColors.white,
          //           style: TextStyle(color: AppColors.black),
          //           value: profilesRepository.selectValue.value,
          //           isExpanded: true,
          //           borderRadius: BorderRadius.circular(10),
          //           items: profilesRepository.selectUser
          //               .map((String value) =>
          //                   DropdownMenuItem(value: value, child: Text(value)))
          //               .toList(),
          //           onChanged: profilesRepository.setSelectValue,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          // GapWidget(),
          Text(
            'Select Gender :',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const GapWidget(size: -10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: DropdownButtonHideUnderline(
                child: Obx(
                  () => DropdownButton(
                    hint: Text(
                      'Select',
                      style: TextStyle(color: AppColors.black),
                    ),
                    dropdownColor: AppColors.white,
                    style: TextStyle(color: AppColors.black),
                    value: profilesRepository.selectGender.value,
                    isExpanded: true,
                    borderRadius: BorderRadius.circular(10),
                    items: profilesRepository.gender
                        .map(
                          (String value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                    onChanged: profilesRepository.setSelectGender,
                  ),
                ),
              ),
            ),
          ),
          const GapWidget(),
          Text(
            'Marrital Status :',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const GapWidget(size: -10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: DropdownButtonHideUnderline(
                child: Obx(
                  () => DropdownButton(
                    hint: Text(
                      'Select',
                      style: TextStyle(color: AppColors.black),
                    ),
                    dropdownColor: AppColors.white,
                    style: TextStyle(color: AppColors.black),
                    value: profilesRepository.selectMaritStatus.value,
                    isExpanded: true,
                    borderRadius: BorderRadius.circular(10),
                    items: profilesRepository.maritStatus
                        .map(
                          (String value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                    onChanged: profilesRepository.setMaritalStatus,
                  ),
                ),
              ),
            ),
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Full Name",
            controller: profilesRepository.namecontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Date of Birth",
            controller: profilesRepository.datecontroller,
            isDisabled: true,
            onTap: () => profilesRepository.selectDate(context),
            prefixIcon: const Icon(Icons.calendar_today),
          ),
          const GapWidget(),
          ProfileTextField(
            title: "height",
            controller: profilesRepository.heightcontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Weight",
            controller: profilesRepository.weightcontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Education",
            controller: profilesRepository.educationcontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Occupation",
            controller: profilesRepository.occupationcontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Income",
            controller: profilesRepository.incomecontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Self Gotr",
            controller: profilesRepository.selfgotrcontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Metarnal Gotr",
            controller: profilesRepository.metarnalgotrcontroller,
          ),
          const GapWidget(),
          Text(
            ' Are you Manglik ?',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const GapWidget(size: -10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 2),
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: DropdownButtonHideUnderline(
                child: Obx(
                  () => DropdownButton(
                    hint: Text(
                      'Select',
                      style: TextStyle(color: AppColors.black),
                    ),
                    dropdownColor: AppColors.white,
                    style: TextStyle(color: AppColors.black),
                    value: profilesRepository.selectMaglikValue.value,
                    isExpanded: true,
                    borderRadius: BorderRadius.circular(10),
                    items: profilesRepository.selectManglik
                        .map(
                          (String value) => DropdownMenuItem(
                            value: value,
                            child: Text(value),
                          ),
                        )
                        .toList(),
                    onChanged: profilesRepository.setManglikValue,
                  ),
                ),
              ),
            ),
          ),
          const GapWidget(),
          ProfileTextField(
            title: "City",
            controller: profilesRepository.addresscontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Father`s name",
            controller: profilesRepository.fathernamecontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Father`s Occupation",
            controller: profilesRepository.fatheroccucontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Mother`s name",
            controller: profilesRepository.mothernamecontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Mother`s Occupation",
            controller: profilesRepository.motheroccucontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Brother",
            controller: profilesRepository.brothercontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Sister",
            controller: profilesRepository.sistercontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Contact No",
            controller: profilesRepository.contactnocontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Email",
            controller: profilesRepository.emailcontroller,
            validate: false,
          ),
          const GapWidget(),
          ProfileTextField(
            title: "Address",
            controller: profilesRepository.secaddresscontroller,
          ),
          const GapWidget(),
          ProfileTextField(
            validate: false,
            title: "About Yourself",
            controller: profilesRepository.aboutcontroller,
          ),
          const GapWidget(),
          Center(
            child: Obx(
              () => ElevatedButton(
                onPressed: profilesRepository.isLoading.value
                    ? null
                    : () async {
                        showCustomDialog();
                        Future.delayed(Duration(seconds: 10), () async {
                          final res = await profilesRepository.uploadProfile(
                            widget.isFromEditProfile,
                          );
                          if (res) {
                            profilesRepository.isLoading.value = false;
                            Navigator.pop(context);
                          } else {
                            profilesRepository.isLoading.value = false;
                            Navigator.pop(context);
                          }
                          profilesRepository.isLoading.value = false;
                        });
                      },
                child: profilesRepository.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Submit'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  showCustomDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return Container(
          color: Colors.transparent,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(color: Colors.white),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(
                        "Please wait...",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      CircularProgressIndicator(),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              AddSense(),
            ],
          ),
        );
      },
    );
  }
}
