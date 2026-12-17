import 'package:isar_community/isar.dart';

part 'barrio_local.g.dart';

@collection
class BarrioLocal {
  Id id = Isar.autoIncrement;

  @Index()
  late String barrioId;

  @Index()
  late String adminId;

  @Index()
  late String sectorId;

  @Index()
  late String zonaId;

  @Index()
  late String municipioId;

  late String nombre;

  bool activo = true;

  DateTime fechaRegistro = DateTime.now();

  DateTime? fechaActualizacion;
}
