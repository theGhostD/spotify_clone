part of 'routes.dart';

Route<dynamic> _onGenerateRoute(RouteSettings settings) {
  return switch (settings.name) {
    AppRoutes.welcomeScreen => MaterialPageRoute(
      builder: (context) => const WelcomeScreen(),
    ),
    AppRoutes.createEmail => MaterialPageRoute(
      builder: (context) => const CreateEmailScreen(),
    ),
    AppRoutes.createPassword => MaterialPageRoute(
      builder: (context) => const CreatePassScreen(),
    ),
    AppRoutes.createName => MaterialPageRoute(
      builder: (context) => const CreateNameScreen(),
    ),
        AppRoutes.artist => MaterialPageRoute(
      builder: (context) => const ArtistScreen(),
    ),
     AppRoutes.home => MaterialPageRoute(
      builder: (context) => const HomeIndex(),
    ),

    _ => MaterialPageRoute(builder: (context) => WelcomeScreen()),
  };
}
