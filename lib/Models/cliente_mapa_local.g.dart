// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cliente_mapa_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetClienteMapaLocalCollection on Isar {
  IsarCollection<ClienteMapaLocal> get clienteMapaLocals => this.collection();
}

const ClienteMapaLocalSchema = CollectionSchema(
  name: r'ClienteMapaLocal',
  id: -3395778778201806256,
  properties: {
    r'actualizadoEn': PropertySchema(
      id: 0,
      name: r'actualizadoEn',
      type: IsarType.dateTime,
    ),
    r'adminId': PropertySchema(id: 1, name: r'adminId', type: IsarType.string),
    r'apellido': PropertySchema(
      id: 2,
      name: r'apellido',
      type: IsarType.string,
    ),
    r'barrio': PropertySchema(id: 3, name: r'barrio', type: IsarType.string),
    r'barrioId': PropertySchema(
      id: 4,
      name: r'barrioId',
      type: IsarType.string,
    ),
    r'clienteId': PropertySchema(
      id: 5,
      name: r'clienteId',
      type: IsarType.string,
    ),
    r'codigoMapa': PropertySchema(
      id: 6,
      name: r'codigoMapa',
      type: IsarType.string,
    ),
    r'direccion': PropertySchema(
      id: 7,
      name: r'direccion',
      type: IsarType.string,
    ),
    r'latitud': PropertySchema(id: 8, name: r'latitud', type: IsarType.double),
    r'longitud': PropertySchema(
      id: 9,
      name: r'longitud',
      type: IsarType.double,
    ),
    r'municipioId': PropertySchema(
      id: 10,
      name: r'municipioId',
      type: IsarType.string,
    ),
    r'nombre': PropertySchema(id: 11, name: r'nombre', type: IsarType.string),
    r'nombreCompleto': PropertySchema(
      id: 12,
      name: r'nombreCompleto',
      type: IsarType.string,
    ),
    r'pendienteSincronizar': PropertySchema(
      id: 13,
      name: r'pendienteSincronizar',
      type: IsarType.bool,
    ),
    r'sectorId': PropertySchema(
      id: 14,
      name: r'sectorId',
      type: IsarType.string,
    ),
    r'telefono': PropertySchema(
      id: 15,
      name: r'telefono',
      type: IsarType.string,
    ),
    r'zonaId': PropertySchema(id: 16, name: r'zonaId', type: IsarType.string),
  },

  estimateSize: _clienteMapaLocalEstimateSize,
  serialize: _clienteMapaLocalSerialize,
  deserialize: _clienteMapaLocalDeserialize,
  deserializeProp: _clienteMapaLocalDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},

  getId: _clienteMapaLocalGetId,
  getLinks: _clienteMapaLocalGetLinks,
  attach: _clienteMapaLocalAttach,
  version: '3.4.1',
);

