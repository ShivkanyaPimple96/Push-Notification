import 'package:firebase_messaging/firebase_messaging.dart';

// Background message handler must be a top-level function
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Background Message received");

  if (message.notification != null) {
    print("Background Notification Title: ${message.notification!.title}");
    print("Background Notification Body: ${message.notification!.body}");
  }

  if (message.data.isNotEmpty) {
    print("Background Message Data: ${message.data}");
  }
}

class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initFCM() async {
    // Request permission for notifications
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print("Notification Permission Status: ${settings.authorizationStatus}");

    // Get FCM token
    final fcmToken = await _firebaseMessaging.getToken();
    print("FCM Token: $fcmToken");

    // Listen to token refresh
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("FCM Token Refreshed: $newToken");
      // TODO: Send this token to your backend server
    });

    // Handle notification when app is opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print("App opened from terminated state");
        _handleMessage(message);
      }
    });

    // Handle notification when app is opened from background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("App opened from background");
      _handleMessage(message);
    });

    // Handle notification when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Foreground Message received");
      _handleMessage(message);

      // TODO: Show local notification here if you want to display
      // notifications while app is in foreground
    });

    // Register background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  // Helper method to handle messages
  void _handleMessage(RemoteMessage message) {
    print("Message ID: ${message.messageId}");

    if (message.notification != null) {
      print("Notification Title: ${message.notification!.title}");
      print("Notification Body: ${message.notification!.body}");
    }

    if (message.data.isNotEmpty) {
      print("Message Data: ${message.data}");
    }

    // TODO: Navigate to specific screen based on message data
    // Example: if (message.data['type'] == 'chat') { navigateToChat(); }
  }
}

// import 'package:firebase_messaging/firebase_messaging.dart';

// class NotificationService {
//   final _firebaseMessaging = FirebaseMessaging.instance;

//   Future<void> initFCM() async {
//     await _firebaseMessaging.requestPermission();
//     final fmcToken = await _firebaseMessaging.getToken();
//     print("FMC Token: $fmcToken");

//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       // Handle the message when the app is opened from a notification
//       print("Massage: ${message.notification?.title}");
//     });

//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       // Handle the message when the app is in the foreground
//       print("Foreground Massage: ${message.notification?.title}");
//     });

//     FirebaseMessaging.onBackgroundMessage((RemoteMessage message) async {
//       // Handle the message when the app is in the background
//       print("Background Massage: ${message.notification?.title}");
//     });
//   }
// }
