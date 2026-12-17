// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barrio_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetBarrioLocalCollection on Isar {
  IsarCollection<BarrioLocal> get barrioLocals => this.collection();
}

const BarrioLocalSchema = CollectionSchema(
  name: r'BarrioLocal',
  id: -7646085525030222693,
  properties: {
    r'activo': PropertySchema(id: 0, name: r'activo', type: IsarType.bool),
    r'adminId': PropertySchema(id: 1, name: r'adminId', type: IsarType.string),
    r'barrioId': PropertySchema(
      id: 2,
      name: r'barrioId',
      type: IsarType.string,
    ),
    r'fechaActualizacion': PropertySchema(
      id: 3,
      name: r'fechaActualizacion',
      type: IsarType.dateTime,
    ),
    r'fechaRegistro': PropertySchema(
      id: 4,
      name: r'fechaRegistro',
      type: IsarType.dateTime,
    ),
    r'municipioId': PropertySchema(
      id: 5,
      name: r'municipioId',
      type: IsarType.string,
    ),
    r'nombre': PropertySchema(id: 6, name: r'nombre', type: IsarType.string),
    r'sectorId': PropertySchema(
      id: 7,
      name: r'sectorId',
      type: IsarType.string,
    ),
    r'zonaId': PropertySchema(id: 8, name: r'zonaId', type: IsarType.string),
  },

  estimateSize: _barrioLocalEstimateSize,
  serialize: _barrioLocalSerialize,
  deserialize: _barrioLocalDeserialize,
  deserializeProp: _barrioLocalDeserializeProp,
  idName: r'id',
  indexes: {
    r'barrioId': IndexSchema(
      id: 2991681997737328601,
      name: r'barrioId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'barrioId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'adminId': IndexSchema(
      id: -6536397231255707331,
      name: r'adminId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'adminId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'sectorId': IndexSchema(
      id: 1119158776821935563,
      name: r'sectorId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'sectorId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'zonaId': IndexSchema(
      id: 3184086142303297627,
      name: r'zonaId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'zonaId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'municipioId': IndexSchema(
      id: 6102791936461459433,
      name: r'municipioId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'municipioId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},

  getId: _barrioLocalGetId,
  getLinks: _barrioLocalGetLinks,
  attach: _barrioLocalAttach,
  version: '3.4.1',
);

int _barrioLocalEstimateSize(
  BarrioLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.adminId.length * 3;
  bytesCount += 3 + object.barrioId.length * 3;
  bytesCount += 3 + object.municipioId.length * 3;
  bytesCount += 3 + object.nombre.length * 3;
  bytesCount += 3 + object.sectorId.length * 3;
  bytesCount += 3 + object.zonaId.length * 3;
  return bytesCount;
}

void _barrioLocalSerialize(
  BarrioLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.activo);
  writer.writeString(offsets[1], object.adminId);
  writer.writeString(offsets[2], object.barrioId);
  writer.writeDateTime(offsets[3], object.fechaActualizacion);
  writer.writeDateTime(offsets[4], object.fechaRegistro);
  writer.writeString(offsets[5], object.municipioId);
  writer.writeString(offsets[6], object.nombre);
  writer.writeString(offsets[7], object.sectorId);
  writer.writeString(offsets[8], object.zonaId);
}

BarrioLocal _barrioLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = BarrioLocal();
  object.activo = reader.readBool(offsets[0]);
  object.adminId = reader.readString(offsets[1]);
  object.barrioId = reader.readString(offsets[2]);
  object.fechaActualizacion = reader.readDateTimeOrNull(offsets[3]);
  object.fechaRegistro = reader.readDateTime(offsets[4]);
  object.id = id;
  object.municipioId = reader.readString(offsets[5]);
  object.nombre = reader.readString(offsets[6]);
  object.sectorId = reader.readString(offsets[7]);
  object.zonaId = reader.readString(offsets[8]);
  return object;
}

P _barrioLocalDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readBool(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 4:
      return (reader.readDateTime(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _barrioLocalGetId(BarrioLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _barrioLocalGetLinks(BarrioLocal object) {
  return [];
}

void _barrioLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  BarrioLocal object,
) {
  object.id = id;
}

extension BarrioLocalQueryWhereSort
    on QueryBuilder<BarrioLocal, BarrioLocal, QWhere> {
  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BarrioLocalQueryWhere
    on QueryBuilder<BarrioLocal, BarrioLocal, QWhereClause> {
  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> idBetween(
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> barrioIdEqualTo(
    String barrioId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'barrioId', value: [barrioId]),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> barrioIdNotEqualTo(
    String barrioId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barrioId',
                lower: [],
                upper: [barrioId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barrioId',
                lower: [barrioId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barrioId',
                lower: [barrioId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'barrioId',
                lower: [],
                upper: [barrioId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> adminIdEqualTo(
    String adminId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'adminId', value: [adminId]),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> adminIdNotEqualTo(
    String adminId,
  ) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> sectorIdEqualTo(
    String sectorId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'sectorId', value: [sectorId]),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> sectorIdNotEqualTo(
    String sectorId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sectorId',
                lower: [],
                upper: [sectorId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sectorId',
                lower: [sectorId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sectorId',
                lower: [sectorId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'sectorId',
                lower: [],
                upper: [sectorId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> zonaIdEqualTo(
    String zonaId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'zonaId', value: [zonaId]),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> zonaIdNotEqualTo(
    String zonaId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'zonaId',
                lower: [],
                upper: [zonaId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'zonaId',
                lower: [zonaId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'zonaId',
                lower: [zonaId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'zonaId',
                lower: [],
                upper: [zonaId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause> municipioIdEqualTo(
    String municipioId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'municipioId',
          value: [municipioId],
        ),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterWhereClause>
  municipioIdNotEqualTo(String municipioId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'municipioId',
                lower: [],
                upper: [municipioId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'municipioId',
                lower: [municipioId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'municipioId',
                lower: [municipioId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'municipioId',
                lower: [],
                upper: [municipioId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension BarrioLocalQueryFilter
    on QueryBuilder<BarrioLocal, BarrioLocal, QFilterCondition> {
  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> activoEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'activo', value: value),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdLessThan(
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdBetween(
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> adminIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  adminIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  adminIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> barrioIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  barrioIdGreaterThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  barrioIdLessThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> barrioIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> barrioIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  barrioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'barrioId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  barrioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'barrioId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaActualizacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaActualizacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaActualizacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaActualizacion', value: value),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaRegistroEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaRegistro', value: value),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaRegistroGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'fechaRegistro',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaRegistroLessThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'fechaRegistro',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  fechaRegistroBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'fechaRegistro',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdGreaterThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdLessThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  municipioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  nombreGreaterThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreLessThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreBetween(
    String lower,
    String upper, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> nombreMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> sectorIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  sectorIdGreaterThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  sectorIdLessThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> sectorIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> sectorIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  sectorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  sectorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  zonaIdGreaterThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdLessThan(
    String value, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition> zonaIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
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

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  zonaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'zonaId', value: ''),
      );
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterFilterCondition>
  zonaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'zonaId', value: ''),
      );
    });
  }
}

extension BarrioLocalQueryObject
    on QueryBuilder<BarrioLocal, BarrioLocal, QFilterCondition> {}

extension BarrioLocalQueryLinks
    on QueryBuilder<BarrioLocal, BarrioLocal, QFilterCondition> {}

extension BarrioLocalQuerySortBy
    on QueryBuilder<BarrioLocal, BarrioLocal, QSortBy> {
  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByBarrioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByBarrioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  sortByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  sortByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  sortByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> sortByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension BarrioLocalQuerySortThenBy
    on QueryBuilder<BarrioLocal, BarrioLocal, QSortThenBy> {
  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByBarrioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByBarrioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'barrioId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  thenByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  thenByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy>
  thenByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QAfterSortBy> thenByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension BarrioLocalQueryWhereDistinct
    on QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> {
  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activo');
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByAdminId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'adminId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByBarrioId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'barrioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct>
  distinctByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaActualizacion');
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaRegistro');
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByMunicipioId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByNombre({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctBySectorId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<BarrioLocal, BarrioLocal, QDistinct> distinctByZonaId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'zonaId', caseSensitive: caseSensitive);
    });
  }
}

extension BarrioLocalQueryProperty
    on QueryBuilder<BarrioLocal, BarrioLocal, QQueryProperty> {
  QueryBuilder<BarrioLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<BarrioLocal, bool, QQueryOperations> activoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activo');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> adminIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'adminId');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> barrioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'barrioId');
    });
  }

  QueryBuilder<BarrioLocal, DateTime?, QQueryOperations>
  fechaActualizacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaActualizacion');
    });
  }

  QueryBuilder<BarrioLocal, DateTime, QQueryOperations>
  fechaRegistroProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaRegistro');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> municipioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipioId');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> sectorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectorId');
    });
  }

  QueryBuilder<BarrioLocal, String, QQueryOperations> zonaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'zonaId');
    });
  }
}
