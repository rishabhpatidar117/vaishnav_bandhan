import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/core/utils/routes/my_app_route.dart';
import 'package:vaishnav_bandhan/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'package:vaishnav_bandhan/features/auth/services/login_controller.dart';
import '../../../core/common/widgets/button.dart';
import '../../base/profile/data/profile_data_source.dart';
import 'package:nb_utils/nb_utils.dart';

class GoogleLoginScreen extends StatefulWidget {
  final String? id;
  const GoogleLoginScreen({super.key, this.id});

  @override
  State<GoogleLoginScreen> createState() => _GoogleLoginScreenState();
}

class _GoogleLoginScreenState extends State<GoogleLoginScreen> {
  final LoginController _controller = Get.put(LoginController());

  bool isLoading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final GoogleSignIn googleSignIn = GoogleSignIn.instance;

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
                  mainAxisAlignment: MainAxisAlignment.center,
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

                    MyButton(
                      isLoading: isLoading,
                      text: 'Login with Google',
                      onTap: () async {
                        _googleLogin();

                        // if (r) {
                        //   final ProfileDataSource profileDataSource =
                        //   ProfileDataSourceImpl();
                        //   Future.delayed(
                        //       const Duration(milliseconds: 400), () {
                        //     Get.put(UserRepository(profileDataSource));
                        //
                        //     if (mounted) {
                        //       // ignore: use_build_context_synchronously
                        //       context.go(AppRoute.home);
                        //     }
                        //   });
                        // }
                      },
                    ),

                    //mobile fiel
                    const SizedBox(height: 70),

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

  Future<User> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      final user = await FirebaseAuth.instance.signInWithCredential(credential);
      if (user.user != null) {
        return user.user!;
      } else {
        throw "User Failed to Register";
      }
    } catch (e) {
      throw "User Not Created";
    }
  }
  // Future<User> signInWithGoogle(BuildContext context) async {
  //   final GoogleSignIn googleSignIn = GoogleSignIn();
  //   GoogleSignInAccount? googleSignInAccount = await googleSignIn.signIn();

  //   if (googleSignInAccount != null) {
  //     final GoogleSignInAuthentication googleSignInAuthentication =
  //         await googleSignInAccount.authentication;

  //     final AuthCredential credential = GoogleAuthProvider.credential(
  //       accessToken: googleSignInAuthentication.accessToken,
  //       idToken: googleSignInAuthentication.idToken,
  //     );

  //     final UserCredential authResult = await FirebaseAuth.instance
  //         .signInWithCredential(credential);
  //     final User user = authResult.user!;

  //     assert(!user.isAnonymous);

  //     final User currentUser = FirebaseAuth.instance.currentUser!;
  //     assert(user.uid == currentUser.uid);

  //     try {
  //       AuthCredential emailAuthCredential = EmailAuthProvider.credential(
  //         email: user.email!,
  //         password: "DEFAULT_FIREBASE_PASSWORD",
  //       );
  //       user.linkWithCredential(emailAuthCredential);
  //     } catch (e) {
  //       log(e);
  //     }

  //     await googleSignIn.signOut();

  //     return user;
  //   } else {
  //     // appStore.setLoading(false);
  //     throw "User Not Created";
  //   }
  // }

  void _googleLogin() async {
    setState(() {
      isLoading = true;
    });
    await signInWithGoogle(context)
        .then((googleUser) async {
          String firstName = '';
          String lastName = '';
          if (googleUser.displayName.toString().contains(" ")) {
            if (googleUser.displayName.validate().split(' ').isNotEmpty) {
              firstName = googleUser.displayName.splitBefore(' ');
            }
            if (googleUser.displayName.validate().split(' ').length >= 2) {
              lastName = googleUser.displayName.splitAfter(' ');
            }
          } else {
            firstName = googleUser.displayName.toString();
            lastName = "-";
          }
          print("username $firstName-$lastName");
          // final res = await _controller.verifyOTP("9082948703","$firstName $lastName", googleUser.email.toString());
          // final user = UserAccountModel.fromJson(res!.data);
          // print("resps ${res.data}");
          // await _storage.storeUser(user.toRawJson());
          // await _storage.storeToken(res.data['access_token']);
          setState(() {
            isLoading = false;
          });
          Utils.successMessage("Logged In SuccessFully.");
          final ProfileDataSource profileDataSource = ProfileDataSourceImpl();
          Future.delayed(const Duration(milliseconds: 400), () {
            Get.put(UserRepository(profileDataSource));

            if (mounted) {
              // ignore: use_build_context_synchronously
              context.go(AppRoute.home);
            }
          });
        })
        .catchError((e) {
          setState(() {
            isLoading = false;
          });
        });
  }
}
