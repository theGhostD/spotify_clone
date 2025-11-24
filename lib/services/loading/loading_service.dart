import 'package:flutter/material.dart';
import 'package:spotify_clone/modules/common/presentation/widgets/src/fullscreen_loader.dart';

class LoadingService {
  static OverlayEntry? _currentLoader;

  static void show(BuildContext context) {
    if (_currentLoader != null) return;

    _currentLoader = OverlayEntry(
      builder: (_) => const FullScreenLoader(),
    );

    Overlay.of(context).insert(_currentLoader!);
  }

  static void hide() {
    _currentLoader?.remove();
    _currentLoader = null;
  }
}


