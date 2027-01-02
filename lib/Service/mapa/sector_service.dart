import '../../Models/sector_local.dart';
import '../../repositories/mapa/sector_repository.dart';
import '../../repositories/mapa/municipio_repository.dart';
import '../../repositories/mapa/zona_repository.dart';
import '../../repositories/mapa/barrio_repository.dart';

class SectorService {
  final SectorRepository _sectorRepository = SectorRepository();

  final MunicipioRepository _municipioRepository = MunicipioRepository();

  final ZonaRepository _zonaRepository = ZonaRepository();

  final BarrioRepository _barrioRepository = BarrioRepository();

  // --------------------------------------------------
  // VALIDAR DATOS
  // --------------------------------------------------

  void _validarDatos(SectorLocal sector) {
    if (sector.sectorId.trim().isEmpty) {
      throw Exception('El identificador del sector es obligatorio.');
    }

    if (sector.adminId.trim().isEmpty) {
      throw Exception('No se encontró el administrador del sector.');
    }

    if (sector.municipioId.trim().isEmpty) {
      throw Exception('Debes seleccionar un municipio.');
    }

    if (sector.zonaId.trim().isEmpty) {
      throw Exception('Debes seleccionar una zona.');
    }

    if (sector.nombre.trim().isEmpty) {
      throw Exception('El nombre del sector es obligatorio.');
    }
  }

  // --------------------------------------------------
  // VALIDAR RELACIONES GEOGRÁFICAS
  // --------------------------------------------------

  Future<void> _validarRelaciones({
    required String adminId,
    required String municipioId,
    required String zonaId,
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
      throw Exception('El municipio seleccionado está inactivo.');
    }

    final zona = await _zonaRepository.obtenerPorZonaId(zonaId);

    if (zona == null) {
      throw Exception('La zona seleccionada no existe.');
    }

    if (zona.adminId != adminId) {
      throw Exception('La zona no pertenece a este administrador.');
    }

    if (zona.municipioId != municipioId) {
      throw Exception(
        'La zona seleccionada no pertenece al municipio indicado.',
      );
    }

    if (!zona.activo) {
      throw Exception('La zona seleccionada está inactiva.');
    }
  }

  // --------------------------------------------------
  // VALIDAR NOMBRE DUPLICADO
  // --------------------------------------------------

