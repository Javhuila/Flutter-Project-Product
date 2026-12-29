import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../Models/configuracion_mapa_local.dart';
import '../../Service/mapa/configuracion_mapa_service.dart';

/// ------------------------------------------------------------
/// ESTADO DE CONFIGURACIÓN DEL MAPA
/// ------------------------------------------------------------

class ConfiguracionMapaState {
  final ConfiguracionMapaLocal? configuracion;
  final bool cargando;
  final String? error;
  final String? adminId;

  const ConfiguracionMapaState({
    this.configuracion,
    this.cargando = false,
    this.error,
    this.adminId,
  });

  ConfiguracionMapaState copyWith({
    ConfiguracionMapaLocal? configuracion,
    bool? cargando,
    String? error,
    String? adminId,
    bool limpiarConfiguracion = false,
    bool limpiarError = false,
  }) {
    return ConfiguracionMapaState(
      configuracion: limpiarConfiguracion
          ? null
          : configuracion ?? this.configuracion,
      cargando: cargando ?? this.cargando,
      error: limpiarError ? null : error ?? this.error,
      adminId: adminId ?? this.adminId,
    );
  }

  /// Indica si ya existe una configuración.
  bool get tieneConfiguracion => configuracion != null;

  /// Indica si existe un municipio principal.
  bool get tieneMunicipioPrincipal =>
      configuracion?.municipioPrincipalId != null &&
      configuracion!.municipioPrincipalId!.isNotEmpty;

  /// Centro geográfico completo.
  bool get tieneCentroGeografico =>
      configuracion?.centroLatitud != null &&
      configuracion?.centroLongitud != null;
}

/// ------------------------------------------------------------
/// NOTIFIER
/// ------------------------------------------------------------

class ConfiguracionMapaNotifier extends StateNotifier<ConfiguracionMapaState> {
  final ConfiguracionMapaService _service;

  ConfiguracionMapaNotifier(this._service)
    : super(const ConfiguracionMapaState()) {
    cargarConfiguracion();
  }

  /// ----------------------------------------------------------
  /// OBTENER ADMIN ID
  /// ----------------------------------------------------------

  Future<String> _obtenerAdminId() async {
    final usuario = FirebaseAuth.instance.currentUser;

    if (usuario == null) {
      throw Exception('No hay un usuario autenticado.');
    }

    final documento = await FirebaseFirestore.instance
        .collection('users')
        .doc(usuario.uid)
        .get();

    final datos = documento.data();

    final adminId = datos?['adminId']?.toString().trim();

    if (adminId != null && adminId.isNotEmpty) {
      return adminId;
    }

    return usuario.uid;
  }

  /// ----------------------------------------------------------
  /// CARGAR CONFIGURACIÓN
  /// ----------------------------------------------------------

  Future<void> cargarConfiguracion() async {
    state = state.copyWith(cargando: true, limpiarError: true);

    try {
      final adminId = await _obtenerAdminId();

      final configuracion = await _service.obtenerConfiguracion(adminId);

      state = state.copyWith(
        configuracion: configuracion,
        adminId: adminId,
        cargando: false,
        limpiarConfiguracion: configuracion == null,
        limpiarError: true,
      );
    } catch (e) {
      state = state.copyWith(cargando: false, error: e.toString());
    }
  }

  /// ----------------------------------------------------------
  /// RECARGAR CONFIGURACIÓN
  /// ----------------------------------------------------------

  Future<void> recargar() async {
    await cargarConfiguracion();
  }

  /// ----------------------------------------------------------
  /// CREAR CONFIGURACIÓN
  /// ----------------------------------------------------------

  Future<int> crearConfiguracion({
    required String pais,
    required String departamento,
    String? municipioPrincipalId,
    double? centroLatitud,
    double? centroLongitud,
    double zoomInicial = 12,
  }) async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      final id = await _service.crearConfiguracion(
        adminId: adminId,
        pais: pais,
        departamento: departamento,
        municipioPrincipalId: municipioPrincipalId,
        centroLatitud: centroLatitud,
        centroLongitud: centroLongitud,
        zoomInicial: zoomInicial,
      );

      await cargarConfiguracion();

      return id;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// ACTUALIZAR PAÍS Y DEPARTAMENTO
  /// ----------------------------------------------------------

  Future<int> actualizarConfiguracion({
    required String pais,
    required String departamento,
  }) async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      final id = await _service.actualizarConfiguracion(
        adminId: adminId,
        pais: pais,
        departamento: departamento,
      );

      await cargarConfiguracion();

      return id;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// CAMBIAR MUNICIPIO PRINCIPAL
  /// ----------------------------------------------------------

  Future<void> cambiarMunicipioPrincipal(String municipioId) async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      await _service.cambiarMunicipioPrincipal(
        adminId: adminId,
        municipioId: municipioId,
      );

      await cargarConfiguracion();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// ACTUALIZAR CENTRO DEL MAPA
  /// ----------------------------------------------------------

  Future<int> actualizarCentro({
    required double latitud,
    required double longitud,
    double? zoom,
  }) async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      final id = await _service.actualizarCentro(
        adminId: adminId,
        latitud: latitud,
        longitud: longitud,
        zoom: zoom,
      );

      await cargarConfiguracion();

      return id;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// ACTUALIZAR ZOOM
  /// ----------------------------------------------------------

  Future<int> actualizarZoom(double zoom) async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      final id = await _service.actualizarZoom(adminId: adminId, zoom: zoom);

      await cargarConfiguracion();

      return id;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// ELIMINAR CONFIGURACIÓN
  /// ----------------------------------------------------------

  Future<bool> eliminarConfiguracion() async {
    try {
      final adminId = state.adminId ?? await _obtenerAdminId();

      final eliminada = await _service.eliminarConfiguracion(adminId);

      if (eliminada) {
        await cargarConfiguracion();
      }

      return eliminada;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  /// ----------------------------------------------------------
  /// LIMPIAR ERROR
  /// ----------------------------------------------------------

  void limpiarError() {
    state = state.copyWith(limpiarError: true);
  }
}

/// ------------------------------------------------------------
/// PROVIDER
/// ------------------------------------------------------------

final configuracionMapaProvider =
    StateNotifierProvider<ConfiguracionMapaNotifier, ConfiguracionMapaState>((
      ref,
    ) {
      return ConfiguracionMapaNotifier(ConfiguracionMapaService());
    });
