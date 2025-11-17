import 'package:flutter/material.dart';
// import 'package:google_sign_in/google_sign_in.dart';
import 'package:spotify_clone/config/routes/routes.dart';
import 'package:spotify_clone/config/themes/themes.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:spotify_clone/services/auth/auth_services.dart';
import 'firebase_options.dart';

void main() async {
   WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
   await AuthServices.initialize();
  runApp( const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.primary,
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.welcomeScreen,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
