import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/zona_local.dart';

class ZonaRepository {
  Isar get _db => DatabaseService.instance.db;

  IsarCollection<ZonaLocal> get _collection => _db.zonaLocals;

  // --------------------------------------------------
  // GUARDAR ZONA
  // --------------------------------------------------

  Future<int> guardar(ZonaLocal zona) async {
    return _db.writeTxn(() async {
      return _collection.put(zona);
    });
  }

  // --------------------------------------------------
  // GUARDAR VARIAS ZONAS
  // --------------------------------------------------

  Future<List<int>> guardarTodos(List<ZonaLocal> zonas) async {
    return _db.writeTxn(() async {
      return _collection.putAll(zonas);
    });
  }

  // --------------------------------------------------
  // OBTENER ZONA POR ID LOCAL ISAR
  // --------------------------------------------------

  Future<ZonaLocal?> obtenerPorId(int id) async {
    return _collection.get(id);
  }

  // --------------------------------------------------
  // OBTENER ZONA POR ID EXTERNO
  // --------------------------------------------------

  Future<ZonaLocal?> obtenerPorZonaId(String zonaId) async {
    final zonas = await _collection.where().findAll();

    for (final zona in zonas) {
      if (zona.zonaId == zonaId) {
        return zona;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // OBTENER ZONAS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerPorAdmin(String adminId) async {
    final zonas = await _collection.where().findAll();

    return zonas.where((zona) => zona.adminId == adminId).toList();
  }

  // --------------------------------------------------
  // OBTENER ZONAS DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerPorMunicipio(String municipioId) async {
    final zonas = await _collection.where().findAll();

    return zonas.where((zona) => zona.municipioId == municipioId).toList();
  }

  // --------------------------------------------------
  // OBTENER ZONAS ACTIVAS DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerActivasPorMunicipio(String municipioId) async {
    final zonas = await obtenerPorMunicipio(municipioId);

    return zonas.where((zona) => zona.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER ZONAS ACTIVAS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerActivasPorAdmin(String adminId) async {
    final zonas = await obtenerPorAdmin(adminId);

    return zonas.where((zona) => zona.activo).toList();
  }

  // --------------------------------------------------
  // ACTUALIZAR ZONA
  // --------------------------------------------------

  Future<int> actualizar(ZonaLocal zona) async {
    zona.fechaActualizacion = DateTime.now();

    return _db.writeTxn(() async {
      return _collection.put(zona);
    });
  }

  // --------------------------------------------------
  // DESACTIVAR ZONA
  // --------------------------------------------------

  Future<int> desactivar(int id) async {
    final zona = await obtenerPorId(id);

    if (zona == null) return 0;

    zona.activo = false;
    zona.fechaActualizacion = DateTime.now();

    return actualizar(zona);
  }

  // --------------------------------------------------
  // ACTIVAR ZONA
  // --------------------------------------------------

  Future<int> activar(int id) async {
    final zona = await obtenerPorId(id);

    if (zona == null) return 0;

    zona.activo = true;
    zona.fechaActualizacion = DateTime.now();

    return actualizar(zona);
  }

  // --------------------------------------------------
  // ELIMINAR ZONA
  // --------------------------------------------------

  Future<bool> eliminar(int id) async {
    return _db.writeTxn(() async {
      return _collection.delete(id);
    });
  }

  // --------------------------------------------------
  // VERIFICAR NOMBRE DUPLICADO EN MUNICIPIO
  // --------------------------------------------------

  Future<bool> existeNombre({
    required String adminId,
    required String municipioId,
    required String nombre,
  }) async {
    final zonas = await obtenerPorMunicipio(municipioId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return zonas.any((zona) {
      return zona.adminId == adminId &&
          zona.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // --------------------------------------------------
  // CONTAR ZONAS POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarPorMunicipio(String municipioId) async {
    final zonas = await obtenerPorMunicipio(municipioId);

    return zonas.length;
  }

  // --------------------------------------------------
  // CONTAR ZONAS ACTIVAS POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarActivasPorMunicipio(String municipioId) async {
    final zonas = await obtenerActivasPorMunicipio(municipioId);

    return zonas.length;
  }
}
