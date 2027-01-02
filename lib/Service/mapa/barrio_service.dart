import '../../Models/barrio_local.dart';
import '../../Models/municipio_local.dart';
import '../../Models/sector_local.dart';
import '../../Models/zona_local.dart';
import '../../repositories/mapa/barrio_repository.dart';
import '../../repositories/mapa/municipio_repository.dart';
import '../../repositories/mapa/sector_repository.dart';
import '../../repositories/mapa/zona_repository.dart';

class BarrioService {
  final BarrioRepository _barrioRepository;
  final MunicipioRepository _municipioRepository;
  final ZonaRepository _zonaRepository;
  final SectorRepository _sectorRepository;

  BarrioService({
    BarrioRepository? barrioRepository,
    MunicipioRepository? municipioRepository,
    ZonaRepository? zonaRepository,
    SectorRepository? sectorRepository,
  }) : _barrioRepository = barrioRepository ?? BarrioRepository(),
       _municipioRepository = municipioRepository ?? MunicipioRepository(),
       _zonaRepository = zonaRepository ?? ZonaRepository(),
       _sectorRepository = sectorRepository ?? SectorRepository();

  // ---------------------------------------------------------
  // VALIDACIONES
  // ---------------------------------------------------------

  void _validarDatos(BarrioLocal barrio) {
    if (barrio.barrioId.trim().isEmpty) {
      throw Exception('El identificador del barrio es obligatorio.');
    }

    if (barrio.adminId.trim().isEmpty) {
      throw Exception('El administrador es obligatorio.');
    }

    if (barrio.municipioId.trim().isEmpty) {
      throw Exception('Debes seleccionar un municipio.');
    }

    if (barrio.zonaId.trim().isEmpty) {
      throw Exception('Debes seleccionar una zona.');
    }

    if (barrio.sectorId.trim().isEmpty) {
      throw Exception('Debes seleccionar un sector.');
    }

    if (barrio.nombre.trim().isEmpty) {
      throw Exception('El nombre del barrio es obligatorio.');
    }
  }

  Future<void> _validarRelaciones({
    required String adminId,
    required String municipioId,
    required String zonaId,
    required String sectorId,
  }) async {
    // Validar municipio.
    final MunicipioLocal? municipio = await _municipioRepository
        .obtenerPorMunicipioId(municipioId);

    if (municipio == null) {
      throw Exception('El municipio seleccionado no existe.');
    }

    if (municipio.adminId != adminId) {
      throw Exception('El municipio no pertenece a este administrador.');
    }

    if (!municipio.activo) {
      throw Exception('El municipio seleccionado está inactivo.');
    }

    // Validar zona.
    final ZonaLocal? zona = await _zonaRepository.obtenerPorZonaId(zonaId);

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

    // Validar sector.
    final SectorLocal? sector = await _sectorRepository.obtenerPorSectorId(
      sectorId,
    );

    if (sector == null) {
      throw Exception('El sector seleccionado no existe.');
    }

    if (sector.adminId != adminId) {
      throw Exception('El sector no pertenece a este administrador.');
    }

    if (sector.municipioId != municipioId) {
      throw Exception('El sector no pertenece al municipio indicado.');
    }

    if (sector.zonaId != zonaId) {
      throw Exception('El sector no pertenece a la zona seleccionada.');
    }

    if (!sector.activo) {
      throw Exception('El sector seleccionado está inactivo.');
    }
  }

  Future<bool> _nombreDuplicado({
    required String adminId,
    required String sectorId,
    required String nombre,
    String? excluirBarrioId,
  }) async {
    final barrios = await _barrioRepository.obtenerPorSector(sectorId);

    final nombreNormalizado = nombre.trim().toLowerCase();

    return barrios.any((barrio) {
      if (barrio.adminId != adminId) return false;

      if (excluirBarrioId != null && barrio.barrioId == excluirBarrioId) {
        return false;
      }

      return barrio.nombre.trim().toLowerCase() == nombreNormalizado;
    });
  }

  // ---------------------------------------------------------
  // CREAR
  // ---------------------------------------------------------

  Future<void> crear(BarrioLocal barrio) async {
    _validarDatos(barrio);

    final existente = await _barrioRepository.obtenerPorBarrioId(
      barrio.barrioId,
    );

    if (existente != null) {
      throw Exception('Ya existe un barrio con este identificador.');
    }

    await _validarRelaciones(
      adminId: barrio.adminId,
      municipioId: barrio.municipioId,
      zonaId: barrio.zonaId,
      sectorId: barrio.sectorId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: barrio.adminId,
      sectorId: barrio.sectorId,
      nombre: barrio.nombre,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe un barrio con ese nombre en el sector seleccionado.',
      );
    }

    barrio.nombre = barrio.nombre.trim();

