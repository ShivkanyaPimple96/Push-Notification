import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:push_notification/firebase_options.dart';
import 'package:push_notification/home_screen.dart';
import 'package:push_notification/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final notificationService = NotificationService();
  await notificationService.initFCM();
  runApp(const PushNotification());
}

class PushNotification extends StatelessWidget {
  const PushNotification({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const HomeScreen(title: 'Flutter Demo Home Page'),
    );
  }
}
