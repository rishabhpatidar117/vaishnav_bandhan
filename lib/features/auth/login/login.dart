import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:vaishnav_bandhan/core/common/models/user/user_account_model.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/auth/services/login_controller.dart';
import '../../../core/common/widgets/button.dart';
import '../../../core/common/widgets/textfield.dart';
import '../../../data/repository/storage_repository.dart';
import '../../base/profile/data/profile_data_source.dart';

class LoginScreen extends StatefulWidget {
  final String? id;
  const LoginScreen({super.key, this.id});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final StorageRepository _storage = StorageRepository.instance;
  final LoginController _controller = Get.put(LoginController());
  TextEditingController mobileController = TextEditingController();
  TextEditingController otpController = TextEditingController();

  String? phoneNumber;
  bool isLoading = false;

  @override
  void dispose() {
    mobileController.dispose();
    _controller.dispose();
    super.dispose();
  }

  final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();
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
      child: Container(
        color: AppColors.bgColor,
        child: SafeArea(
          child: Scaffold(
            backgroundColor: AppColors.bgColor,
            body: Form(
              key: _loginFormKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    //Icon
                    const SizedBox(height: 60),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 100,
                          width: 100,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/om2.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Welcome back",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),

                    //mobile field
                    Column(
                      children: [
                        MyTextfield(
                          onChange: _controller.listenToPhone,
                          validator: (value) {
                            if (mobileController.text.length < 10) {
                              return "Enter a valid number";
                            } else {
                              return null;
                            }
                          },
                          controller: mobileController,
                          keyboardType: TextInputType.phone,
                          obsecuretext: false,
                          hinttext: 'Phone Number',
                          trailing: Obx(
                            () => (_controller.isSendable.value)
                                ? (_controller.isLoading.value)
                                      ? Transform.scale(
                                          scale: 0.5,
                                          child:
                                              const CircularProgressIndicator(
                                                strokeWidth: 8,
                                              ),
                                        )
                                      : TextButton(
                                          onPressed: () async {
                                            _controller
                                                .sendOTP(mobileController.text)
                                                .then((c) {
                                                  if (c != null) {
                                                    phoneNumber = c;
                                                  }
                                                });
                                          },
                                          child: Text(
                                            _controller.buttonTxt.value,
                                          ),
                                        )
                                : const SizedBox(),
                          ),
                        ),
                        const SizedBox(height: 25),
                        MyTextfield(
                          validator: (p0) {
                            if (p0 == null || p0.isEmpty || p0.length < 4) {
                              return "Please fill this field";
                            }
                            return null;
                          },
                          controller: otpController,
                          keyboardType: TextInputType.phone,
                          obsecuretext: false,
                          hinttext: 'Enter OTP',
                        ),
                        const SizedBox(height: 35),
                        MyButton(
                          isLoading: isLoading,
                          text: 'Verify OTP',
                          onTap: () async {
                            final r = await login(
                              context,
                              phoneNumber,
                              otpController.text.trim(),
                            );
                            setState(() {
                              isLoading = false;
                            });
                            if (r) {
                              final ProfileDataSource profileDataSource =
                                  ProfileDataSourceImpl();
                              Future.delayed(
                                const Duration(milliseconds: 400),
                                () {
                                  Get.put(UserRepository(profileDataSource));

                                  if (mounted) {
                                    // ignore: use_build_context_synchronously
                                    context.go(AppRoute.home);
                                  }
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // redirect create account
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<bool> login(BuildContext context, String? phone, String? otp) async {
    if (!_loginFormKey.currentState!.validate()) {
      return false;
    }
    if (phone == null ||
        phone.trim().isEmpty ||
        otp == null ||
        otp.trim().isEmpty) {
      Utils.toastmessge("Please fill all the fields");
      return false;
    }
    setState(() {
      isLoading = true;
    });
    final res = await _controller.verifyOTP(phone, otp);
    print("resresres ${res.data}");
    final user = UserAccountModel.fromJson(res.data);
    print(user.toRawJson());
    await _storage.storeUser(user.toRawJson());
    await _storage.storeToken(res.data['access_token']);
    if (res.success) {
      Utils.successMessage("Logged In SuccessFully.");
      return true;
    } else {
      Utils.toastmessge(res.message);
      return false;
    }
  }
}
