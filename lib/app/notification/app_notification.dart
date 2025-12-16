import 'dart:isolate';
import 'dart:ui';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vaishnav_bandhan/core/api/api.dart';
import 'package:vaishnav_bandhan/core/api/urls.dart';
import 'package:vaishnav_bandhan/core/utils/colors.dart';
import 'package:vaishnav_bandhan/data/repository/user_repository.dart';
import 'notification_controller.dart';

class AppNotification {
  static String? notificationIcon;
  static AppNotification get _instance => AppNotification._internal();
  factory AppNotification() => _instance;

  AppNotification._internal();

  final String _channelGroupKey = "aknaysan_group";
  // final String _channelGroupName = "aknaysan group";

  final String _channelKey = "aknaysan_channel";
  final String _downloadChannelKey = "download_pdf_channel";
  final String _downloadChannelName = "download pdf";

  final String _channelName = "aknaysan notifications";
  final String _channelDescription = "Notification channel for aknaysan tests";

  ReceivedAction? initialAction;

  Future<void> initializeLocalNotifications() async {
    await AwesomeNotifications().initialize(
      // 'resource://mipmap/ic_launcher',
      // 'resource://drawable/ic_launcher',
      // 'resource://drawable/ic_stat_notify',
      // 'resource://drawable/ic_notification',
      // 'resource://drawable/ic_launcher',
      null,

      [
        NotificationChannel(
          channelKey: _channelKey,
          channelName: _channelName,
          channelDescription: _channelDescription,
          channelGroupKey: _channelGroupKey,
          channelShowBadge: true,
          playSound: true,
          onlyAlertOnce: true,
          groupAlertBehavior: GroupAlertBehavior.Children,
          importance: NotificationImportance.High,
          defaultPrivacy: NotificationPrivacy.Private,
        ),

        NotificationChannel(
          channelKey: _downloadChannelKey,
          channelName: _downloadChannelName,
          icon: notificationIcon,

          channelDescription: 'Shows file download progress',
          importance: NotificationImportance.Max,

          channelShowBadge: true,
          locked: true,
        ),
        NotificationChannel(
          channelKey: "high_importance_channel",
          channelName: "high_importance_channel",
          icon: notificationIcon,
          channelDescription: 'Shows file download progress',
          importance: NotificationImportance.Max,

          channelShowBadge: true,
          locked: true,
        ),
      ],
      debug: true,
    );

    initialAction = await AwesomeNotifications().getInitialNotificationAction(
      removeFromActionEvents: false,
    );
  }

  ReceivePort? receivePort;

  Future<void> initializeIsolateReceivePort() async {
    receivePort = ReceivePort('Notification action port in main isolate')
      ..listen(
        (silentData) =>
            NotificationController.onActionReceivedMethod(silentData),
      );

    // This initialization only happens on main isolate
    IsolateNameServer.registerPortWithName(
      receivePort!.sendPort,
      'notification_action_port',
    );
  }

  Future<bool> setListeners() async {
    return AwesomeNotifications().setListeners(
      onActionReceivedMethod: NotificationController.onActionReceivedMethod,
      onNotificationCreatedMethod:
          NotificationController.onNotificationCreatedMethod,
      onNotificationDisplayedMethod:
          NotificationController.onNotificationDisplayedMethod,
      onDismissActionReceivedMethod:
          NotificationController.onDismissActionReceivedMethod,
    );
  }

  Future<bool> isAllowed() async {
    final allowed = await AwesomeNotifications().isNotificationAllowed();
    if (!allowed) {
      await AwesomeNotifications().requestPermissionToSendNotifications();
      return isAllowed();
    }
    return AwesomeNotifications().isNotificationAllowed()..then((isAllowed) {
      if (!isAllowed) {}
    });
  }