    await _barrioRepository.guardar(barrio);
  }

  // ---------------------------------------------------------
  // CONSULTAS
  // ---------------------------------------------------------

  Future<BarrioLocal?> obtenerPorBarrioId(String barrioId) async {
    return _barrioRepository.obtenerPorBarrioId(barrioId);
  }

  Future<List<BarrioLocal>> obtenerPorAdmin(String adminId) async {
    return _barrioRepository.obtenerPorAdmin(adminId);
  }

  Future<List<BarrioLocal>> obtenerPorMunicipio(String municipioId) async {
    return _barrioRepository.obtenerPorMunicipio(municipioId);
  }

  Future<List<BarrioLocal>> obtenerPorZona(String zonaId) async {
    return _barrioRepository.obtenerPorZona(zonaId);
  }

  Future<List<BarrioLocal>> obtenerPorSector(String sectorId) async {
    return _barrioRepository.obtenerPorSector(sectorId);
  }

  Future<List<BarrioLocal>> obtenerActivosPorSector(String sectorId) async {
    return _barrioRepository.obtenerActivosPorSector(sectorId);
  }

  Future<List<BarrioLocal>> obtenerActivosPorZona(String zonaId) async {
    return _barrioRepository.obtenerActivosPorZona(zonaId);
  }

  Future<List<BarrioLocal>> obtenerActivosPorMunicipio(
    String municipioId,
  ) async {
    return _barrioRepository.obtenerActivosPorMunicipio(municipioId);
  }

  Future<List<BarrioLocal>> obtenerActivosPorAdmin(String adminId) async {
    return _barrioRepository.obtenerActivosPorAdmin(adminId);
  }

  // ---------------------------------------------------------
  // ACTUALIZAR
  // ---------------------------------------------------------

  Future<void> actualizar(BarrioLocal barrio) async {
    _validarDatos(barrio);

    final existente = await _barrioRepository.obtenerPorBarrioId(
      barrio.barrioId,
    );

    if (existente == null) {
      throw Exception('El barrio que deseas actualizar no existe.');
    }

    if (existente.adminId != barrio.adminId) {
      throw Exception('No tienes permisos para modificar este barrio.');
    }

    await _validarRelaciones(
      adminId: barrio.adminId,
      municipioId: barrio.municipioId,
      zonaId: barrio.zonaId,
      sectorId: barrio.sectorId,
    );

    final duplicado = await _nombreDuplicado(
      adminId: barrio.adminId,
      sectorId: barrio.sectorId,
      nombre: barrio.nombre,
      excluirBarrioId: barrio.barrioId,
    );

    if (duplicado) {
      throw Exception(
        'Ya existe otro barrio con ese nombre en el sector seleccionado.',
      );
    }

    barrio.nombre = barrio.nombre.trim();

    // Conservar el identificador interno de Isar.
    barrio.id = existente.id;

    await _barrioRepository.actualizar(barrio);
  }

  // ---------------------------------------------------------
  // ACTIVAR
  // ---------------------------------------------------------

  Future<void> activar({
    required String barrioId,
    required String adminId,
  }) async {
    final barrio = await _barrioRepository.obtenerPorBarrioId(barrioId);

    if (barrio == null) {
      throw Exception('El barrio no existe.');
    }

    if (barrio.adminId != adminId) {
      throw Exception('No tienes permisos para activar este barrio.');
    }

    // No permitir activar un barrio si alguno de sus
    // elementos superiores está inactivo.
    await _validarRelaciones(
      adminId: barrio.adminId,
      municipioId: barrio.municipioId,
      zonaId: barrio.zonaId,
      sectorId: barrio.sectorId,
    );

    barrio.activo = true;

    await _barrioRepository.actualizar(barrio);
  }

  // ---------------------------------------------------------
  // DESACTIVAR
  // ---------------------------------------------------------

  Future<void> desactivar({
    required String barrioId,
    required String adminId,
  }) async {
    final barrio = await _barrioRepository.obtenerPorBarrioId(barrioId);

    if (barrio == null) {
      throw Exception('El barrio no existe.');
    }

    if (barrio.adminId != adminId) {
      throw Exception('No tienes permisos para desactivar este barrio.');
    }

    barrio.activo = false;

    await _barrioRepository.actualizar(barrio);
  }

  // ---------------------------------------------------------
  // ELIMINAR
  // ---------------------------------------------------------

  Future<void> eliminar({
    required String barrioId,
    required String adminId,
  }) async {
    final barrio = await _barrioRepository.obtenerPorBarrioId(barrioId);

    if (barrio == null) {
      throw Exception('El barrio no existe.');
    }

    if (barrio.adminId != adminId) {
      throw Exception('No tienes permisos para eliminar este barrio.');
    }

    // Protección temporal:
    // Actualmente los clientes todavía no tienen barrioId
    // en su modelo local. Por tanto, no podemos comprobar
    // de manera fiable si existen clientes asociados.
    //
    // Hasta incorporar barrioId al modelo de clientes y
    // sincronizarlo, solamente permitimos desactivar barrios.

    throw Exception(
      'La eliminación física de barrios está temporalmente '
      'deshabilitada. Puedes desactivarlo para evitar que '
      'sea seleccionado por nuevos clientes.',
    );
  }

  // ---------------------------------------------------------
  // CONTADORES
  // ---------------------------------------------------------

  Future<int> contarPorSector(String sectorId) async {
    return _barrioRepository.contarPorSector(sectorId);
  }

  Future<int> contarActivosPorSector(String sectorId) async {
    return _barrioRepository.contarActivosPorSector(sectorId);
  }

  Future<int> contarPorZona(String zonaId) async {
    return _barrioRepository.contarPorZona(zonaId);
  }

  Future<int> contarPorMunicipio(String municipioId) async {
    return _barrioRepository.contarPorMunicipio(municipioId);
  }
}
