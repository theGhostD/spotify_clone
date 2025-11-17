part 'svg_asset.dart';
part 'png_assets.dart';

abstract class AppAssets {
  static final svg = _SvgAssets();
  static final png = _PngAssets();

}