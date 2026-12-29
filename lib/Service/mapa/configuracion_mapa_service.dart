import '../../Models/configuracion_mapa_local.dart';
import '../../repositories/mapa/configuracion_mapa_repository.dart';
import '../../repositories/mapa/municipio_repository.dart';

class ConfiguracionMapaService {
  final ConfiguracionMapaRepository _configuracionRepository =
      ConfiguracionMapaRepository();

  final MunicipioRepository _municipioRepository = MunicipioRepository();

  // --------------------------------------------------
  // VALIDAR COORDENADAS
  // --------------------------------------------------

  void _validarCoordenadas({
    required double latitud,
    required double longitud,
  }) {
    if (!latitud.isFinite ||
        !longitud.isFinite ||
        latitud < -90 ||
        latitud > 90 ||
        longitud < -180 ||
        longitud > 180) {
      throw Exception('Las coordenadas del mapa no son válidas.');
    }
  }

  // --------------------------------------------------
  // VALIDAR ZOOM
  // --------------------------------------------------

  void _validarZoom(double zoom) {
    if (!zoom.isFinite || zoom < 3 || zoom > 18) {
      throw Exception('El nivel de zoom debe estar entre 3 y 18.');
    }
  }

  // --------------------------------------------------
  // OBTENER CONFIGURACION
  // --------------------------------------------------

  Future<ConfiguracionMapaLocal?> obtenerConfiguracion(String adminId) async {
    if (adminId.trim().isEmpty) {
      throw Exception('No se encontró el administrador.');
    }

    return _configuracionRepository.obtenerPorAdmin(adminId);
  }

  // --------------------------------------------------
  // CREAR CONFIGURACION INICIAL
  // --------------------------------------------------

  Future<int> crearConfiguracion({
    required String adminId,
    required String pais,
    required String departamento,
    String? municipioPrincipalId,
    double? centroLatitud,
    double? centroLongitud,
    double zoomInicial = 12,
  }) async {
    if (adminId.trim().isEmpty) {
      throw Exception('No se encontró el administrador.');
    }

    if (pais.trim().isEmpty) {
      throw Exception('El país es obligatorio.');
    }

    if (departamento.trim().isEmpty) {
      throw Exception('El departamento es obligatorio.');
    }

    if (await _configuracionRepository.existeConfiguracion(adminId)) {
      throw Exception(
        'Este administrador ya tiene una configuración del mapa.',
      );
    }

    if ((centroLatitud == null) != (centroLongitud == null)) {
      throw Exception(
        'Debes proporcionar ambas coordenadas del centro del mapa.',
      );
    }

    if (centroLatitud != null && centroLongitud != null) {
      _validarCoordenadas(latitud: centroLatitud, longitud: centroLongitud);
    }

    _validarZoom(zoomInicial);

    if (municipioPrincipalId != null) {
      final municipio = await _municipioRepository.obtenerPorMunicipioId(
        municipioPrincipalId,
      );

      if (municipio == null ||
          municipio.adminId != adminId ||
          !municipio.activo) {
        throw Exception('El municipio principal seleccionado no es válido.');
      }
    }

    final configuracion = ConfiguracionMapaLocal()
      ..adminId = adminId
      ..pais = pais.trim()
      ..departamento = departamento.trim()
      ..municipioPrincipalId = municipioPrincipalId
      ..centroLatitud = centroLatitud
      ..centroLongitud = centroLongitud
      ..zoomInicial = zoomInicial
      ..fechaCreacion = DateTime.now()
      ..fechaActualizacion = DateTime.now();

    return _configuracionRepository.guardarConfiguracion(configuracion);
  }

  // --------------------------------------------------
  // ACTUALIZAR CONFIGURACION GENERAL
  // --------------------------------------------------

  Future<int> actualizarConfiguracion({
    required String adminId,
    required String pais,
    required String departamento,
  }) async {
    if (pais.trim().isEmpty) {
      throw Exception('El país es obligatorio.');
    }

    if (departamento.trim().isEmpty) {
      throw Exception('El departamento es obligatorio.');
    }

    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) {
      throw Exception('Primero debes crear la configuración del mapa.');
    }

    configuracion.pais = pais.trim();
    configuracion.departamento = departamento.trim();

    return _configuracionRepository.actualizar(configuracion);
  }

  // --------------------------------------------------
  // CAMBIAR MUNICIPIO PRINCIPAL
  // --------------------------------------------------

  Future<void> cambiarMunicipioPrincipal({
    required String adminId,
    required String municipioId,
  }) async {
    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) {
      throw Exception('Primero debes crear la configuración del mapa.');
    }

    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      municipioId,
    );

    if (municipio == null) {
      throw Exception('El municipio seleccionado no existe.');
    }

    if (municipio.adminId != adminId) {
      throw Exception('El municipio no pertenece a este administrador.');
    }

    if (!municipio.activo) {
      throw Exception('No puedes seleccionar un municipio inactivo.');
    }

    // Actualizar municipio principal.
    await _configuracionRepository.actualizarMunicipioPrincipal(
      adminId: adminId,
      municipioId: municipioId,
    );

    // Actualizar el centro del mapa si existen coordenadas.
    if (municipio.latitud != null && municipio.longitud != null) {
      _validarCoordenadas(
        latitud: municipio.latitud!,
        longitud: municipio.longitud!,
      );

      await _configuracionRepository.actualizarCentro(
        adminId: adminId,
        latitud: municipio.latitud!,
        longitud: municipio.longitud!,
      );
    }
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
    _validarCoordenadas(latitud: latitud, longitud: longitud);

    if (zoom != null) {
      _validarZoom(zoom);
    }

    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) {
      throw Exception('Primero debes crear la configuración del mapa.');
    }

    return _configuracionRepository.actualizarCentro(
      adminId: adminId,
      latitud: latitud,
      longitud: longitud,
      zoom: zoom,
    );
  }

  // --------------------------------------------------
  // ACTUALIZAR ZOOM
  // --------------------------------------------------

  Future<int> actualizarZoom({
    required String adminId,
    required double zoom,
  }) async {
    _validarZoom(zoom);

    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) {
      throw Exception('Primero debes crear la configuración del mapa.');
    }

    return _configuracionRepository.actualizarZoom(
      adminId: adminId,
      zoom: zoom,
    );
  }

  // --------------------------------------------------
  // ELIMINAR CONFIGURACION
  // --------------------------------------------------

  Future<bool> eliminarConfiguracion(String adminId) async {
    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) return false;

    return _configuracionRepository.eliminar(configuracion.id);
  }
}
