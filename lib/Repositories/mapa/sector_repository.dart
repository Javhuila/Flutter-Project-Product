import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/sector_local.dart';

class SectorRepository {
  Isar get _db => DatabaseService.instance.db;

  IsarCollection<SectorLocal> get _collection => _db.sectorLocals;

  // --------------------------------------------------
  // GUARDAR SECTOR
  // --------------------------------------------------

  Future<int> guardar(SectorLocal sector) async {
    return _db.writeTxn(() async {
      return _collection.put(sector);
    });
  }

  // --------------------------------------------------
  // GUARDAR VARIOS SECTORES
  // --------------------------------------------------

  Future<List<int>> guardarTodos(List<SectorLocal> sectores) async {
    return _db.writeTxn(() async {
      return _collection.putAll(sectores);
    });
  }

  // --------------------------------------------------
  // OBTENER SECTOR POR ID LOCAL ISAR
  // --------------------------------------------------

  Future<SectorLocal?> obtenerPorId(int id) async {
    return _collection.get(id);
  }

  // --------------------------------------------------
  // OBTENER SECTOR POR ID EXTERNO
  // --------------------------------------------------

  Future<SectorLocal?> obtenerPorSectorId(String sectorId) async {
    final sectores = await _collection.where().findAll();

    for (final sector in sectores) {
      if (sector.sectorId == sectorId) {
        return sector;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // OBTENER SECTORES DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorAdmin(String adminId) async {
    final sectores = await _collection.where().findAll();

    return sectores.where((sector) => sector.adminId == adminId).toList();
  }

  // --------------------------------------------------
  // OBTENER SECTORES DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorMunicipio(String municipioId) async {
    final sectores = await _collection.where().findAll();

    return sectores
        .where((sector) => sector.municipioId == municipioId)
        .toList();
  }

  // --------------------------------------------------
  // OBTENER SECTORES DE UNA ZONA
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorZona(String zonaId) async {
    final sectores = await _collection.where().findAll();

    return sectores.where((sector) => sector.zonaId == zonaId).toList();
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS DE UNA ZONA
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorZona(String zonaId) async {
    final sectores = await obtenerPorZona(zonaId);

    return sectores.where((sector) => sector.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS DE UN MUNICIPIO
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorMunicipio(
    String municipioId,
  ) async {
    final sectores = await obtenerPorMunicipio(municipioId);

    return sectores.where((sector) => sector.activo).toList();
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorAdmin(String adminId) async {
    final sectores = await obtenerPorAdmin(adminId);

    return sectores.where((sector) => sector.activo).toList();
  }

  // --------------------------------------------------
  // ACTUALIZAR SECTOR
  // --------------------------------------------------

  Future<int> actualizar(SectorLocal sector) async {
    sector.fechaActualizacion = DateTime.now();

    return _db.writeTxn(() async {
      return _collection.put(sector);
    });
  }

  // --------------------------------------------------
  // DESACTIVAR SECTOR
  // --------------------------------------------------

  Future<int> desactivar(int id) async {
    final sector = await obtenerPorId(id);

    if (sector == null) return 0;

    sector.activo = false;
    sector.fechaActualizacion = DateTime.now();

    return actualizar(sector);
  }

  // --------------------------------------------------
  // ACTIVAR SECTOR
  // --------------------------------------------------

  Future<int> activar(int id) async {
    final sector = await obtenerPorId(id);

    if (sector == null) return 0;

    sector.activo = true;
    sector.fechaActualizacion = DateTime.now();

    return actualizar(sector);
  }

  // --------------------------------------------------
  // ELIMINAR SECTOR
  // --------------------------------------------------

  Future<bool> eliminar(int id) async {
    return _db.writeTxn(() async {
      return _collection.delete(id);
    });
  }

  // --------------------------------------------------
  // VERIFICAR NOMBRE DUPLICADO EN ZONA
  // --------------------------------------------------

  Future<bool> existeNombre({
    required String adminId,
    required String zonaId,
    required String nombre,
  }) async {
    final sectores = await obtenerPorZona(zonaId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return sectores.any((sector) {
      return sector.adminId == adminId &&
          sector.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // --------------------------------------------------
  // CONTAR SECTORES POR ZONA
  // --------------------------------------------------

  Future<int> contarPorZona(String zonaId) async {
    final sectores = await obtenerPorZona(zonaId);

    return sectores.length;
  }

  // --------------------------------------------------
  // CONTAR SECTORES ACTIVOS POR ZONA
  // --------------------------------------------------

  Future<int> contarActivosPorZona(String zonaId) async {
    final sectores = await obtenerActivosPorZona(zonaId);

    return sectores.length;
  }

  // --------------------------------------------------
  // CONTAR SECTORES POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarPorMunicipio(String municipioId) async {
    final sectores = await obtenerPorMunicipio(municipioId);

    return sectores.length;
  }
}
