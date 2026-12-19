import 'package:isar_community/isar.dart';

part 'configuracion_mapa_local.g.dart';

@collection
class ConfiguracionMapaLocal {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String adminId;

  String pais = '';

  String departamento = '';
  String? municipioPrincipalId;

  double? centroLatitud;

  double? centroLongitud;

  double zoomInicial = 12.0;

  DateTime? fechaActualizacion;
  DateTime? fechaCreacion;
}
