import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

import '../app_constant.dart';

@pragma("vm:entry-point")
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('📩 Foreground message  received in backgroudn: ${message.toMap()}');
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: AppConstant.apiKey,
      appId: AppConstant.appId,
      messagingSenderId: AppConstant.messagingSenderId,
      projectId: AppConstant.projectId,
    ),
  );
  final id = message.data['profile_id'] != null
      ? int.tryParse(message.data['profile_id']) ??
            DateTime.now().millisecondsSinceEpoch
      : DateTime.now().millisecondsSinceEpoch;

  AwesomeNotifications().createNotification(
    content: NotificationContent(
      id: id,

      // color: Colors.blue,
      channelKey: "high_importance_channel",
      payload: message.data.map(
        (key, value) => MapEntry(key, value.toString()),
      ),
      actionType: ActionType.Default,
      // backgroundColor: Colors.white,
      title: message.notification?.title,
      body: message.notification?.body,
    ),
  );
}

// @pragma("vm:entry-point")
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print('📩 Foreground message  received in backgroudn: ${message.toMap()}');
//   // await Firebase.initializeApp(
//   //   options: const FirebaseOptions(
//   //     apiKey: AppConstant.apiKey,
//   //     appId: AppConstant.appId,
//   //     messagingSenderId: AppConstant.messagingSenderId,
//   //     projectId: AppConstant.projectId,
//   //   ),
//   // );
//   final id = message.data['profile_id'] != null
//       ? int.tryParse(message.data['profile_id']) ??
//             DateTime.now().millisecondsSinceEpoch
//       : DateTime.now().millisecondsSinceEpoch;

//   AwesomeNotifications().createNotification(
//     content: NotificationContent(
//       id: id,

//       // color: Colors.blue,
//       channelKey: "high_importance_channel",
//       actionType: ActionType.Default,

//       // backgroundColor: Colors.white,
//       title: message.notification?.title,
//       body: message.notification?.body,
//     ),
//   );
// }

// Request FCM token to Firebase
// Future<String> getFirebaseMessagingToken() async {
//   String firebaseAppToken = '';
//   if (await AwesomeNotificationsFcm().isFirebaseAvailable) {
//     try {
//       firebaseAppToken = await AwesomeNotificationsFcm()
//           .requestFirebaseAppToken();
//     } catch (exception) {
//       debugPrint('$exception');
//     }
//   } else {
//     debugPrint('Firebase is not available on this project');
//   }
//   return firebaseAppToken;
// }
