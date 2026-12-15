import 'package:isar_community/isar.dart';

part 'zona_local.g.dart';

@collection
class ZonaLocal {
  Id id = Isar.autoIncrement;

  @Index()
  late String zonaId;

  @Index()
  late String adminId;

  @Index()
  late String municipioId;

  late String nombre;

  bool activo = true;

  DateTime fechaRegistro = DateTime.now();

  DateTime? fechaActualizacion;
}
