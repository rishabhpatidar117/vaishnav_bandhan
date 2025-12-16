import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:vaishnav_bandhan/core/common/models/user/user_model.dart';
import 'package:vaishnav_bandhan/storage/user/hivestorage.dart';
import 'package:flutter/material.dart';

import '../../app/notification/app_notification.dart';

class AppLevelProvider extends ChangeNotifier {
  final BuildContext context;
  AppLevelProvider(this.context);

  final AppNotification _notification = AppNotification();

  bool initAppNotificationsDone = false;
  String? _currentUser = "";
  UserStoredModel? _user;
  List<UserModel>? _profiles;

  get singleUser => _user;
  String? get currentUser => _currentUser;
  List<UserModel>? get profiles => _profiles;

  changeProfiles(List<UserModel>? profiles) {
    _profiles = profiles;
  }

  //  Functions
  changeUser(UserStoredModel? user) {
    _user = user;
    _currentUser = user?.mobile ?? "";
  }

  void initAppNotifications() async {
    if (initAppNotificationsDone == true) {
      NotificationSettings settings = await FirebaseMessaging.instance
          .requestPermission(alert: true, badge: true, sound: true);
      final res =
          settings.authorizationStatus == AuthorizationStatus.authorized;
      if (res == false) {
        initAppNotificationsDone = false;
      }
    }

    if (initAppNotificationsDone == true) {
      return;
    }
    //  FirebaseMessaging
    _notification.setListeners();
    _notification.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notificationId = message.data['profile_id'] != null
          ? int.tryParse(message.data['profile_id']) ??
                DateTime.now().millisecondsSinceEpoch
          : DateTime.now().millisecondsSinceEpoch;

      print("📩 Foreground message received: ${message.toMap()}");

      AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: notificationId,
          payload: message.data.map(
            (key, value) => MapEntry(key, value.toString()),
          ),
          // color: Colors.blue,
          channelKey: "high_importance_channel",
          actionType: ActionType.Default,

          // backgroundColor: Colors.white,
          title: message.notification?.title,
          body: message.notification?.body,
        ),
      );
    });
    initAppNotificationsDone = true;

    // _notification.showNotification(title: "DEE", body: "add");

    // await AppNotification().initializeLocalNotifications();
    // await AppNotification().initializeIsolateReceivePort();
  }
}
