import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/municipio_local.dart';

class MunicipioRepository {
  Isar get _db => DatabaseService.instance.db;

  IsarCollection<MunicipioLocal> get _collection => _db.municipioLocals;

  // --------------------------------------------------
  // GUARDAR MUNICIPIO
  // --------------------------------------------------

  Future<int> guardar(MunicipioLocal municipio) async {
    return _db.writeTxn(() async {
      return _collection.put(municipio);
    });
  }

  // --------------------------------------------------
  // GUARDAR VARIOS MUNICIPIOS
  // --------------------------------------------------

  Future<List<int>> guardarTodos(List<MunicipioLocal> municipios) async {
    return _db.writeTxn(() async {
      return _collection.putAll(municipios);
    });
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIO POR ID LOCAL ISAR
  // --------------------------------------------------

  Future<MunicipioLocal?> obtenerPorId(int id) async {
    return _collection.get(id);
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIO POR ID EXTERNO
  // --------------------------------------------------

  Future<MunicipioLocal?> obtenerPorMunicipioId(String municipioId) async {
    final municipios = await _collection.where().findAll();

    for (final municipio in municipios) {
      if (municipio.municipioId == municipioId) {
        return municipio;
      }
    }

    return null;
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIOS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<MunicipioLocal>> obtenerPorAdmin(String adminId) async {
    final municipios = await _collection.where().findAll();

    return municipios
        .where((municipio) => municipio.adminId == adminId)
        .toList();
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIOS ACTIVOS
  // --------------------------------------------------

  Future<List<MunicipioLocal>> obtenerActivos(String adminId) async {
    final municipios = await obtenerPorAdmin(adminId);

    return municipios.where((municipio) => municipio.activo).toList();
  }

  // --------------------------------------------------
  // ACTUALIZAR MUNICIPIO
  // --------------------------------------------------

  Future<int> actualizar(MunicipioLocal municipio) async {
    municipio.fechaActualizacion = DateTime.now();

    return _db.writeTxn(() async {
      return _collection.put(municipio);
    });
  }

  // --------------------------------------------------
  // DESACTIVAR MUNICIPIO
  // --------------------------------------------------

  Future<int> desactivar(int id) async {
    final municipio = await obtenerPorId(id);

    if (municipio == null) return 0;

    municipio.activo = false;
    municipio.fechaActualizacion = DateTime.now();

    return actualizar(municipio);
  }

  // --------------------------------------------------
  // ELIMINAR MUNICIPIO
  // --------------------------------------------------

  Future<bool> eliminar(int id) async {
    return _db.writeTxn(() async {
      return _collection.delete(id);
    });
  }

  // --------------------------------------------------
  // EXISTE MUNICIPIO CON EL MISMO NOMBRE
  // --------------------------------------------------

  Future<bool> existeNombre({
    required String adminId,
    required String nombre,
    String? departamento,
  }) async {
    final municipios = await obtenerPorAdmin(adminId);

    final nombreNormalizado = nombre.trim().toLowerCase();
    final departamentoNormalizado = departamento?.trim().toLowerCase();

    return municipios.any((municipio) {
      final coincideNombre =
          municipio.nombre.trim().toLowerCase() == nombreNormalizado;

      final coincideDepartamento =
          departamentoNormalizado == null ||
          municipio.departamento.trim().toLowerCase() ==
              departamentoNormalizado;

      return coincideNombre && coincideDepartamento;
    });
  }

  // --------------------------------------------------
  // CONTAR MUNICIPIOS
  // --------------------------------------------------

  Future<int> contarPorAdmin(String adminId) async {
    final municipios = await obtenerPorAdmin(adminId);
    return municipios.length;
  }
}
