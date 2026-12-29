import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../Models/cliente_mapa_local.dart';
import '../../Repositories/mapa/cliente_mapa_repository.dart';

class MapaService {
  MapaService({
    ClienteMapaRepository? repository,
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  }) : _repository = repository ?? ClienteMapaRepository(),
       _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? FirebaseAuth.instance;

  final ClienteMapaRepository _repository;
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  // ============================================================
  // OBTENER ADMIN ID
  // ============================================================

  Future<String?> obtenerAdminId() async {
    final user = _auth.currentUser;

    if (user == null) return null;

    final userDoc = await _firestore.collection('users').doc(user.uid).get();

    final data = userDoc.data();

    if (data != null && data['adminId'] != null) {
      return data['adminId'].toString();
    }

    return user.uid;
  }

  // ============================================================
  // OBTENER CLIENTES LOCALES
  // ============================================================

  Future<List<ClienteMapaLocal>> obtenerClientesLocales(String adminId) async {
    return _repository.obtenerPorAdmin(adminId);
  }

  // ============================================================
  // ACTUALIZAR UBICACIÓN DE CLIENTE
  // ============================================================

  Future<void> actualizarUbicacionCliente({
    required String clienteId,
    required double latitud,
    required double longitud,
  }) async {
    if (clienteId.trim().isEmpty) {
      throw ArgumentError('El ID del cliente no es válido.');
    }

    if (!latitud.isFinite || latitud < -90 || latitud > 90) {
      throw ArgumentError('La latitud no es válida.');
    }

    if (!longitud.isFinite || longitud < -180 || longitud > 180) {
      throw ArgumentError('La longitud no es válida.');
    }

    await _repository.actualizarUbicacion(
      clienteId: clienteId,
      latitud: latitud,
      longitud: longitud,
    );
  }

  // ============================================================
  // SINCRONIZAR CLIENTES FIREBASE -> ISAR
  // ============================================================

  Future<List<ClienteMapaLocal>> sincronizarClientes(String adminId) async {
    try {
      final snapshot = await _firestore
          .collection('clientes')
          .where('adminId', isEqualTo: adminId)
          .get();

      final clientesLocales = await _repository.obtenerPorAdmin(adminId);

      final localesPorClienteId = {
        for (final cliente in clientesLocales) cliente.clienteId: cliente,
      };

      final clientesActualizar = <ClienteMapaLocal>[];

      for (final documento in snapshot.docs) {
        final data = documento.data();

        final clienteExistente = localesPorClienteId[documento.id];

        final cliente = ClienteMapaLocal();

        // Conservar el ID local si el cliente ya existe.
        if (clienteExistente != null) {
          cliente.id = clienteExistente.id;
        }

        cliente.clienteId = documento.id;
        cliente.adminId = adminId;

        cliente.nombreCompleto = (data['nombreCompleto'] ?? '').toString();

        cliente.nombre = data['nombre']?.toString();
        cliente.apellido = data['apellido']?.toString();
        cliente.telefono = data['telefono']?.toString();
        cliente.direccion = data['direccion']?.toString();
        cliente.barrio = data['barrio']?.toString();
        cliente.municipioId = data['municipioId']?.toString();
        cliente.zonaId = data['zonaId']?.toString();
        cliente.sectorId = data['sectorId']?.toString();
        cliente.barrioId = data['barrioId']?.toString();

        // Conservar ubicaciones locales pendientes.
        if (clienteExistente != null && clienteExistente.pendienteSincronizar) {
          cliente.latitud = clienteExistente.latitud;
          cliente.longitud = clienteExistente.longitud;
          cliente.codigoMapa = clienteExistente.codigoMapa;
          cliente.actualizadoEn = clienteExistente.actualizadoEn;
          cliente.pendienteSincronizar = true;
        } else {
          // Si Firebase ya contiene coordenadas, utilizarlas.
          cliente.latitud =
              _convertirDouble(data['latitud']) ?? clienteExistente?.latitud;

          cliente.longitud =
              _convertirDouble(data['longitud']) ?? clienteExistente?.longitud;

          cliente.codigoMapa =
              data['codigoMapa']?.toString() ?? clienteExistente?.codigoMapa;

          cliente.actualizadoEn = clienteExistente?.actualizadoEn;

          cliente.pendienteSincronizar = false;
        }

        clientesActualizar.add(cliente);
      }

      await _repository.guardarVarios(clientesActualizar);

      return _repository.obtenerPorAdmin(adminId);
    } catch (e) {
      // Si Firebase falla, devolvemos los clientes locales.
      return _repository.obtenerPorAdmin(adminId);
    }
  }

  // ============================================================
  // CONVERTIR VALORES NUMÉRICOS
  // ============================================================

  double? _convertirDouble(dynamic valor) {
    if (valor == null) return null;

    if (valor is num) {
      return valor.toDouble();
    }

    return double.tryParse(valor.toString());
  }
}
