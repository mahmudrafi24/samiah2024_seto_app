// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/Camera.svg
  String get camera => 'assets/icons/Camera.svg';

  /// File path: assets/icons/HousingIcons.svg
  String get housingIcons => 'assets/icons/HousingIcons.svg';

  /// File path: assets/icons/LifeStyleIcons.svg
  String get lifeStyleIcons => 'assets/icons/LifeStyleIcons.svg';

  /// File path: assets/icons/ParentingIcons.svg
  String get parentingIcons => 'assets/icons/ParentingIcons.svg';

  /// File path: assets/icons/SchoolLogo.svg
  String get schoolLogo => 'assets/icons/SchoolLogo.svg';

  /// File path: assets/icons/SocialEventIcons.svg
  String get socialEventIcons => 'assets/icons/SocialEventIcons.svg';

  /// File path: assets/icons/SportFitnessIcons.svg
  String get sportFitnessIcons => 'assets/icons/SportFitnessIcons.svg';

  /// File path: assets/icons/TransportIcons.svg
  String get transportIcons => 'assets/icons/TransportIcons.svg';

  /// File path: assets/icons/TravelIcons.svg
  String get travelIcons => 'assets/icons/TravelIcons.svg';

  /// File path: assets/icons/addPhoto.svg
  String get addPhoto => 'assets/icons/addPhoto.svg';

  /// File path: assets/icons/arrow-left-Icon.svg
  String get arrowLeftIcon => 'assets/icons/arrow-left-Icon.svg';

  /// File path: assets/icons/arrow-right-Icon.svg
  String get arrowRightIcon => 'assets/icons/arrow-right-Icon.svg';

  /// File path: assets/icons/foodDiningIcons.svg
  String get foodDiningIcons => 'assets/icons/foodDiningIcons.svg';

  /// File path: assets/icons/googleLogo.svg
  String get googleLogo => 'assets/icons/googleLogo.svg';

  /// File path: assets/icons/verificationMailLogo.svg
  String get verificationMailLogo => 'assets/icons/verificationMailLogo.svg';

  /// File path: assets/icons/visaLigalIcons.svg
  String get visaLigalIcons => 'assets/icons/visaLigalIcons.svg';

  /// List of all assets
  List<String> get values => [
    camera,
    housingIcons,
    lifeStyleIcons,
    parentingIcons,
    schoolLogo,
    socialEventIcons,
    sportFitnessIcons,
    transportIcons,
    travelIcons,
    addPhoto,
    arrowLeftIcon,
    arrowRightIcon,
    foodDiningIcons,
    googleLogo,
    verificationMailLogo,
    visaLigalIcons,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/authLogo.png
  AssetGenImage get authLogo =>
      const AssetGenImage('assets/images/authLogo.png');

  /// File path: assets/images/onboardImage01.png
  AssetGenImage get onboardImage01 =>
      const AssetGenImage('assets/images/onboardImage01.png');

  /// File path: assets/images/onboardImage02.png
  AssetGenImage get onboardImage02 =>
      const AssetGenImage('assets/images/onboardImage02.png');

  /// File path: assets/images/onboardImage03.png
  AssetGenImage get onboardImage03 =>
      const AssetGenImage('assets/images/onboardImage03.png');

  /// File path: assets/images/splashLogo.png
  AssetGenImage get splashLogo =>
      const AssetGenImage('assets/images/splashLogo.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    authLogo,
    onboardImage01,
    onboardImage02,
    onboardImage03,
    splashLogo,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
