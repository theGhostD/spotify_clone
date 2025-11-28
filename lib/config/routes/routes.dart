import 'package:flutter/material.dart' show MaterialPageRoute, Route, RouteSettings;
import 'package:spotify_clone/modules/auth/presentation/choose_artist/views/artist_screen.dart';
import 'package:spotify_clone/modules/auth/presentation/create_email/views/create_email_screen.dart';
import 'package:spotify_clone/modules/auth/presentation/create_pass/views/create_pass_screen.dart';
import 'package:spotify_clone/modules/auth/presentation/enter_name/views/create_name.dart';
import 'package:spotify_clone/modules/auth/presentation/welcome_screen/views/welcome_screen.dart';
import 'package:spotify_clone/modules/home/presentation/views/home_index.dart';

part 'routes_generator.dart';

abstract class AppRoutes{
  static const welcomeScreen = '/welcome_screen';
  static const createEmail = '/create_email';
  static const createPassword = '/create_password';
  static const createName = '/create_name';
  static const artist = '/artist';
  static const home = '/home';





  static Route<dynamic> onGenerateRoute(RouteSettings settings) => _onGenerateRoute(settings);


}