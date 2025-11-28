import 'package:flutter/material.dart';
import 'package:spotify_clone/config/themes/themes.dart';
import 'package:spotify_clone/modules/common/presentation/models/src/recent_track_model.dart';
import 'package:spotify_clone/modules/common/presentation/models/src/view_model.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/widgets.dart';
import 'package:spotify_clone/services/spotify_services/spotify_client_api.dart';

part '../viewModel/homescreen_viewmodel.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  late final _viewModel = HomescreenViewmodel(context);

  @override
  void initState() {
    _viewModel.initialize();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    print(_viewModel.recentTrack);
    return Scaffold(
      body: GradientContainer(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // header or user details screen
                Row(
                  spacing: 8,
                  children: [
                    ClipOval(
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(color: Colors.pink[200]),
                        child: Center(
                          child: Text(
                            'D',
                            style: AppTextStyles.text.mediumBold.copyWith(
                              color: AppColors.textTertiary,
                            ),
                          ),
                        ),
                      ),
                    ),

                    Container(
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'All',
                            style: AppTextStyles.text.xsSemiBold.copyWith(
                              color: AppColors.textTertiary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
