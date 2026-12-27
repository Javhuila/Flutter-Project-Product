import 'package:flutter_map/flutter_map.dart';
import 'package:path_provider/path_provider.dart';

class MapaCacheService {
  static Future<NetworkTileProvider>? _tileProviderFuture;

  static Future<NetworkTileProvider> obtenerTileProvider() {
    return _tileProviderFuture ??= _crearTileProvider();
  }

  static Future<NetworkTileProvider> _crearTileProvider() async {
    final directorio = await getApplicationSupportDirectory();

    final cache = BuiltInMapCachingProvider.getOrCreateInstance(
      cacheDirectory: '${directorio.path}/mapa_tiles',
      maxCacheSize: 250 * 1024 * 1024, // 250 MB
    );

    return NetworkTileProvider(
      cachingProvider: cache,
      abortObsoleteRequests: true,
    );
  }
}
