import 'package:bite_food_delivery/core/di/di_imports.dart';
import 'package:bite_food_delivery/core/services/firebase/firebase_auth_conn.dart';
import 'package:bite_food_delivery/core/storage/storage_helper.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;

FirebaseMessaging messaging = FirebaseMessaging.instance;

@pragma('vm:entry-point')
Future<void> firebaseBackgroundMessageHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

bool _fcmListenersInitialized = false;

Future<void> _saveTokenToFirestore(
  FirebaseFirestore database,
  String? token,
) async {
  if (token == null) return;
  final user = getCurrentUser();
  if (user == null) return;
  await database
      .collection('UsersDB')
      .doc(user.uid)
      .set({'token': token}, SetOptions(merge: true));
}

Future<void> saveFcmToken({FirebaseFirestore? database}) async {
  try {
    final db = database ?? FirebaseFirestore.instance;
    // ignore: deprecated_member_use
    final tokenFCM = await messaging.getToken();
    await _saveTokenToFirestore(db, tokenFCM);
  } catch (_) {}
}

Future<void> initializeFCM({FirebaseFirestore? database}) async {
  try {
    final db = database ?? FirebaseFirestore.instance;
    await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    // The existing backend stores FCM tokens. The new registration API emits
    // installation IDs; migrate the backend contract before changing this.
    // ignore: deprecated_member_use
    final tokenFCM = await messaging.getToken();
    await _saveTokenToFirestore(db, tokenFCM);
    if (!_fcmListenersInitialized) {
      _fcmListenersInitialized = true;
      // ignore: deprecated_member_use
      messaging.onTokenRefresh.listen((newToken) async {
        await _saveTokenToFirestore(db, newToken);
      });
    }
  } catch (_) {}
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;
    tz.initializeTimeZones();
    const darwin = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/launcher_icon'),
        iOS: darwin,
        macOS: darwin,
      ),
    );
    await FirebaseMessaging.instance.getInitialMessage();
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen((_) {});
  }

  void _handleForegroundMessage(RemoteMessage message) async {
    final areNotificationsEnabled = Di.sl.isRegistered<StorageHelper>()
        ? await Di.sl<StorageHelper>().getNotificationsEnabled()
        : true;
    if (!areNotificationsEnabled) return;

    final notification = message.notification;
    if (notification != null && notification.android != null) {
      showNotification(
        title: notification.title ?? '',
        body: notification.body ?? '',
      );
    }
  }

  Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    await _plugin.show(
      id: title.hashCode,
      title: title,
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'bite_food_delivery_channel',
          'Bite Food Delivery Notifications',
          channelDescription:
              'Channel for Bite Food Delivery app notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}