int _clienteMapaLocalEstimateSize(
  ClienteMapaLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.adminId.length * 3;
  {
    final value = object.apellido;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.barrio;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.barrioId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.clienteId.length * 3;
  {
    final value = object.codigoMapa;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.direccion;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.municipioId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.nombre;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.nombreCompleto.length * 3;
  {
    final value = object.sectorId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.telefono;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.zonaId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _clienteMapaLocalSerialize(
  ClienteMapaLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.actualizadoEn);
  writer.writeString(offsets[1], object.adminId);
  writer.writeString(offsets[2], object.apellido);
  writer.writeString(offsets[3], object.barrio);
  writer.writeString(offsets[4], object.barrioId);
  writer.writeString(offsets[5], object.clienteId);
  writer.writeString(offsets[6], object.codigoMapa);
  writer.writeString(offsets[7], object.direccion);
  writer.writeDouble(offsets[8], object.latitud);
  writer.writeDouble(offsets[9], object.longitud);
  writer.writeString(offsets[10], object.municipioId);
  writer.writeString(offsets[11], object.nombre);
  writer.writeString(offsets[12], object.nombreCompleto);
  writer.writeBool(offsets[13], object.pendienteSincronizar);
  writer.writeString(offsets[14], object.sectorId);
  writer.writeString(offsets[15], object.telefono);
  writer.writeString(offsets[16], object.zonaId);
}

ClienteMapaLocal _clienteMapaLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ClienteMapaLocal();
  object.actualizadoEn = reader.readDateTimeOrNull(offsets[0]);
  object.adminId = reader.readString(offsets[1]);
  object.apellido = reader.readStringOrNull(offsets[2]);
  object.barrio = reader.readStringOrNull(offsets[3]);
  object.barrioId = reader.readStringOrNull(offsets[4]);
  object.clienteId = reader.readString(offsets[5]);
  object.codigoMapa = reader.readStringOrNull(offsets[6]);
  object.direccion = reader.readStringOrNull(offsets[7]);
  object.id = id;
  object.latitud = reader.readDoubleOrNull(offsets[8]);
  object.longitud = reader.readDoubleOrNull(offsets[9]);
  object.municipioId = reader.readStringOrNull(offsets[10]);
  object.nombre = reader.readStringOrNull(offsets[11]);
  object.nombreCompleto = reader.readString(offsets[12]);
  object.pendienteSincronizar = reader.readBool(offsets[13]);
  object.sectorId = reader.readStringOrNull(offsets[14]);
  object.telefono = reader.readStringOrNull(offsets[15]);
  object.zonaId = reader.readStringOrNull(offsets[16]);
  return object;
}

P _clienteMapaLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readDoubleOrNull(offset)) as P;
    case 9:
      return (reader.readDoubleOrNull(offset)) as P;
    case 10:
      return (reader.readStringOrNull(offset)) as P;
    case 11:
      return (reader.readStringOrNull(offset)) as P;
    case 12:
      return (reader.readString(offset)) as P;
    case 13:
      return (reader.readBool(offset)) as P;
    case 14:
      return (reader.readStringOrNull(offset)) as P;
    case 15:
      return (reader.readStringOrNull(offset)) as P;
    case 16:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _clienteMapaLocalGetId(ClienteMapaLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _clienteMapaLocalGetLinks(ClienteMapaLocal object) {
  return [];
}

void _clienteMapaLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  ClienteMapaLocal object,
) {
  object.id = id;
}

extension ClienteMapaLocalQueryWhereSort
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QWhere> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ClienteMapaLocalQueryWhere
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QWhereClause> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhereClause>
  idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhereClause>
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhereClause>
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension ClienteMapaLocalQueryFilter
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QFilterCondition> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'actualizadoEn'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'actualizadoEn'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'actualizadoEn', value: value),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'actualizadoEn',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'actualizadoEn',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  actualizadoEnBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'actualizadoEn',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'adminId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'adminId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'adminId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  adminIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'apellido'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'apellido'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'apellido',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'apellido',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'apellido',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'apellido', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  apellidoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'apellido', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'barrio'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'barrio'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'barrio',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'barrio',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'barrio',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'barrio', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'barrio', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'barrioId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'barrioId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'barrioId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'barrioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'barrioId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'barrioId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  barrioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'barrioId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'clienteId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'clienteId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'clienteId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'clienteId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  clienteIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'clienteId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'codigoMapa'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'codigoMapa'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'codigoMapa',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'codigoMapa',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'codigoMapa',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'codigoMapa', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  codigoMapaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'codigoMapa', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'direccion'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'direccion'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'direccion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'direccion',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'direccion',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'direccion', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  direccionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'direccion', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  idGreaterThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  idLessThan(Id value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'latitud'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'latitud'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'latitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'latitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'latitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  latitudBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'latitud',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'longitud'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'longitud'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'longitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'longitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'longitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  longitudBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'longitud',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'municipioId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'municipioId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'municipioId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'municipioId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'municipioId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  municipioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'nombre'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'nombre'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nombre',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nombre',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nombre',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'nombreCompleto',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'nombreCompleto',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'nombreCompleto',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nombreCompleto', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  nombreCompletoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nombreCompleto', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  pendienteSincronizarEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'pendienteSincronizar',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'sectorId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'sectorId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'sectorId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'sectorId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'sectorId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  sectorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'telefono'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'telefono'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'telefono',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'telefono',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'telefono',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'telefono', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  telefonoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'telefono', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'zonaId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'zonaId'),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'zonaId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'zonaId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'zonaId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'zonaId', value: ''),
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterFilterCondition>
  zonaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'zonaId', value: ''),
      );
    });
  }
}

