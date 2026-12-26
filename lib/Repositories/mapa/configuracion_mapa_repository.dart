import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/configuracion_mapa_local.dart';

class ConfiguracionMapaRepository {
  Isar get _db => DatabaseService.instance.db;

  IsarCollection<ConfiguracionMapaLocal> get _collection =>
      _db.configuracionMapaLocals;

  // --------------------------------------------------
  // OBTENER CONFIGURACION POR ADMINISTRADOR
  // --------------------------------------------------

  Future<ConfiguracionMapaLocal?> obtenerPorAdmin(String adminId) async {
    final configuraciones = await _collection.where().findAll();

    for (final configuracion in configuraciones) {
      if (configuracion.adminId == adminId) {
        return configuracion;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // OBTENER CONFIGURACION POR ID LOCAL ISAR
  // --------------------------------------------------

  Future<ConfiguracionMapaLocal?> obtenerPorId(int id) async {
    return _collection.get(id);
  }

  // --------------------------------------------------
  // GUARDAR O ACTUALIZAR CONFIGURACION
  // --------------------------------------------------

  Future<int> guardarConfiguracion(ConfiguracionMapaLocal configuracion) async {
    return _db.writeTxn(() async {
      final configuracionExistente = await obtenerPorAdmin(
        configuracion.adminId,
      );

      if (configuracionExistente != null) {
        configuracion.id = configuracionExistente.id;
        configuracion.fechaCreacion = configuracionExistente.fechaCreacion;
      } else {
        configuracion.fechaCreacion ??= DateTime.now();
      }

      configuracion.fechaActualizacion = DateTime.now();

      return _collection.put(configuracion);
    });
  }

  // --------------------------------------------------
  // ACTUALIZAR CONFIGURACION
  // --------------------------------------------------

  Future<int> actualizar(ConfiguracionMapaLocal configuracion) async {
    configuracion.fechaActualizacion = DateTime.now();

    return _db.writeTxn(() async {
      return _collection.put(configuracion);
    });
  }

  // --------------------------------------------------
  // ACTUALIZAR MUNICIPIO PRINCIPAL
  // --------------------------------------------------

  Future<int> actualizarMunicipioPrincipal({
    required String adminId,
    required String municipioId,
  }) async {
    return _db.writeTxn(() async {
      final configuracion = await obtenerPorAdmin(adminId);

      if (configuracion == null) return 0;

      configuracion.municipioPrincipalId = municipioId;
      configuracion.fechaActualizacion = DateTime.now();

      return _collection.put(configuracion);
    });
  }

  // --------------------------------------------------
  // ACTUALIZAR CENTRO DEL MAPA
  // --------------------------------------------------

  Future<int> actualizarCentro({
    required String adminId,
    required double latitud,
    required double longitud,
    double? zoom,
  }) async {
    return _db.writeTxn(() async {
      final configuracion = await obtenerPorAdmin(adminId);

      if (configuracion == null) return 0;

      configuracion.centroLatitud = latitud;
      configuracion.centroLongitud = longitud;

      if (zoom != null) {
        configuracion.zoomInicial = zoom;
      }

      configuracion.fechaActualizacion = DateTime.now();

      return _collection.put(configuracion);
    });
  }

  // --------------------------------------------------
  // ACTUALIZAR ZOOM
  // --------------------------------------------------

  Future<int> actualizarZoom({
    required String adminId,
    required double zoom,
  }) async {
    return _db.writeTxn(() async {
      final configuracion = await obtenerPorAdmin(adminId);

      if (configuracion == null) return 0;

      configuracion.zoomInicial = zoom;
      configuracion.fechaActualizacion = DateTime.now();

      return _collection.put(configuracion);
    });
  }

  // --------------------------------------------------
  // ELIMINAR CONFIGURACION
  // --------------------------------------------------

  Future<bool> eliminar(int id) async {
    return _db.writeTxn(() async {
      return _collection.delete(id);
    });
  }

  // --------------------------------------------------
  // VERIFICAR SI EXISTE CONFIGURACION
  // --------------------------------------------------

  Future<bool> existeConfiguracion(String adminId) async {
    return await obtenerPorAdmin(adminId) != null;
  }
}
