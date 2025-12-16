import 'package:get/get.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/common/widgets/gap.dart';
import 'package:flutter/material.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});
  static const routeName = '/edit-profile';
  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final UserRepository _userRepository = UserRepository.instance;

  TextEditingController namecontroller = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  void initState() {
    _initilialize();
    super.initState();
  }

  _initilialize() {
    namecontroller.text = "${_userRepository.userModel.value.user?.name ?? ''}";
    emailController.text =
        "${_userRepository.userModel.value.user?.email ?? ''}";
    phoneController.text = _userRepository.userModel.value.user?.phone ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: const Text('Edit Profile'),
        backgroundColor: AppColors.bgColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GapWidget(size: 20),

              /*
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
          
                Stack(alignment: Alignment.bottomRight, children: [
                  CircleAvatar(
                    radius: 50,
                  ),
                  Icon(
                    Icons.add,
                    size: 30,
                  )
                ]),
              ],
            ),
            \*/
              TextField(
                controller: namecontroller,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  labelText: 'Enter your Name',
                ),
              ),
              const GapWidget(size: 12),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  labelText: 'Enter your Email',
                ),
              ),
              const GapWidget(size: 12),
              TextField(
                controller: phoneController,
                readOnly: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  labelText: 'Enter your Number',
                ),
              ),
              const GapWidget(),
              const GapWidget(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Obx(
                      () => ElevatedButton(
                        onPressed: () async {
                          await _userRepository.updateUserDetails(
                            name: namecontroller.text,
                            email: emailController.text,
                          );
                          if (!mounted) return;
                          Navigator.pop(context);
                        },
                        child: _userRepository.isLoading.value
                            ? const CircularProgressIndicator()
                            : const Text('Update'),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
