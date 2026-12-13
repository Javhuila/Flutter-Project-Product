// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'municipio_local.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types, experimental_member_use

extension GetMunicipioLocalCollection on Isar {
  IsarCollection<MunicipioLocal> get municipioLocals => this.collection();
}

const MunicipioLocalSchema = CollectionSchema(
  name: r'MunicipioLocal',
  id: -3557330726753935615,
  properties: {
    r'activo': PropertySchema(id: 0, name: r'activo', type: IsarType.bool),
    r'adminId': PropertySchema(id: 1, name: r'adminId', type: IsarType.string),
    r'departamento': PropertySchema(
      id: 2,
      name: r'departamento',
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
    r'latitud': PropertySchema(id: 5, name: r'latitud', type: IsarType.double),
    r'longitud': PropertySchema(
      id: 6,
      name: r'longitud',
      type: IsarType.double,
    ),
    r'municipioId': PropertySchema(
      id: 7,
      name: r'municipioId',
      type: IsarType.string,
    ),
    r'nombre': PropertySchema(id: 8, name: r'nombre', type: IsarType.string),
    r'pais': PropertySchema(id: 9, name: r'pais', type: IsarType.string),
  },

  estimateSize: _municipioLocalEstimateSize,
  serialize: _municipioLocalSerialize,
  deserialize: _municipioLocalDeserialize,
  deserializeProp: _municipioLocalDeserializeProp,
  idName: r'id',
  indexes: {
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
  },
  links: {},
  embeddedSchemas: {},

  getId: _municipioLocalGetId,
  getLinks: _municipioLocalGetLinks,
  attach: _municipioLocalAttach,
  version: '3.4.1',
);

int _municipioLocalEstimateSize(
  MunicipioLocal object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.adminId.length * 3;
  bytesCount += 3 + object.departamento.length * 3;
  bytesCount += 3 + object.municipioId.length * 3;
  bytesCount += 3 + object.nombre.length * 3;
  bytesCount += 3 + object.pais.length * 3;
  return bytesCount;
}

void _municipioLocalSerialize(
  MunicipioLocal object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeBool(offsets[0], object.activo);
  writer.writeString(offsets[1], object.adminId);
  writer.writeString(offsets[2], object.departamento);
  writer.writeDateTime(offsets[3], object.fechaActualizacion);
  writer.writeDateTime(offsets[4], object.fechaRegistro);
  writer.writeDouble(offsets[5], object.latitud);
  writer.writeDouble(offsets[6], object.longitud);
  writer.writeString(offsets[7], object.municipioId);
  writer.writeString(offsets[8], object.nombre);
  writer.writeString(offsets[9], object.pais);
}

MunicipioLocal _municipioLocalDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MunicipioLocal();
  object.activo = reader.readBool(offsets[0]);
  object.adminId = reader.readString(offsets[1]);
  object.departamento = reader.readString(offsets[2]);
  object.fechaActualizacion = reader.readDateTimeOrNull(offsets[3]);
  object.fechaRegistro = reader.readDateTime(offsets[4]);
  object.id = id;
  object.latitud = reader.readDoubleOrNull(offsets[5]);
  object.longitud = reader.readDoubleOrNull(offsets[6]);
  object.municipioId = reader.readString(offsets[7]);
  object.nombre = reader.readString(offsets[8]);
  object.pais = reader.readString(offsets[9]);
  return object;
}