  Future<bool> _nombreDuplicado({
    required String adminId,
    required String zonaId,
    required String nombre,
    String? sectorIdExcluir,
  }) async {
    final sectores = await _sectorRepository.obtenerPorZona(zonaId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return sectores.any((sector) {
      if (sectorIdExcluir != null && sector.sectorId == sectorIdExcluir) {
        return false;
      }

      return sector.adminId == adminId &&
          sector.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // --------------------------------------------------
  // CREAR SECTOR
  // --------------------------------------------------

  Future<int> crear(SectorLocal sector) async {
    _validarDatos(sector);

    final existente = await _sectorRepository.obtenerPorSectorId(
      sector.sectorId,
    );

    if (existente != null) {
      throw Exception('Este sector ya se encuentra registrado.');
    }

    await _validarRelaciones(
      adminId: sector.adminId,
      municipioId: sector.municipioId,
      zonaId: sector.zonaId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: sector.adminId,
      zonaId: sector.zonaId,
      nombre: sector.nombre,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe un sector con ese nombre en la zona seleccionada.',
      );
    }

    return _sectorRepository.guardar(sector);
  }

  // --------------------------------------------------
  // OBTENER SECTOR POR ID EXTERNO
  // --------------------------------------------------

  Future<SectorLocal?> obtenerPorSectorId(String sectorId) async {
    return _sectorRepository.obtenerPorSectorId(sectorId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES POR ADMINISTRADOR
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorAdmin(String adminId) async {
    return _sectorRepository.obtenerPorAdmin(adminId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES POR MUNICIPIO
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorMunicipio(String municipioId) async {
    return _sectorRepository.obtenerPorMunicipio(municipioId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES POR ZONA
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerPorZona(String zonaId) async {
    return _sectorRepository.obtenerPorZona(zonaId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS POR ZONA
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorZona(String zonaId) async {
    return _sectorRepository.obtenerActivosPorZona(zonaId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS POR MUNICIPIO
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorMunicipio(
    String municipioId,
  ) async {
    return _sectorRepository.obtenerActivosPorMunicipio(municipioId);
  }

  // --------------------------------------------------
  // OBTENER SECTORES ACTIVOS POR ADMINISTRADOR
  // --------------------------------------------------

  Future<List<SectorLocal>> obtenerActivosPorAdmin(String adminId) async {
    return _sectorRepository.obtenerActivosPorAdmin(adminId);
  }

  // --------------------------------------------------
  // ACTUALIZAR SECTOR
  // --------------------------------------------------

  Future<int> actualizar(SectorLocal sector) async {
    _validarDatos(sector);

    final existente = await _sectorRepository.obtenerPorSectorId(
      sector.sectorId,
    );

    if (existente == null) {
      throw Exception('El sector que intentas actualizar no existe.');
    }

    if (existente.adminId != sector.adminId) {
      throw Exception('No tienes autorización para modificar este sector.');
    }

    await _validarRelaciones(
      adminId: sector.adminId,
      municipioId: sector.municipioId,
      zonaId: sector.zonaId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: sector.adminId,
      zonaId: sector.zonaId,
      nombre: sector.nombre,
      sectorIdExcluir: sector.sectorId,
    );

    if (duplicado) {
      throw Exception('Ya existe otro sector con ese nombre en la zona.');
    }

    // Conservar el ID local de Isar.
    sector.id = existente.id;

    return _sectorRepository.actualizar(sector);
  }

  // --------------------------------------------------
  // ACTIVAR SECTOR
  // --------------------------------------------------

  Future<int> activar({
    required String sectorId,
    required String adminId,
  }) async {
    final sector = await _sectorRepository.obtenerPorSectorId(sectorId);

    if (sector == null) {
      throw Exception('El sector no existe.');
    }

    if (sector.adminId != adminId) {
      throw Exception('No tienes autorización para activar este sector.');
    }

    await _validarRelaciones(
      adminId: adminId,
      municipioId: sector.municipioId,
      zonaId: sector.zonaId,
    );

    if (sector.activo) return sector.id;

    return _sectorRepository.activar(sector.id);
  }

  // --------------------------------------------------
  // DESACTIVAR SECTOR
  // --------------------------------------------------

  Future<int> desactivar({
    required String sectorId,
    required String adminId,
  }) async {
    final sector = await _sectorRepository.obtenerPorSectorId(sectorId);

    if (sector == null) {
      throw Exception('El sector no existe.');
    }

    if (sector.adminId != adminId) {
      throw Exception('No tienes autorización para desactivar este sector.');
    }

    if (!sector.activo) return sector.id;

    return _sectorRepository.desactivar(sector.id);
  }

  // --------------------------------------------------
  // ELIMINAR SECTOR
  // --------------------------------------------------

  Future<bool> eliminar({
    required String sectorId,
    required String adminId,
  }) async {
    final sector = await _sectorRepository.obtenerPorSectorId(sectorId);

    if (sector == null) return false;

    if (sector.adminId != adminId) {
      throw Exception('No tienes autorización para eliminar este sector.');
    }

    // Verificar si tiene barrios asociados.
    final barrios = await _barrioRepository.obtenerPorSector(sectorId);

    if (barrios.isNotEmpty) {
      throw Exception(
        'No puedes eliminar este sector porque tiene barrios asociados.',
      );
    }

    return _sectorRepository.eliminar(sector.id);
  }

  // --------------------------------------------------
  // CONTAR SECTORES POR ZONA
  // --------------------------------------------------

  Future<int> contarPorZona(String zonaId) async {
    return _sectorRepository.contarPorZona(zonaId);
  }

  // --------------------------------------------------
  // CONTAR SECTORES ACTIVOS POR ZONA
  // --------------------------------------------------

  Future<int> contarActivosPorZona(String zonaId) async {
    return _sectorRepository.contarActivosPorZona(zonaId);
  }

  // --------------------------------------------------
  // CONTAR SECTORES POR MUNICIPIO
  // --------------------------------------------------

  Future<int> contarPorMunicipio(String municipioId) async {
    return _sectorRepository.contarPorMunicipio(municipioId);
  }
}
