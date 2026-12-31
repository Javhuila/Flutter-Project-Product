import '../../Models/zona_local.dart';
import '../../repositories/mapa/zona_repository.dart';
import '../../repositories/mapa/municipio_repository.dart';
import '../../repositories/mapa/sector_repository.dart';

class ZonaService {
  final ZonaRepository _zonaRepository = ZonaRepository();

  final MunicipioRepository _municipioRepository = MunicipioRepository();

  final SectorRepository _sectorRepository = SectorRepository();

  // --------------------------------------------------
  // VALIDAR DATOS
  // --------------------------------------------------

  void _validarDatos(ZonaLocal zona) {
    if (zona.zonaId.trim().isEmpty) {
      throw Exception('El identificador de la zona es obligatorio.');
    }

    if (zona.adminId.trim().isEmpty) {
      throw Exception('No se encontró el administrador de la zona.');
    }

    if (zona.municipioId.trim().isEmpty) {
      throw Exception('Debes seleccionar un municipio.');
    }

    if (zona.nombre.trim().isEmpty) {
      throw Exception('El nombre de la zona es obligatorio.');
    }
  }

  // --------------------------------------------------
  // VALIDAR MUNICIPIO Y ADMINISTRADOR
  // --------------------------------------------------

  Future<void> _validarMunicipio({
    required String municipioId,
    required String adminId,
  }) async {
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
      throw Exception('No puedes administrar zonas de un municipio inactivo.');
    }
  }

  // --------------------------------------------------
  // VALIDAR NOMBRE DUPLICADO
  // --------------------------------------------------

  Future<bool> _nombreDuplicado({
    required String adminId,
    required String municipioId,
    required String nombre,
    String? zonaIdExcluir,
  }) async {
    final zonas = await _zonaRepository.obtenerPorMunicipio(municipioId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return zonas.any((zona) {
      if (zonaIdExcluir != null && zona.zonaId == zonaIdExcluir) {
        return false;
      }

      return zona.adminId == adminId &&
          zona.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // --------------------------------------------------
  // CREAR ZONA
  // --------------------------------------------------

  Future<int> crear(ZonaLocal zona) async {
    _validarDatos(zona);

    final existente = await _zonaRepository.obtenerPorZonaId(zona.zonaId);

    if (existente != null) {
      throw Exception('Esta zona ya se encuentra registrada.');
    }

    await _validarMunicipio(
      municipioId: zona.municipioId,
      adminId: zona.adminId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: zona.adminId,
      municipioId: zona.municipioId,
      nombre: zona.nombre,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe una zona con ese nombre en el municipio seleccionado.',
      );
    }

    return _zonaRepository.guardar(zona);
  }

  // --------------------------------------------------
  // OBTENER ZONA POR ID EXTERNO
  // --------------------------------------------------

  Future<ZonaLocal?> obtenerPorZonaId(String zonaId) async {
    return _zonaRepository.obtenerPorZonaId(zonaId);
  }

  // --------------------------------------------------
  // OBTENER ZONAS POR ADMINISTRADOR
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerPorAdmin(String adminId) async {
    return _zonaRepository.obtenerPorAdmin(adminId);
  }

  // --------------------------------------------------
  // OBTENER ZONAS POR MUNICIPIO
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerPorMunicipio(String municipioId) async {
    return _zonaRepository.obtenerPorMunicipio(municipioId);
  }

  // --------------------------------------------------
  // OBTENER ZONAS ACTIVAS POR MUNICIPIO
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerActivasPorMunicipio(String municipioId) async {
    return _zonaRepository.obtenerActivasPorMunicipio(municipioId);
  }

  // --------------------------------------------------
  // OBTENER ZONAS ACTIVAS POR ADMINISTRADOR
  // --------------------------------------------------

  Future<List<ZonaLocal>> obtenerActivasPorAdmin(String adminId) async {
    return _zonaRepository.obtenerActivasPorAdmin(adminId);
  }

  // --------------------------------------------------
  // ACTUALIZAR ZONA
  // --------------------------------------------------

  Future<int> actualizar(ZonaLocal zona) async {
    _validarDatos(zona);

    final existente = await _zonaRepository.obtenerPorZonaId(zona.zonaId);

    if (existente == null) {
      throw Exception('La zona que intentas actualizar no existe.');
    }

    if (existente.adminId != zona.adminId) {
      throw Exception('No tienes autorización para modificar esta zona.');
    }

    await _validarMunicipio(
      municipioId: zona.municipioId,
      adminId: zona.adminId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: zona.adminId,
      municipioId: zona.municipioId,
      nombre: zona.nombre,
      zonaIdExcluir: zona.zonaId,
    );

    if (duplicado) {
      throw Exception('Ya existe otra zona con ese nombre en el municipio.');
    }

    // Conservar el ID local de Isar.
    zona.id = existente.id;

    return _zonaRepository.actualizar(zona);
  }

  // --------------------------------------------------
  // ACTIVAR ZONA
  // --------------------------------------------------

  Future<int> activar({required String zonaId, required String adminId}) async {
    final zona = await _zonaRepository.obtenerPorZonaId(zonaId);

    if (zona == null) {
      throw Exception('La zona no existe.');
    }

    if (zona.adminId != adminId) {
      throw Exception('No tienes autorización para activar esta zona.');
    }

    await _validarMunicipio(municipioId: zona.municipioId, adminId: adminId);

    if (zona.activo) return zona.id;

    return _zonaRepository.activar(zona.id);
  }

  // --------------------------------------------------
  // DESACTIVAR ZONA
  // --------------------------------------------------

  Future<int> desactivar({
    required String zonaId,
    required String adminId,
  }) async {
    final zona = await _zonaRepository.obtenerPorZonaId(zonaId);

    if (zona == null) {
      throw Exception('La zona no existe.');
    }

    if (zona.adminId != adminId) {
      throw Exception('No tienes autorización para desactivar esta zona.');
    }

    if (!zona.activo) return zona.id;

    return _zonaRepository.desactivar(zona.id);
  }

  // --------------------------------------------------
  // ELIMINAR ZONA
  // --------------------------------------------------

  Future<bool> eliminar({
    required String zonaId,
    required String adminId,
  }) async {
    final zona = await _zonaRepository.obtenerPorZonaId(zonaId);

    if (zona == null) return false;

    if (zona.adminId != adminId) {
      throw Exception('No tienes autorización para eliminar esta zona.');
    }

    // Verificar si tiene sectores asociados.
    final sectores = await _sectorRepository.obtenerPorZona(zonaId);

    if (sectores.isNotEmpty) {
      throw Exception(
        'No puedes eliminar esta zona porque tiene sectores asociados.',
      );
    }

    return _zonaRepository.eliminar(zona.id);
  }

  // --------------------------------------------------
  // CONTAR ZONAS POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarPorMunicipio(String municipioId) async {
    return _zonaRepository.contarPorMunicipio(municipioId);
  }

  // --------------------------------------------------
  // CONTAR ZONAS ACTIVAS POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarActivasPorMunicipio(String municipioId) async {
    return _zonaRepository.contarActivasPorMunicipio(municipioId);
  }
}
