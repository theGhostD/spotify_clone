import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_clone/config/constants/constants.dart'
    show AppAssets, AppString;
import 'package:spotify_clone/config/routes/routes.dart';
import 'package:spotify_clone/config/themes/themes.dart' show AppTextStyles;
import 'package:spotify_clone/modules/common/presentation/models/models.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
import 'package:spotify_clone/services/auth/auth_services.dart';

part 'welcome_screen_view_model.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  // late final _viewModel = _WelcomeViewModel(context);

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
                    label: AppString.action.signUp,
                    iscolored: true,
                    onPressed: () =>
                        Navigator.of(context).pushNamed(AppRoutes.createName),
                  ),
                  SizedBox(height: 12),
                  MyButton(
                    label: AppString.action.contiueWithGoogle,
                    iscolored: false,
                    onPressed: () async {
                      final credential = await AuthServices.signIn();

                      if (credential != null && context.mounted) {
                      
                        Navigator.of(context).pushNamed(AppRoutes.createName);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Login Successful')),
                        );
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Login Failed')),
                          );
                        }
                      }
                    },
                    assetName: AppAssets.svg.googleIcons,
                  ),

                  SizedBox(height: 12),
                  MyButton(
                    label: AppString.action.contiueWithFacebook,
                    iscolored: false,
                    onPressed: () {},
                    assetName: AppAssets.svg.facebook,
                  ),
                  SizedBox(height: 12),
                  MyButton(
                    label: AppString.action.contiueWithApple,
                    iscolored: false,
                    onPressed: () {},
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