P _municipioLocalDeserializeProp<P>(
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
      return (reader.readDoubleOrNull(offset)) as P;
    case 6:
      return (reader.readDoubleOrNull(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _municipioLocalGetId(MunicipioLocal object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _municipioLocalGetLinks(MunicipioLocal object) {
  return [];
}

void _municipioLocalAttach(
  IsarCollection<dynamic> col,
  Id id,
  MunicipioLocal object,
) {
  object.id = id;
}

extension MunicipioLocalQueryWhereSort
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QWhere> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension MunicipioLocalQueryWhere
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QWhereClause> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause> idEqualTo(
    Id id,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause> idNotEqualTo(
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause> idBetween(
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause>
  municipioIdEqualTo(String municipioId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'municipioId',
          value: [municipioId],
        ),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause>
  adminIdEqualTo(String adminId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'adminId', value: [adminId]),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterWhereClause>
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

extension MunicipioLocalQueryFilter
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QFilterCondition> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  activoEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'activo', value: value),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  adminIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  adminIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'adminId', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  departamentoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'departamento', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  departamentoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'departamento', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  fechaActualizacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  fechaActualizacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'fechaActualizacion'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  fechaActualizacionEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaActualizacion', value: value),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  fechaRegistroEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'fechaRegistro', value: value),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition> idBetween(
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  latitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'latitud'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  latitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'latitud'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  longitudIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'longitud'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  longitudIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'longitud'),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  municipioIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  municipioIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'municipioId', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  nombreEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  nombreLessThan(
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  nombreBetween(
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'nombre', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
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

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  paisIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'pais', value: ''),
      );
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterFilterCondition>
  paisIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'pais', value: ''),
      );
    });
  }
}

extension MunicipioLocalQueryObject
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QFilterCondition> {}

extension MunicipioLocalQueryLinks
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QFilterCondition> {}

extension MunicipioLocalQuerySortBy
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QSortBy> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByDepartamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByDepartamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByPais() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> sortByPaisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.desc);
    });
  }
}

extension MunicipioLocalQuerySortThenBy
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QSortThenBy> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByActivoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'activo', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByAdminId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByAdminIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'adminId', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByDepartamento() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByDepartamentoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'departamento', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByFechaActualizacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaActualizacion', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByFechaRegistroDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaRegistro', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByLatitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'latitud', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByLongitudDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'longitud', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByMunicipioId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByMunicipioIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'municipioId', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy>
  thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByPais() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.asc);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QAfterSortBy> thenByPaisDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'pais', Sort.desc);
    });
  }
}

extension MunicipioLocalQueryWhereDistinct
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> {
  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByActivo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'activo');
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByAdminId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'adminId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct>
  distinctByDepartamento({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'departamento', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct>
  distinctByFechaActualizacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaActualizacion');
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct>
  distinctByFechaRegistro() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaRegistro');
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByLatitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'latitud');
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByLongitud() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'longitud');
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct>
  distinctByMunicipioId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'municipioId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByNombre({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MunicipioLocal, MunicipioLocal, QDistinct> distinctByPais({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pais', caseSensitive: caseSensitive);
    });
  }
}

extension MunicipioLocalQueryProperty
    on QueryBuilder<MunicipioLocal, MunicipioLocal, QQueryProperty> {
  QueryBuilder<MunicipioLocal, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<MunicipioLocal, bool, QQueryOperations> activoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'activo');
    });
  }

  QueryBuilder<MunicipioLocal, String, QQueryOperations> adminIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'adminId');
    });
  }

  QueryBuilder<MunicipioLocal, String, QQueryOperations>
  departamentoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'departamento');
    });
  }

  QueryBuilder<MunicipioLocal, DateTime?, QQueryOperations>
  fechaActualizacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaActualizacion');
    });
  }

  QueryBuilder<MunicipioLocal, DateTime, QQueryOperations>
  fechaRegistroProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaRegistro');
    });
  }

  QueryBuilder<MunicipioLocal, double?, QQueryOperations> latitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'latitud');
    });
  }

  QueryBuilder<MunicipioLocal, double?, QQueryOperations> longitudProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'longitud');
    });
  }

  QueryBuilder<MunicipioLocal, String, QQueryOperations> municipioIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'municipioId');
    });
  }

  QueryBuilder<MunicipioLocal, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<MunicipioLocal, String, QQueryOperations> paisProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pais');
    });
  }
}
