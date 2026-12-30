import '../../Models/municipio_local.dart';
import '../../repositories/mapa/municipio_repository.dart';
import '../../repositories/mapa/configuracion_mapa_repository.dart';
import '../../repositories/mapa/zona_repository.dart';

class MunicipioService {
  final MunicipioRepository _municipioRepository = MunicipioRepository();

  final ConfiguracionMapaRepository _configuracionRepository =
      ConfiguracionMapaRepository();

  final ZonaRepository _zonaRepository = ZonaRepository();

  // --------------------------------------------------
  // VALIDAR DATOS DEL MUNICIPIO
  // --------------------------------------------------

  void _validarDatos(MunicipioLocal municipio) {
    if (municipio.municipioId.trim().isEmpty) {
      throw Exception('El identificador del municipio es obligatorio.');
    }

    if (municipio.adminId.trim().isEmpty) {
      throw Exception('No se encontró el administrador del municipio.');
    }

    if (municipio.nombre.trim().isEmpty) {
      throw Exception('El nombre del municipio es obligatorio.');
    }

    if (municipio.departamento.trim().isEmpty) {
      throw Exception('El departamento es obligatorio.');
    }

    if (municipio.pais.trim().isEmpty) {
      throw Exception('El país es obligatorio.');
    }

    final latitud = municipio.latitud;
    final longitud = municipio.longitud;

    // Las coordenadas deben estar completas o ambas ausentes.
    if ((latitud == null) != (longitud == null)) {
      throw Exception('Debes proporcionar tanto la latitud como la longitud.');
    }

    if (latitud != null && longitud != null) {
      if (!latitud.isFinite ||
          !longitud.isFinite ||
          latitud < -90 ||
          latitud > 90 ||
          longitud < -180 ||
          longitud > 180) {
        throw Exception('Las coordenadas del municipio no son válidas.');
      }
    }
  }

  // --------------------------------------------------
  // VALIDAR NOMBRE DUPLICADO
  // --------------------------------------------------

  Future<bool> _nombreDuplicado({
    required String adminId,
    required String nombre,
    required String departamento,
    String? municipioIdExcluir,
  }) async {
    final municipios = await _municipioRepository.obtenerPorAdmin(adminId);

    final nombreNormalizado = nombre.trim().toLowerCase();
    final departamentoNormalizado = departamento.trim().toLowerCase();

    return municipios.any((municipio) {
      if (municipioIdExcluir != null &&
          municipio.municipioId == municipioIdExcluir) {
        return false;
      }

      return municipio.nombre.trim().toLowerCase() == nombreNormalizado &&
          municipio.departamento.trim().toLowerCase() ==
              departamentoNormalizado;
    });
  }

  // --------------------------------------------------
  // CREAR MUNICIPIO
  // --------------------------------------------------

  Future<int> crear(MunicipioLocal municipio) async {
    _validarDatos(municipio);

    final existente = await _municipioRepository.obtenerPorMunicipioId(
      municipio.municipioId,
    );

    if (existente != null) {
      throw Exception('Este municipio ya se encuentra registrado.');
    }

    final duplicado = await _nombreDuplicado(
      adminId: municipio.adminId,
      nombre: municipio.nombre,
      departamento: municipio.departamento,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe un municipio con ese nombre en el departamento.',
      );
    }

    return _municipioRepository.guardar(municipio);
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIO POR ID EXTERNO
  // --------------------------------------------------

  Future<MunicipioLocal?> obtenerPorMunicipioId(String municipioId) async {
    return _municipioRepository.obtenerPorMunicipioId(municipioId);
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIOS DE UN ADMINISTRADOR
  // --------------------------------------------------

  Future<List<MunicipioLocal>> obtenerPorAdmin(String adminId) async {
    return _municipioRepository.obtenerPorAdmin(adminId);
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIOS ACTIVOS
  // --------------------------------------------------

  Future<List<MunicipioLocal>> obtenerActivos(String adminId) async {
    return _municipioRepository.obtenerActivos(adminId);
  }

  // --------------------------------------------------
  // ACTUALIZAR MUNICIPIO
  // --------------------------------------------------

  Future<int> actualizar(MunicipioLocal municipio) async {
    _validarDatos(municipio);

    final existente = await _municipioRepository.obtenerPorMunicipioId(
      municipio.municipioId,
    );

    if (existente == null) {
      throw Exception('El municipio que intentas actualizar no existe.');
    }

    if (existente.adminId != municipio.adminId) {
      throw Exception('No tienes autorización para modificar este municipio.');
    }

    final duplicado = await _nombreDuplicado(
      adminId: municipio.adminId,
      nombre: municipio.nombre,
      departamento: municipio.departamento,
      municipioIdExcluir: municipio.municipioId,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe otro municipio con ese nombre en el departamento.',
      );
    }

    // Conservamos el ID local de Isar.
    municipio.id = existente.id;

    return _municipioRepository.actualizar(municipio);
  }

  // --------------------------------------------------
  // ACTIVAR MUNICIPIO
  // --------------------------------------------------

  Future<int> activar({
    required String municipioId,
    required String adminId,
  }) async {
    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      municipioId,
    );

    if (municipio == null) {
      throw Exception('El municipio no existe.');
    }

    if (municipio.adminId != adminId) {
      throw Exception('No tienes autorización para activar este municipio.');
    }

    if (municipio.activo) return municipio.id;

    municipio.activo = true;

    return _municipioRepository.actualizar(municipio);
  }

