import 'package:isar_community/isar.dart';

part 'cliente_mapa_local.g.dart';

@collection
class ClienteMapaLocal {
  Id id = Isar.autoIncrement;

  // ID del documento original en Firebase
  late String clienteId;

  // Administrador propietario del cliente
  late String adminId;

  // Información del cliente
  late String nombreCompleto;
  String? nombre;
  String? apellido;
  String? telefono;
  String? direccion;
  String? barrio;
  String? municipioId;
  String? zonaId;
  String? sectorId;
  String? barrioId;

  // Ubicación geográfica
  double? latitud;
  double? longitud;

  // Código numérico utilizado en los mapas y PDF
  String? codigoMapa;

  // Control de actualización y sincronización
  DateTime? actualizadoEn;
  bool pendienteSincronizar = false;
}
