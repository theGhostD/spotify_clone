part of '../views/welcome_screen.dart';

class _SpotifyLoginViewModel extends ViewModel {
  _SpotifyLoginViewModel(super.context);

  // Future<void> loginWithSpotify() async {
  //   try {
  //     await SpotifySdk.connectToSpotifyRemote(
  //       clientId: SpotifyAuth.clientId,
  //       redirectUrl: SpotifyAuth.redirectUrl,
  //     );

  //     final token = await SpotifySdk.getAccessToken(
  //       clientId: SpotifyAuth.clientId,
  //       redirectUrl: SpotifyAuth.redirectUrl,
  //     );
  //     print("SPOTIFY TOKEN: $token");

  //     if (!context.mounted) return;

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Spotify Login Successful!"),
  //         backgroundColor: Colors.green,
  //       ),
  //     );

  //     Navigator.of(context).pushNamed(AppRoutes.createName);
  //   } catch (e) {
  //     print(e);
  //     if (!context.mounted) return;
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text("Spotify Login Failed: $e")));
  //   }
  // }

  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;
  bool _isProcessing = false;
  // bool _hasProcessStarted

  Future<void> loginWithGoogle() async {
    final credential = await AuthServices.signInWithGoogle();

    if (credential != null && context.mounted) {
      Navigator.of(context).pushNamed(AppRoutes.createName);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login Successful')));
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Login Failed')));
      }
    }
  }

  void loginWithSpotify() async {
    final url = SpotifyApi.loginUrl;
    final uri = Uri.parse(url);
    LoadingService.show(context);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not open Spotify login")),
        );
      }
    }
  }

void initSpotifyCallbackListener() {

  _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
    if (uri.toString().startsWith('spotifyclone://callback') && !_isProcessing) {
      _isProcessing = true;            
      _handleSpotifyCallback(uri);
    }
  });
}

  Future<void> _handleSpotifyCallback(Uri uri) async {
    final code = uri.queryParameters['code'];
    if (code == null || code.isEmpty) {
      _showSnackBar("Login failed – no code");
      return;
    }

    final success = await SpotifyApi.exchangeCodeForToken(code);
    if (!context.mounted) return;

    if (success) {
      _showSnackBar("Spotify Login Successful! 🎉", background: Colors.green);
     
      // Go to your home screen
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(AppRoutes.artist, (route) => false);
       LoadingService.hide();
    } else {
       LoadingService.hide();
      _showSnackBar("Login failed");
    }
  }

  void _showSnackBar(String message, {Color? background}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: background),
    );
  }


  @override
  void dispose() {
    _linkSubscription?.cancel();
    super.dispose();
  }
}
