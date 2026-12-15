import 'package:isar_community/isar.dart';

part 'sector_local.g.dart';

@collection
class SectorLocal {
  Id id = Isar.autoIncrement;

  @Index()
  late String sectorId;

  @Index()
  late String adminId;

  @Index()
  late String zonaId;

  @Index()
  late String municipioId;

  late String nombre;

  bool activo = true;

  DateTime fechaRegistro = DateTime.now();

  DateTime? fechaActualizacion;
}
