// base path for assets (svg and png) path
const String basePngPath = 'assets/icons';

// extensions
extension ImageExtension on String {
  // Base paths
  String get png => '$basePngPath/$this.png';
  String get jpg => '$basePngPath/$this.jpg';
}

// assets declarations for ${sections} images
final String bgImage = '3line'.png;
final String bgImageJpg = '3line'.jpg;
