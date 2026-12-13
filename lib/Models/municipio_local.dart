import 'package:isar_community/isar.dart';

part 'municipio_local.g.dart';

@collection
class MunicipioLocal {
  Id id = Isar.autoIncrement;

  @Index()
  late String municipioId;

  @Index()
  late String adminId;

  late String nombre;

  late String departamento;

  late String pais;

  double? latitud;

  double? longitud;

  bool activo = true;

  DateTime fechaRegistro = DateTime.now();

  DateTime? fechaActualizacion;
}
