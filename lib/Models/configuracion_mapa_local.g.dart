// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configuracion_mapa_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetConfiguracionMapaLocalCollection on Isar {
  IsarCollection<ConfiguracionMapaLocal> get configuracionMapaLocals =>
      this.collection();
}

const ConfiguracionMapaLocalSchema = CollectionSchema(
  name: r'ConfiguracionMapaLocal',
  id: 1177276503367812858,
  properties: {
    r'adminId': PropertySchema(id: 0, name: r'adminId', type: IsarType.string),
    r'centroLatitud': PropertySchema(
      id: 1,
      name: r'centroLatitud',
      type: IsarType.double,
    ),
    r'centroLongitud': PropertySchema(
      id: 2,
      name: r'centroLongitud',
      type: IsarType.double,
    ),
    r'departamento': PropertySchema(
      id: 3,
      name: r'departamento',
      type: IsarType.string,
    ),
    r'fechaActualizacion': PropertySchema(
      id: 4,
      name: r'fechaActualizacion',
      type: IsarType.dateTime,
    ),
    r'fechaCreacion': PropertySchema(
      id: 5,
      name: r'fechaCreacion',
      type: IsarType.dateTime,
    ),
    r'municipioPrincipalId': PropertySchema(
      id: 6,
      name: r'municipioPrincipalId',
      type: IsarType.string,
    ),
    r'pais': PropertySchema(id: 7, name: r'pais', type: IsarType.string),
    r'zoomInicial': PropertySchema(
      id: 8,
      name: r'zoomInicial',
      type: IsarType.double,
    ),
  },

  estimateSize: _configuracionMapaLocalEstimateSize,
  serialize: _configuracionMapaLocalSerialize,
  deserialize: _configuracionMapaLocalDeserialize,
  deserializeProp: _configuracionMapaLocalDeserializeProp,
  idName: r'id',
  indexes: {
    r'adminId': IndexSchema(
      id: -6536397231255707331,
      name: r'adminId',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'adminId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _configuracionMapaLocalGetId,
  getLinks: _configuracionMapaLocalGetLinks,
  attach: _configuracionMapaLocalAttach,
  version: '3.4.1',
);

int _configuracionMapaLocalEstimateSize(
  ConfiguracionMapaLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.adminId.length * 3;
  bytesCount += 3 + object.departamento.length * 3;
  {
    final value = object.municipioPrincipalId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.pais.length * 3;
  return bytesCount;
}

void _configuracionMapaLocalSerialize(
  ConfiguracionMapaLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.adminId);
  writer.writeDouble(offsets[1], object.centroLatitud);
  writer.writeDouble(offsets[2], object.centroLongitud);
  writer.writeString(offsets[3], object.departamento);
  writer.writeDateTime(offsets[4], object.fechaActualizacion);
  writer.writeDateTime(offsets[5], object.fechaCreacion);
  writer.writeString(offsets[6], object.municipioPrincipalId);
  writer.writeString(offsets[7], object.pais);
  writer.writeDouble(offsets[8], object.zoomInicial);
}

ConfiguracionMapaLocal _configuracionMapaLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ConfiguracionMapaLocal();
  object.adminId = reader.readString(offsets[0]);
  object.centroLatitud = reader.readDoubleOrNull(offsets[1]);
  object.centroLongitud = reader.readDoubleOrNull(offsets[2]);
  object.departamento = reader.readString(offsets[3]);
  object.fechaActualizacion = reader.readDateTimeOrNull(offsets[4]);
  object.fechaCreacion = reader.readDateTimeOrNull(offsets[5]);
  object.id = id;
  object.municipioPrincipalId = reader.readStringOrNull(offsets[6]);
  object.pais = reader.readString(offsets[7]);
  object.zoomInicial = reader.readDouble(offsets[8]);
  return object;
}

P _configuracionMapaLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDoubleOrNull(offset)) as P;
    case 2:
      return (reader.readDoubleOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 6:
      return (reader.readStringOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _configuracionMapaLocalGetId(ConfiguracionMapaLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _configuracionMapaLocalGetLinks(
  ConfiguracionMapaLocal object,
) {
  return [];
}

void _configuracionMapaLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  ConfiguracionMapaLocal object,
) {
  object.id = id;
}

extension ConfiguracionMapaLocalByIndex
    on IsarCollection<ConfiguracionMapaLocal> {
  Future<ConfiguracionMapaLocal?> getByAdminId(String adminId) {
    return getByIndex(r'adminId', [adminId]);
  }

  ConfiguracionMapaLocal? getByAdminIdSync(String adminId) {
    return getByIndexSync(r'adminId', [adminId]);
  }

  Future<bool> deleteByAdminId(String adminId) {
    return deleteByIndex(r'adminId', [adminId]);
  }

  bool deleteByAdminIdSync(String adminId) {
    return deleteByIndexSync(r'adminId', [adminId]);
  }

  Future<List<ConfiguracionMapaLocal?>> getAllByAdminId(
    List<String> adminIdValues,
  ) {
    final values = adminIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'adminId', values);
  }

  List<ConfiguracionMapaLocal?> getAllByAdminIdSync(
    List<String> adminIdValues,
  ) {
    final values = adminIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'adminId', values);
  }

  Future<int> deleteAllByAdminId(List<String> adminIdValues) {
    final values = adminIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'adminId', values);
  }

  int deleteAllByAdminIdSync(List<String> adminIdValues) {
    final values = adminIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'adminId', values);
  }

  Future<Id> putByAdminId(ConfiguracionMapaLocal object) {
    return putByIndex(r'adminId', object);
  }

  Id putByAdminIdSync(ConfiguracionMapaLocal object, {bool saveLinks = true}) {
    return putByIndexSync(r'adminId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByAdminId(List<ConfiguracionMapaLocal> objects) {
    return putAllByIndex(r'adminId', objects);
  }

  List<Id> putAllByAdminIdSync(
    List<ConfiguracionMapaLocal> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'adminId', objects, saveLinks: saveLinks);
  }
}

