import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/barrio_local.dart';

class BarrioRepository {
  Isar get _db => DatabaseService.instance.db;

  IsarCollection<BarrioLocal> get _collection => _db.barrioLocals;

  // --------------------------------------------------
  // GUARDAR BARRIO
  // --------------------------------------------------

  Future<int> guardar(BarrioLocal barrio) async {
    return _db.writeTxn(() async {
      return _collection.put(barrio);
    });
  }

  // --------------------------------------------------
  // GUARDAR VARIOS BARRIOS
  // --------------------------------------------------

  Future<List<int>> guardarTodos(List<BarrioLocal> barrios) async {
    return _db.writeTxn(() async {
      return _collection.putAll(barrios);
    });
  }

  // --------------------------------------------------
  // OBTENER BARRIO POR ID LOCAL ISAR
  // --------------------------------------------------

  Future<BarrioLocal?> obtenerPorId(int id) async {
    return _collection.get(id);
  }

  // --------------------------------------------------
  // OBTENER BARRIO POR ID EXTERNO
  // --------------------------------------------------

  Future<BarrioLocal?> obtenerPorBarrioId(String barrioId) async {
    final barrios = await _collection.where().findAll();

    for (final barrio in barrios) {
      if (barrio.barrioId == barrioId) {
        return barrio;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // OBTENER BARRIOS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerPorAdmin(String adminId) async {
    final barrios = await _collection.where().findAll();

    return barrios.where((barrio) => barrio.adminId == adminId).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerPorMunicipio(String municipioId) async {
    final barrios = await _collection.where().findAll();

    return barrios
        .where((barrio) => barrio.municipioId == municipioId)
        .toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS DE UNA ZONA
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerPorZona(String zonaId) async {
    final barrios = await _collection.where().findAll();

    return barrios.where((barrio) => barrio.zonaId == zonaId).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS DE UN SECTOR
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerPorSector(String sectorId) async {
    final barrios = await _collection.where().findAll();

    return barrios.where((barrio) => barrio.sectorId == sectorId).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS ACTIVOS DE UN SECTOR
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerActivosPorSector(String sectorId) async {
    final barrios = await obtenerPorSector(sectorId);

    return barrios.where((barrio) => barrio.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS ACTIVOS DE UNA ZONA
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerActivosPorZona(String zonaId) async {
    final barrios = await obtenerPorZona(zonaId);

    return barrios.where((barrio) => barrio.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS ACTIVOS DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerActivosPorMunicipio(
    String municipioId,
  ) async {
    final barrios = await obtenerPorMunicipio(municipioId);

    return barrios.where((barrio) => barrio.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER BARRIOS ACTIVOS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<BarrioLocal>> obtenerActivosPorAdmin(String adminId) async {
    final barrios = await obtenerPorAdmin(adminId);

    return barrios.where((barrio) => barrio.activo).toList();
  }

  // --------------------------------------------------
  // ACTUALIZAR BARRIO
  // --------------------------------------------------

  Future<int> actualizar(BarrioLocal barrio) async {
    barrio.fechaActualizacion = DateTime.now();

    return _db.writeTxn(() async {
      return _collection.put(barrio);
    });
  }

  // --------------------------------------------------
  // DESACTIVAR BARRIO
  // --------------------------------------------------

  Future<int> desactivar(int id) async {
    final barrio = await obtenerPorId(id);

    if (barrio == null) return 0;

    barrio.activo = false;
    barrio.fechaActualizacion = DateTime.now();

    return actualizar(barrio);
  }

  // --------------------------------------------------
  // ACTIVAR BARRIO
  // --------------------------------------------------

  Future<int> activar(int id) async {
    final barrio = await obtenerPorId(id);

    if (barrio == null) return 0;

    barrio.activo = true;
    barrio.fechaActualizacion = DateTime.now();

    return actualizar(barrio);
  }

  // --------------------------------------------------
  // ELIMINAR BARRIO
  // --------------------------------------------------

  Future<bool> eliminar(int id) async {
    return _db.writeTxn(() async {
      return _collection.delete(id);
    });
  }

  // --------------------------------------------------
  // VERIFICAR NOMBRE DUPLICADO EN SECTOR
  // --------------------------------------------------

  Future<bool> existeNombre({
    required String adminId,
    required String sectorId,
    required String nombre,
  }) async {
    final barrios = await obtenerPorSector(sectorId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return barrios.any((barrio) {
      return barrio.adminId == adminId &&
          barrio.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // --------------------------------------------------
  // CONTAR BARRIOS POR SECTOR
  // --------------------------------------------------

  Future<int> contarPorSector(String sectorId) async {
    final barrios = await obtenerPorSector(sectorId);

    return barrios.length;
  }

  // --------------------------------------------------
  // CONTAR BARRIOS ACTIVOS POR SECTOR
  // --------------------------------------------------

  Future<int> contarActivosPorSector(String sectorId) async {
    final barrios = await obtenerActivosPorSector(sectorId);

    return barrios.length;
  }

  // --------------------------------------------------
  // CONTAR BARRIOS POR ZONA
  // --------------------------------------------------

  Future<int> contarPorZona(String zonaId) async {
    final barrios = await obtenerPorZona(zonaId);

    return barrios.length;
  }

  // --------------------------------------------------
  // CONTAR BARRIOS POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarPorMunicipio(String municipioId) async {
    final barrios = await obtenerPorMunicipio(municipioId);

    return barrios.length;
  }
}