extension ClienteMapaLocalQueryObject
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QFilterCondition> {}

extension ClienteMapaLocalQueryLinks
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QFilterCondition> {}

extension ClienteMapaLocalQuerySortBy
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QSortBy> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByActualizadoEn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizadoEn', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByActualizadoEnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizadoEn', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByApellido() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apellido', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByApellidoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apellido', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByBarrio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrio', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByBarrioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrio', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByBarrioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByBarrioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByClienteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clienteId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByClienteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clienteId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByCodigoMapa() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'codigoMapa', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByCodigoMapaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'codigoMapa', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByDireccion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'direccion', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByDireccionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'direccion', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByNombreCompleto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombreCompleto', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByNombreCompletoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombreCompleto', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByPendienteSincronizar() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSincronizar', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByPendienteSincronizarDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSincronizar', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByTelefono() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'telefono', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByTelefonoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'telefono', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  sortByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension ClienteMapaLocalQuerySortThenBy
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QSortThenBy> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByActualizadoEn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizadoEn', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByActualizadoEnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actualizadoEn', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByApellido() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apellido', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByApellidoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'apellido', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByBarrio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrio', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByBarrioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrio', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByBarrioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByBarrioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByClienteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clienteId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByClienteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clienteId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByCodigoMapa() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'codigoMapa', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByCodigoMapaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'codigoMapa', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByDireccion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'direccion', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByDireccionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'direccion', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByNombreCompleto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombreCompleto', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByNombreCompletoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombreCompleto', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByPendienteSincronizar() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSincronizar', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByPendienteSincronizarDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pendienteSincronizar', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByTelefono() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'telefono', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByTelefonoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'telefono', Sort.desc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QAfterSortBy>
  thenByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension ClienteMapaLocalQueryWhereDistinct
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct> {
  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByActualizadoEn() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actualizadoEn');
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByAdminId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'adminId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByApellido({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'apellido', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct> distinctByBarrio({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'barrio', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByBarrioId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'barrioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByClienteId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'clienteId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByCodigoMapa({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'codigoMapa', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByDireccion({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'direccion', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'latitud');
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longitud');
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByMunicipioId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct> distinctByNombre({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByNombreCompleto({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'nombreCompleto',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByPendienteSincronizar() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pendienteSincronizar');
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctBySectorId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct>
  distinctByTelefono({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'telefono', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QDistinct> distinctByZonaId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'zonaId', caseSensitive: caseSensitive);
    });
  }
}

extension ClienteMapaLocalQueryProperty
    on QueryBuilder<ClienteMapaLocal, ClienteMapaLocal, QQueryProperty> {
  QueryBuilder<ClienteMapaLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ClienteMapaLocal, DateTime?, QQueryOperations>
  actualizadoEnProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actualizadoEn');
    });
  }

  QueryBuilder<ClienteMapaLocal, String, QQueryOperations> adminIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'adminId');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> apellidoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'apellido');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> barrioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'barrio');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> barrioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'barrioId');
    });
  }

  QueryBuilder<ClienteMapaLocal, String, QQueryOperations> clienteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'clienteId');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations>
  codigoMapaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'codigoMapa');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations>
  direccionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'direccion');
    });
  }

  QueryBuilder<ClienteMapaLocal, double?, QQueryOperations> latitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'latitud');
    });
  }

  QueryBuilder<ClienteMapaLocal, double?, QQueryOperations> longitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longitud');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations>
  municipioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipioId');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<ClienteMapaLocal, String, QQueryOperations>
  nombreCompletoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombreCompleto');
    });
  }

  QueryBuilder<ClienteMapaLocal, bool, QQueryOperations>
  pendienteSincronizarProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pendienteSincronizar');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> sectorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectorId');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> telefonoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'telefono');
    });
  }

  QueryBuilder<ClienteMapaLocal, String?, QQueryOperations> zonaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'zonaId');
    });
  }
}
