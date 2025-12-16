import 'package:awesome_notifications/awesome_notifications.dart';
import '../../core/utils/routes/my_app_route.dart';

class NotificationController {
  @pragma("vm:entry-point")
  static Future<void> onNotificationCreatedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    print("Notification Created ${receivedNotification.title}");
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationDisplayedMethod(
    ReceivedNotification receivedNotification,
  ) async {
    print(
      "Notification Displayed ${receivedNotification.title} ${receivedNotification.body}",
    );
  }

  @pragma("vm:entry-point")
  static Future<void> onDismissActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    print("Notification Dismissed ${receivedAction.title}");
  }

  @pragma("vm:entry-point")
  static Future<void> onActionReceivedMethod(
    ReceivedAction receivedAction,
  ) async {
    final payload = receivedAction.payload;
    if (payload != null && payload["profile_id"] != null) {
      AppRoute.router.go(
        AppRoute.home_userpage_redirect,
        extra: payload["profile_id"],
      );
    }

    // Constant().navigatorKey.currentState?.pushNamed(
    //   NotificationScreen.routeName,

    //   arguments: receivedAction,
    // );
  }

  // @pragma("vm:entry-point")
  // static Future<void> mySilentDataHandle(FcmSilentData silentData) async {
  //   print('"SilentData": ${silentData.toString()}');
  // }

  // /// Use this method to detect when a new fcm token is received
  // @pragma("vm:entry-point")
  // static Future<void> myFcmTokenHandle(String token) async {
  //   debugPrint('FCM Token:"$token"');
  // }

  // /// Use this method to detect when a new native token is received
  // @pragma("vm:entry-point")
  // static Future<void> myNativeTokenHandle(String token) async {
  //   debugPrint('Native Token:"$token"');
  // }
}