  void requestPermission() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      _uploadPermission(true);
    } else {
      _uploadPermission(false);
    }
    isAllowed();
  }

  Future<bool> showNotification({
    required String title,
    required String body,
  }) async {
    final isAllowedOnce = await isAllowed();
    if (isAllowedOnce) {
      final res = AwesomeNotifications().createNotification(
        content: NotificationContent(
          icon: "resource://drawable/ic_stat_app",
          id: 10,

          backgroundColor: AppColors.bgColor,
          color: Colors.transparent,
          channelKey: _channelKey,
          actionType: ActionType.Default,
          title: title,
          body: body,
        ),
      );

      return res;
    } else {
      return false;
    }
  }

  Future<bool> showDownloadStart(int id) async {
    final isAllowedOnce = await isAllowed();
    if (isAllowedOnce) {
      return await AwesomeNotifications().createNotification(
        content: NotificationContent(
          icon: notificationIcon,
          id: id,
          channelKey: _downloadChannelKey,
          title: 'Downloading...',
          body: 'Preparing to download',
          notificationLayout: NotificationLayout.ProgressBar,
          progress: 0,
          locked: true,
          autoDismissible: false,
        ),
      );
    } else {
      return false;
    }
  }

  Future<bool> showDownloadProgress(int id, double progress) async {
    final isAllowedOnce = await isAllowed();
    if (isAllowedOnce) {
      return await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: id,
          icon: notificationIcon,
          channelKey: _downloadChannelKey,
          title: 'Downloading...',
          body: '${progress.toStringAsFixed(2)}%',
          notificationLayout: NotificationLayout.ProgressBar,
          // progress: progress,
          locked: true,
          autoDismissible: false,
        ),
      );
    } else {
      return false;
    }
  }

  Future<void> _listenToTokenRefresh() async {
    final UserRepository userInstance = UserRepository.instance;

    // final info = await getDeviceInfo();
    Api api = Api();
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) async {
      // FirebaseFirestore.instance.collection('device_tokens').doc(info).update({
      //   'token': newToken,
      //   'updatedAt': FieldValue.serverTimestamp(),
      // });

      print("✅ FCM New token: $newToken");
      final res = await api.post(
        "${Urls.baseURL}/user/fcm-token",
        data: {"fcm_token": newToken},
        token: userInstance.token.value,
      );
      if (res.success) {
        UserRepository.instance.getUserDetails();
      }
    });
  }

  Future<bool> showDownloadComplete(
    int id,
    String fileName,
    String filePath,
  ) async {
    final isAllowedOnce = await isAllowed();
    if (isAllowedOnce) {
      return await AwesomeNotifications().createNotification(
        content: NotificationContent(
          icon: notificationIcon,
          id: id,
          channelKey: _downloadChannelKey,
          title: 'Download Complete',
          body: fileName,
          notificationLayout: NotificationLayout.Default,
          payload: {"download_path": filePath},

          locked: false,
          autoDismissible: false,
        ),
      );
    } else {
      return false;
    }
  }

  Future<bool> showDownloadError(int id, String error) async {
    final isAllowedOnce = await isAllowed();
    if (isAllowedOnce) {
      return await AwesomeNotifications().createNotification(
        content: NotificationContent(
          icon: notificationIcon,
          id: id,
          channelKey: _downloadChannelKey,
          title: 'Download Failed',
          body: error,
          notificationLayout: NotificationLayout.Default,

          locked: false,
          autoDismissible: true,
        ),
      );
    } else {
      return false;
    }
  }

  Future<void> _saveTokenToFirestore({bool? permission, String? info}) async {
    final UserRepository userInstance = UserRepository.instance;
    String? token = await FirebaseMessaging.instance.getToken();
    final Api api = Api();
    print("✅ FCM  token: $token");

    if (token != null) {
      try {
        final res = await api.post(
          "${Urls.baseURL}/user/fcm-token",
          data: {"fcm_token": token},
          token: userInstance.token.value,
        );
        if (res.success) {
          userInstance.getUserDetails();
        }
      } catch (e) {
        print(e);
      }
    }

    _listenToTokenRefresh();
  }

  Future<void> _uploadPermission(bool value) async {
    // final info = await getDeviceInfo();
    await _saveTokenToFirestore(permission: value, info: null);
  }

  Future<String> getDeviceInfo() async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

      if (defaultTargetPlatform == TargetPlatform.android) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        // Access other Android-specific properties like androidInfo.androidId, etc.
        return "${androidInfo.model}:${androidInfo.version.release}:${androidInfo.id}";
      } else {
        return "Unknown Device";
      }
    } catch (e) {
      return "Error : $e";
    }
  }

  // @pragma("vm:entry-point")
  // static Future<void> initializeRemoteNotifications({
  //   required bool debug,
  // }) async {
  //   await Firebase.initializeApp();
  //   await AwesomeNotificationsFcm().initialize(
  //     onFcmSilentDataHandle: NotificationController.mySilentDataHandle,
  //     onFcmTokenHandle: NotificationController.myFcmTokenHandle,
  //     onNativeTokenHandle: NotificationController.myNativeTokenHandle,
  //     // This license key is necessary only to remove the watermark for
  //     // push notifications in release mode. To know more about it, please
  //     // visit http://awesome-notifications.carda.me#prices
  //     // licenseKey: null,
  //     debug: debug,
  //   );
  // }
}
