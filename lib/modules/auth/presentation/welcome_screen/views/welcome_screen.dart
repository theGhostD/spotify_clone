import 'dart:async';

// import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/config/constants/constants.dart'
    show AppAssets, AppString;
import 'package:spotify_clone/config/routes/routes.dart';
import 'package:spotify_clone/config/themes/themes.dart' show AppTextStyles;
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
import 'package:spotify_clone/services/auth/auth_services.dart';
import 'package:spotify_clone/services/loading/loading_service.dart';
import 'package:spotify_clone/services/spotify_api.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:app_links/app_links.dart';   
part '../viewModels/spotify_login_view_model.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {

  late final _SpotifyLoginViewModel _spotifyViewModel;
  @override
  void initState() {
    super.initState();
    _spotifyViewModel = _SpotifyLoginViewModel(context); 
      _spotifyViewModel.initSpotifyCallbackListener(); 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              AppAssets.png.spotifyBG,
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.55,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 80,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    AppAssets.svg.spotifyLogo,
                    height: 53,
                    width: 53,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 10),
                  Text(
                    AppString.uiString.millions,
                    style: AppTextStyles.text.xlBold,
                  ),
                  Text(
                    AppString.uiString.free,
                    style: AppTextStyles.text.xlBold,
                  ),

                  SizedBox(height: 22),

                  MyButton(
                    label: AppString.action.loginWithSpotify,
                    iscolored: true,
                       onPressed: _spotifyViewModel.loginWithSpotify,
                  ),
                  SizedBox(height: 12),
                  MyButton(
                    label: AppString.action.contiueWithGoogle,
                    iscolored: false,
                    onPressed: _spotifyViewModel.loginWithGoogle,
                    assetName: AppAssets.svg.googleIcons,
                  ),

                  SizedBox(height: 12),
                  MyButton(
                    label: AppString.action.contiueWithFacebook,
                    iscolored: false,
                    onPressed: () {
                      SpotifyApi.logout();
                    },
                    assetName: AppAssets.svg.facebook,
                  ),
                 
                  SizedBox(height: 12),
                  
                  MyButton(
                    label: AppString.action.contiueWithApple,
                    iscolored: false,
                    onPressed: () {
                     Navigator.of(context).pushNamed(AppRoutes.createPassword);
                    },
                    assetName: AppAssets.svg.appleIcon,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
