import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sih/firebase_options.dart';
import 'package:sih/src/core/theme/app_theme.dart';
import 'package:sih/src/features/auth/login_screen.dart';
import 'package:sih/src/features/homescreen/dashboard_screen.dart';
import 'package:sih/src/features/homescreen/settings_screen.dart';
import 'package:sih/src/features/profile/create_profile_screen.dart';
import 'package:sih/src/features/profile/profile_setup_screen.dart';
import 'package:sih/src/features/homescreen/splash_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
    // FirebaseFirestore firestore = FirebaseFirestore.instance;

  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SIH Athlete',
      theme: AppTheme.theme(),
      home: SplashScreen(),
    );
  }
}
