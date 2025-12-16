// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:vaishnav_bandhan/core/common/models/user/user_model.dart';
import 'package:vaishnav_bandhan/features/auth/login/login.dart';
import 'package:vaishnav_bandhan/features/base/base_screen.dart';
import 'package:vaishnav_bandhan/features/base/bio/screens/user.dart';
import 'package:vaishnav_bandhan/features/base/home/gotr/gotr.dart';
import 'package:vaishnav_bandhan/features/base/home/gotr/sub_gotr.dart';
import 'package:vaishnav_bandhan/features/base/home/home.dart';
import 'package:vaishnav_bandhan/features/base/profile/notifications/notification_page.dart';
import 'package:vaishnav_bandhan/features/base/profile/screens/edit_profile.dart';
import 'package:vaishnav_bandhan/features/base/profile/screens/manage_profile.dart';
import 'package:vaishnav_bandhan/features/base/profile/screens/submit_profile.dart';
import 'package:vaishnav_bandhan/features/image_viewer/view_image.dart';
import 'package:vaishnav_bandhan/features/splash/splash.dart';
import 'package:vaishnav_bandhan/features/user_details/screen/deep_link.dart';

class AppRoute {
  AppRoute._();

  static const String initialPage = "/";
  static const String loginPage = "/loginPage";

  static const String home = "/home";
  static const String home_userpage = "/home/userPage";
  static const String notification_page = "/home/notificationPage";
  static const String home_gotrpage = "/home/gotrPage";
  static const String home_gotrpage_subgotr = '/home/gotrPage/subgotr';
  static const String home_submitprofile = '/home/SubmitProfile';
  static const String home_manageprofile = '/home/manageProfile';
  static const String home_userpage_redirect = '/redirect';
  static const String viewImagePage = '/viewImage';
  static const String editprofile = '/editProfile';

  //
  //
  //
  //
  //

  static GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: "/bandhan/:id",
        builder: (BuildContext context, GoRouterState state) {
          print("found Id : ${state.pathParameters["id"].toString()}");
          // // if (state.uri.queryParameters.containsKey("id")) {
          //   print("COntains Id : ${state.uri.queryParameters["id"]}");
          //   return SplashScreen(id: state.uri.queryParameters["id"]);
          // }
          return SplashScreen(id: state.pathParameters["id"].toString());
        },
      ),
      GoRoute(
        path: '/redirect',
        builder: (BuildContext context, GoRouterState state) {
          return DeepLinkPage(userId: state.extra.toString());
        },
      ),
      GoRoute(
        path: initialPage,
        builder: (BuildContext context, GoRouterState state) {
          if (state.uri.queryParameters.containsKey("id")) {
            print("COntains Id : ${state.uri.queryParameters["id"]}");
            return SplashScreen(id: state.uri.queryParameters["id"]);
          }
          return const SplashScreen();
        },
        routes: <RouteBase>[
          GoRoute(
            path: 'loginPage',
            builder: (BuildContext context, GoRouterState state) {
              if (state.uri.queryParameters.containsKey('id')) {
                return LoginScreen(id: state.uri.queryParameters['id']);
              }
              return const LoginScreen();
            },
          ),
          GoRoute(
            path: editprofile,
            builder: (BuildContext context, GoRouterState state) {
              return const EditProfile();
            },
          ),
          GoRoute(
            path: 'home',
            builder: (BuildContext context, GoRouterState state) {
              final isLinked = state.uri.queryParameters.containsKey("id");
              if (isLinked == true) {
                return BaseScreen(id: state.uri.queryParameters["id"]);
              } else {
                return const BaseScreen();
              }
            },
            routes: [
              GoRoute(
                path: 'userPage',
                builder: (BuildContext context, GoRouterState state) {
                  return const UserPage();
                },
                routes: [
                  GoRoute(
                    path: 'redirect',
                    builder: (BuildContext context, GoRouterState state) {
                      return DeepLinkPage(userId: state.extra.toString());
                    },
                  ),
                ],
              ),
              GoRoute(
                path: 'loginPage',
                builder: (BuildContext context, GoRouterState state) {
                  return const LoginScreen();
                },
              ),
              GoRoute(
                path: 'notificationPage',
                builder: (BuildContext context, GoRouterState state) {
                  return const NotificationPage();
                },
              ),
              GoRoute(
                path: 'homePage',
                builder: (BuildContext context, GoRouterState state) {
                  return const HomePage();
                },
              ),
              GoRoute(
                path: 'gotrPage',
                builder: (BuildContext context, GoRouterState state) {
                  return const GotrPage();
                },
                routes: [
                  GoRoute(
                    path: 'subgotr',
                    builder: (BuildContext context, GoRouterState state) {
                      return SubGotr(
                        gotr: (state.extra as Map<String, dynamic>)["1"],
                        type: (state.extra as Map<String, dynamic>)["2"],
                      );
                    },
                  ),
                ],
              ),
              GoRoute(
                path: editprofile,
                builder: (BuildContext context, GoRouterState state) {
                  return const EditProfile();
                },
              ),
              GoRoute(
                path: 'manageProfile',
                builder: (BuildContext context, GoRouterState state) {
                  return const ManageProfile();
                },
                routes: [
                  GoRoute(
                    path: 'SubmitProfile',
                    builder: (BuildContext context, GoRouterState state) {
                      return SubmitProfile(
                        isFromEditProfile: (state.extra == null)
                            ? false
                            : (state.extra as Map<String, dynamic>)['a'],
                        userId: (state.extra == null)
                            ? ''
                            : (state.extra as Map<String, dynamic>)['b'] ?? '',
                      );
                    },
                  ),
                ],
              ),
              GoRoute(
                path: 'SubmitProfile',
                builder: (BuildContext context, GoRouterState state) {
                  return SubmitProfile(
                    isFromEditProfile: (state.extra == null)
                        ? false
                        : (state.extra as Map<String, dynamic>)['a'],
                    userId: (state.extra == null)
                        ? ''
                        : (state.extra as Map<String, dynamic>)['b'] ?? '',
                  );
                },
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: "/viewImage",
        builder: (context, state) => ViewImage(url: '${state.extra}'),
      ),
    ],
  );

  static UserModel? getModel(Object? extra) {
    try {
      if (extra.runtimeType is UserModel || extra is UserModel) {
        return extra as UserModel;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
