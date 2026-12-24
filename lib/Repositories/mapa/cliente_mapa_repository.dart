import 'package:isar_community/isar.dart';

import '../../Core/database/database_service.dart';
import '../../Models/cliente_mapa_local.dart';

class ClienteMapaRepository {
  ClienteMapaRepository();

  Isar get _db => DatabaseService.instance.db;

  IsarCollection<ClienteMapaLocal> get _collection => _db.clienteMapaLocals;

  // ============================================================
  // GUARDAR CLIENTE
  // ============================================================

  Future<void> guardar(ClienteMapaLocal cliente) async {
    await _db.writeTxn(() async {
      await _collection.put(cliente);
    });
  }

  // ============================================================
  // GUARDAR VARIOS CLIENTES
  // ============================================================

  Future<void> guardarVarios(List<ClienteMapaLocal> clientes) async {
    if (clientes.isEmpty) return;

    await _db.writeTxn(() async {
      await _collection.putAll(clientes);
    });
  }

  // ============================================================
  // OBTENER TODOS LOS CLIENTES DE UN ADMINISTRADOR
  // ============================================================

  Future<List<ClienteMapaLocal>> obtenerPorAdmin(String adminId) async {
    return _collection.filter().adminIdEqualTo(adminId).findAll();
  }

  // ============================================================
  // OBTENER CLIENTE POR ID DE FIREBASE
  // ============================================================

  Future<ClienteMapaLocal?> obtenerPorClienteId(String clienteId) async {
    return _collection.filter().clienteIdEqualTo(clienteId).findFirst();
  }

  // ============================================================
  // OBTENER CLIENTES CON UBICACIÓN
  // ============================================================

  Future<List<ClienteMapaLocal>> obtenerConUbicacion(String adminId) async {
    final clientes = await obtenerPorAdmin(adminId);

    return clientes.where((cliente) {
      return cliente.latitud != null && cliente.longitud != null;
    }).toList();
  }

  // ============================================================
  // ACTUALIZAR UBICACIÓN
  // ============================================================

  Future<void> actualizarUbicacion({
    required String clienteId,
    required double latitud,
    required double longitud,
  }) async {
    final cliente = await obtenerPorClienteId(clienteId);

    if (cliente == null) {
      throw Exception('No se encontró el cliente local.');
    }

    if (!latitud.isFinite || latitud < -90 || latitud > 90) {
      throw ArgumentError('La latitud no es válida.');
    }

    if (!longitud.isFinite || longitud < -180 || longitud > 180) {
      throw ArgumentError('La longitud no es válida.');
    }

    cliente.latitud = latitud;
    cliente.longitud = longitud;
    cliente.actualizadoEn = DateTime.now();
    cliente.pendienteSincronizar = true;

    await guardar(cliente);
  }

  // ============================================================
  // OBTENER CLIENTES PENDIENTES DE SINCRONIZACIÓN
  // ============================================================

  Future<List<ClienteMapaLocal>> obtenerPendientesSincronizacion(
    String adminId,
  ) async {
    final clientes = await obtenerPorAdmin(adminId);

    return clientes.where((cliente) {
      return cliente.pendienteSincronizar;
    }).toList();
  }

  // ============================================================
  // MARCAR CLIENTE COMO SINCRONIZADO
  // ============================================================

  Future<void> marcarSincronizado(String clienteId) async {
    final cliente = await obtenerPorClienteId(clienteId);

    if (cliente == null) return;

    cliente.pendienteSincronizar = false;

    await guardar(cliente);
  }

  // ============================================================
  // ELIMINAR CLIENTE LOCAL
  // ============================================================

  Future<void> eliminar(String clienteId) async {
    final cliente = await obtenerPorClienteId(clienteId);

    if (cliente == null) return;

    await _db.writeTxn(() async {
      await _collection.delete(cliente.id);
    });
  }

  // ============================================================
  // ELIMINAR CLIENTES DE UN ADMINISTRADOR
  // ============================================================

  Future<void> eliminarPorAdmin(String adminId) async {
    final clientes = await obtenerPorAdmin(adminId);

    if (clientes.isEmpty) return;

    await _db.writeTxn(() async {
      await _collection.deleteAll(
        clientes.map((cliente) => cliente.id).toList(),
      );
    });
  }

  // ============================================================
  // CONTAR CLIENTES LOCALES DE UN ADMINISTRADOR
  // ============================================================

  Future<int> contarPorAdmin(String adminId) async {
    return _collection.filter().adminIdEqualTo(adminId).count();
  }
}
