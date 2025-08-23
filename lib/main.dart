import 'package:location_finder/firebase_options.dart';
import 'package:location_finder/login/loginScreen.dart';
import 'package:location_finder/login/signin.dart';
import 'package:location_finder/map/googlepam.dart';
import 'package:location_finder/pages/home.dart';
import 'package:location_finder/pages/profile.dart';
import 'package:location_finder/pages/share_location.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:permission_handler/permission_handler.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);

    print('----------------------------');
  } catch (e) {
    print('Error initializing Firebase: $e');
  }

  await Permission.locationWhenInUse.isDenied.then((valueOfPermssion) {
    if (valueOfPermssion) {
      Permission.locationWhenInUse.request();
    }
  });

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1.7.10
    return MaterialApp(
      home: sign(),
      debugShowCheckedModeBanner: false,
    );

  }
}