extension ConfiguracionMapaLocalQueryWhereSort
    on QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QWhere> {
  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterWhere>
  anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ConfiguracionMapaLocalQueryWhere
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QWhereClause
        > {
  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  idBetween(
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  adminIdEqualTo(String adminId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'adminId', value: [adminId]),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterWhereClause
  >
  adminIdNotEqualTo(String adminId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'adminId',
                lower: [],
                upper: [adminId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'adminId',
                lower: [adminId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'adminId',
                lower: [adminId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'adminId',
                lower: [],
                upper: [adminId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension ConfiguracionMapaLocalQueryFilter
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QFilterCondition
        > {
  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  adminIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  adminIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'centroLatitud'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'centroLatitud'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'centroLatitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'centroLatitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'centroLatitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLatitudBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'centroLatitud',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'centroLongitud'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'centroLongitud'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudEqualTo(double? value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'centroLongitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudGreaterThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'centroLongitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudLessThan(
    double? value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'centroLongitud',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  centroLongitudBetween(
    double? lower,
    double? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'centroLongitud',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'departamento',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'departamento',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'departamento',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'departamento', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  departamentoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'departamento', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaActualizacion', value: value),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fechaActualizacion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fechaActualizacion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaActualizacionBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fechaActualizacion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fechaCreacion'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fechaCreacion'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaCreacion', value: value),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionGreaterThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fechaCreacion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionLessThan(DateTime? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fechaCreacion',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  fechaCreacionBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fechaCreacion',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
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

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'municipioPrincipalId'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'municipioPrincipalId'),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdEqualTo(String? value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'municipioPrincipalId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'municipioPrincipalId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'municipioPrincipalId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipioPrincipalId', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  municipioPrincipalIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          property: r'municipioPrincipalId',
          value: '',
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'pais',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'pais',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'pais',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'pais', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  paisIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'pais', value: ''),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  zoomInicialEqualTo(double value, {double epsilon = Query.epsilon}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'zoomInicial',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  zoomInicialGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'zoomInicial',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  zoomInicialLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'zoomInicial',
          value: value,

          epsilon: epsilon,
        ),
      );
    });
  }

  QueryBuilder<
    ConfiguracionMapaLocal,
    ConfiguracionMapaLocal,
    QAfterFilterCondition
  >
  zoomInicialBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'zoomInicial',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,

          epsilon: epsilon,
        ),
      );
    });
  }
}

extension ConfiguracionMapaLocalQueryObject
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QFilterCondition
        > {}

extension ConfiguracionMapaLocalQueryLinks
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QFilterCondition
        > {}

extension ConfiguracionMapaLocalQuerySortBy
    on QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QSortBy> {
  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByCentroLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLatitud', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByCentroLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLatitud', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByCentroLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLongitud', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByCentroLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLongitud', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByDepartamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByDepartamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByMunicipioPrincipalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioPrincipalId', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByMunicipioPrincipalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioPrincipalId', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByPais() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByPaisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByZoomInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zoomInicial', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  sortByZoomInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zoomInicial', Sort.desc);
    });
  }
}

extension ConfiguracionMapaLocalQuerySortThenBy
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QSortThenBy
        > {
  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByCentroLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLatitud', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByCentroLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLatitud', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByCentroLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLongitud', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByCentroLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'centroLongitud', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByDepartamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByDepartamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByFechaCreacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCreacion', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByMunicipioPrincipalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioPrincipalId', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByMunicipioPrincipalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioPrincipalId', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByPais() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByPaisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.desc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByZoomInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zoomInicial', Sort.asc);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QAfterSortBy>
  thenByZoomInicialDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zoomInicial', Sort.desc);
    });
  }
}

extension ConfiguracionMapaLocalQueryWhereDistinct
    on QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct> {
  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByAdminId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'adminId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByCentroLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'centroLatitud');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByCentroLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'centroLongitud');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByDepartamento({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'departamento', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaActualizacion');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByFechaCreacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaCreacion');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByMunicipioPrincipalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'municipioPrincipalId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByPais({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pais', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, ConfiguracionMapaLocal, QDistinct>
  distinctByZoomInicial() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'zoomInicial');
    });
  }
}

extension ConfiguracionMapaLocalQueryProperty
    on
        QueryBuilder<
          ConfiguracionMapaLocal,
          ConfiguracionMapaLocal,
          QQueryProperty
        > {
  QueryBuilder<ConfiguracionMapaLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, String, QQueryOperations>
  adminIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'adminId');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, double?, QQueryOperations>
  centroLatitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'centroLatitud');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, double?, QQueryOperations>
  centroLongitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'centroLongitud');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, String, QQueryOperations>
  departamentoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'departamento');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, DateTime?, QQueryOperations>
  fechaActualizacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaActualizacion');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, DateTime?, QQueryOperations>
  fechaCreacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaCreacion');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, String?, QQueryOperations>
  municipioPrincipalIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipioPrincipalId');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, String, QQueryOperations>
  paisProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pais');
    });
  }

  QueryBuilder<ConfiguracionMapaLocal, double, QQueryOperations>
  zoomInicialProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'zoomInicial');
    });
  }
}
