// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sector_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetSectorLocalCollection on Isar {
  IsarCollection<SectorLocal> get sectorLocals => this.collection();
}

const SectorLocalSchema = CollectionSchema(
  name: r'SectorLocal',
  id: -6169622802983747190,
  properties: {
    r'activo': PropertySchema(id: 0, name: r'activo', type: IsarType.bool),
    r'adminId': PropertySchema(id: 1, name: r'adminId', type: IsarType.string),
    r'fechaActualizacion': PropertySchema(
      id: 2,
      name: r'fechaActualizacion',
      type: IsarType.dateTime,
    ),
    r'fechaRegistro': PropertySchema(
      id: 3,
      name: r'fechaRegistro',
      type: IsarType.dateTime,
    ),
    r'municipioId': PropertySchema(
      id: 4,
      name: r'municipioId',
      type: IsarType.string,
    ),
    r'nombre': PropertySchema(id: 5, name: r'nombre', type: IsarType.string),
    r'sectorId': PropertySchema(
      id: 6,
      name: r'sectorId',
      type: IsarType.string,
    ),
    r'zonaId': PropertySchema(id: 7, name: r'zonaId', type: IsarType.string),
  },

  estimateSize: _sectorLocalEstimateSize,
  serialize: _sectorLocalSerialize,
  deserialize: _sectorLocalDeserialize,
  deserializeProp: _sectorLocalDeserializeProp,
  idName: r'id',
  indexes: {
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

  getId: _sectorLocalGetId,
  getLinks: _sectorLocalGetLinks,
  attach: _sectorLocalAttach,
  version: '3.4.1',
);

int _sectorLocalEstimateSize(
  SectorLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.adminId.length * 3;
  bytesCount += 3 + object.municipioId.length * 3;
  bytesCount += 3 + object.nombre.length * 3;
  bytesCount += 3 + object.sectorId.length * 3;
  bytesCount += 3 + object.zonaId.length * 3;
  return bytesCount;
}

void _sectorLocalSerialize(
  SectorLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.activo);
  writer.writeString(offsets[1], object.adminId);
  writer.writeDateTime(offsets[2], object.fechaActualizacion);
  writer.writeDateTime(offsets[3], object.fechaRegistro);
  writer.writeString(offsets[4], object.municipioId);
  writer.writeString(offsets[5], object.nombre);
  writer.writeString(offsets[6], object.sectorId);
  writer.writeString(offsets[7], object.zonaId);
}

SectorLocal _sectorLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = SectorLocal();
  object.activo = reader.readBool(offsets[0]);
  object.adminId = reader.readString(offsets[1]);
  object.fechaActualizacion = reader.readDateTimeOrNull(offsets[2]);
  object.fechaRegistro = reader.readDateTime(offsets[3]);
  object.id = id;
  object.municipioId = reader.readString(offsets[4]);
  object.nombre = reader.readString(offsets[5]);
  object.sectorId = reader.readString(offsets[6]);
  object.zonaId = reader.readString(offsets[7]);
  return object;
}

P _sectorLocalDeserializeProp<P>(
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
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _sectorLocalGetId(SectorLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _sectorLocalGetLinks(SectorLocal object) {
  return [];
}

void _sectorLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  SectorLocal object,
) {
  object.id = id;
}

extension SectorLocalQueryWhereSort
    on QueryBuilder<SectorLocal, SectorLocal, QWhere> {
  QueryBuilder<SectorLocal, SectorLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension SectorLocalQueryWhere
    on QueryBuilder<SectorLocal, SectorLocal, QWhereClause> {
  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> idBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> sectorIdEqualTo(
    String sectorId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'sectorId', value: [sectorId]),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> sectorIdNotEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> adminIdEqualTo(
    String adminId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'adminId', value: [adminId]),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> adminIdNotEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> zonaIdEqualTo(
    String zonaId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'zonaId', value: [zonaId]),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> zonaIdNotEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause> municipioIdEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterWhereClause>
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

extension SectorLocalQueryFilter
    on QueryBuilder<SectorLocal, SectorLocal, QFilterCondition> {
  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> activoEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'activo', value: value),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdLessThan(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdEndsWith(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdContains(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> adminIdMatches(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  adminIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  adminIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  fechaActualizacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  fechaActualizacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  fechaActualizacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaActualizacion', value: value),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  fechaRegistroEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaRegistro', value: value),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  municipioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  municipioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreLessThan(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreEndsWith(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreContains(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> nombreMatches(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> sectorIdEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> sectorIdBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> sectorIdMatches(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  sectorIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  sectorIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'sectorId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdEqualTo(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdLessThan(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdBetween(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdEndsWith(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdContains(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition> zonaIdMatches(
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

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  zonaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'zonaId', value: ''),
      );
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterFilterCondition>
  zonaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'zonaId', value: ''),
      );
    });
  }
}

extension SectorLocalQueryObject
    on QueryBuilder<SectorLocal, SectorLocal, QFilterCondition> {}

extension SectorLocalQueryLinks
    on QueryBuilder<SectorLocal, SectorLocal, QFilterCondition> {}

extension SectorLocalQuerySortBy
    on QueryBuilder<SectorLocal, SectorLocal, QSortBy> {
  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  sortByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  sortByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  sortByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> sortByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension SectorLocalQuerySortThenBy
    on QueryBuilder<SectorLocal, SectorLocal, QSortThenBy> {
  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  thenByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  thenByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy>
  thenByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenBySectorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenBySectorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sectorId', Sort.desc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByZonaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.asc);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QAfterSortBy> thenByZonaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'zonaId', Sort.desc);
    });
  }
}

extension SectorLocalQueryWhereDistinct
    on QueryBuilder<SectorLocal, SectorLocal, QDistinct> {
  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activo');
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByAdminId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'adminId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct>
  distinctByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaActualizacion');
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaRegistro');
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByMunicipioId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByNombre({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctBySectorId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sectorId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<SectorLocal, SectorLocal, QDistinct> distinctByZonaId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'zonaId', caseSensitive: caseSensitive);
    });
  }
}

extension SectorLocalQueryProperty
    on QueryBuilder<SectorLocal, SectorLocal, QQueryProperty> {
  QueryBuilder<SectorLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<SectorLocal, bool, QQueryOperations> activoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activo');
    });
  }

  QueryBuilder<SectorLocal, String, QQueryOperations> adminIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'adminId');
    });
  }

  QueryBuilder<SectorLocal, DateTime?, QQueryOperations>
  fechaActualizacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaActualizacion');
    });
  }

  QueryBuilder<SectorLocal, DateTime, QQueryOperations>
  fechaRegistroProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaRegistro');
    });
  }

  QueryBuilder<SectorLocal, String, QQueryOperations> municipioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipioId');
    });
  }

  QueryBuilder<SectorLocal, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<SectorLocal, String, QQueryOperations> sectorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sectorId');
    });
  }

  QueryBuilder<SectorLocal, String, QQueryOperations> zonaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'zonaId');
    });
  }
}
