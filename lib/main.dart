import 'dart:ui';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:upgrader/upgrader.dart';

import 'package:vaishnav_bandhan/app.dart';
import 'package:vaishnav_bandhan/app/app_constant.dart';
import 'package:vaishnav_bandhan/core/provider/app_level_provider.dart';

import 'app/notification/app_notification.dart';
import 'app/notification/notification_functions.dart';
import 'data/repository/storage_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  MobileAds.instance.initialize();

  await Hive.initFlutter();

  await Hive.openBox(userBox);
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: AppConstant.apiKey,
      appId: AppConstant.appId,
      messagingSenderId: AppConstant.messagingSenderId,
      projectId: AppConstant.projectId,
    ),
  );
  // Hive.registerAdapter(UserStoredModelAdapter());

  await AppNotification().initializeLocalNotifications();
  await AppNotification().initializeIsolateReceivePort();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
  // await AppNotification.initializeRemoteNotifications(debug: true);
  if (showUpgrade) {
    await Upgrader.clearSavedSettings();
  }

  runApp(
    ChangeNotifierProvider(
      create: (context) => AppLevelProvider(context),
      child: const MyApp(),
    ),
  );
}

// final bool showUpgrade = kDebugMode == false ;
final bool showUpgrade = false;
