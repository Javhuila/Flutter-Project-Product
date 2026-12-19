import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../Models/cliente_mapa_local.dart';
import '../../Models/municipio_local.dart';
import '../../Models/configuracion_mapa_local.dart';
import '../../Models/zona_local.dart';
import '../../Models/sector_local.dart';
import '../../Models/barrio_local.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();

  Isar? _db;

  Isar get db {
    if (_db == null) {
      throw StateError('La base de datos Isar no ha sido inicializada.');
    }

    return _db!;
  }

  bool get isInitialized => _db != null;

  Future<void> initialize() async {
    if (_db != null) return;

    final directory = await getApplicationDocumentsDirectory();

    _db = await Isar.open(
      [
        ClienteMapaLocalSchema,
        MunicipioLocalSchema,
        ConfiguracionMapaLocalSchema,
        ZonaLocalSchema,
        SectorLocalSchema,
        BarrioLocalSchema,
      ],
      directory: directory.path,
      name: 'mapa_clientes',
    );
  }
}