  // --------------------------------------------------
  // DESACTIVAR MUNICIPIO
  // --------------------------------------------------

  Future<int> desactivar({
    required String municipioId,
    required String adminId,
  }) async {
    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      municipioId,
    );

    if (municipio == null) {
      throw Exception('El municipio no existe.');
    }

    if (municipio.adminId != adminId) {
      throw Exception('No tienes autorización para desactivar este municipio.');
    }

    if (!municipio.activo) return municipio.id;

    // No permitir desactivar el municipio principal.
    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion?.municipioPrincipalId == municipioId) {
      throw Exception(
        'No puedes desactivar el municipio principal del mapa. '
        'Selecciona primero otro municipio principal.',
      );
    }

    return _municipioRepository.desactivar(municipio.id);
  }

  // --------------------------------------------------
  // ESTABLECER MUNICIPIO PRINCIPAL
  // --------------------------------------------------

  Future<void> establecerComoPrincipal({
    required String municipioId,
    required String adminId,
  }) async {
    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      municipioId,
    );

    if (municipio == null) {
      throw Exception('El municipio no existe.');
    }

    if (municipio.adminId != adminId) {
      throw Exception(
        'No tienes autorización para seleccionar este municipio.',
      );
    }

    if (!municipio.activo) {
      throw Exception(
        'No puedes establecer como principal un municipio inactivo.',
      );
    }

    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null) {
      throw Exception('Primero debes crear la configuración del mapa.');
    }

    await _configuracionRepository.actualizarMunicipioPrincipal(
      adminId: adminId,
      municipioId: municipioId,
    );

    // Si el municipio tiene coordenadas, actualizamos
    // también el centro inicial del mapa.
    if (municipio.latitud != null && municipio.longitud != null) {
      await _configuracionRepository.actualizarCentro(
        adminId: adminId,
        latitud: municipio.latitud!,
        longitud: municipio.longitud!,
      );
    }
  }

  // --------------------------------------------------
  // OBTENER MUNICIPIO PRINCIPAL
  // --------------------------------------------------

  Future<MunicipioLocal?> obtenerMunicipioPrincipal(String adminId) async {
    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion == null || configuracion.municipioPrincipalId == null) {
      return null;
    }

    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      configuracion.municipioPrincipalId!,
    );

    if (municipio == null ||
        municipio.adminId != adminId ||
        !municipio.activo) {
      return null;
    }

    return municipio;
  }

  // --------------------------------------------------
  // ELIMINAR MUNICIPIO
  // --------------------------------------------------

  Future<bool> eliminar({
    required String municipioId,
    required String adminId,
  }) async {
    final municipio = await _municipioRepository.obtenerPorMunicipioId(
      municipioId,
    );

    if (municipio == null) return false;

    if (municipio.adminId != adminId) {
      throw Exception('No tienes autorización para eliminar este municipio.');
    }

    // Verificar si es el municipio principal.
    final configuracion = await _configuracionRepository.obtenerPorAdmin(
      adminId,
    );

    if (configuracion?.municipioPrincipalId == municipioId) {
      throw Exception('No puedes eliminar el municipio principal del mapa.');
    }

    // Verificar si tiene zonas relacionadas.
    final zonas = await _zonaRepository.obtenerPorMunicipio(municipioId);

    if (zonas.isNotEmpty) {
      throw Exception(
        'No puedes eliminar este municipio porque tiene zonas asociadas.',
      );
    }

    return _municipioRepository.eliminar(municipio.id);
  }

  // --------------------------------------------------
  // CONTAR MUNICIPIOS
  // --------------------------------------------------

  Future<int> contarPorAdmin(String adminId) async {
    return _municipioRepository.contarPorAdmin(adminId);
  }
}
