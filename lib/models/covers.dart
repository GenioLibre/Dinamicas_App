import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Portadas del menú que haya en `assets/portadas/`, por nombre sin extensión.
abstract final class Covers {
  static const _folder = 'assets/portadas/';
  static const _types = {'png', 'jpg', 'jpeg', 'webp'};

  static Map<String, String> _paths = {};

  /// Llamar una vez antes de abrir la app.
  static Future<void> init() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      _paths = fromAssets(manifest.listAssets());
    } catch (error) {
      debugPrint('Sin portadas: $error');
    }
  }

  /// Ruta de la portada, o null si no la hay.
  static String? of(String name) => _paths[name];

  @visibleForTesting
  static Map<String, String> fromAssets(List<String> assets) => {
    for (final path in assets)
      if (path.startsWith(_folder) &&
          _types.contains(path.split('.').last.toLowerCase()))
        path.substring(_folder.length, path.lastIndexOf('.')).toLowerCase():
            path,
  };
}
