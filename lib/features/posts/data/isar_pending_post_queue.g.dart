// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_pending_post_queue.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCachedPendingPostRecordCollection on Isar {
  IsarCollection<CachedPendingPostRecord> get cachedPendingPostRecords =>
      this.collection();
}

const CachedPendingPostRecordSchema = CollectionSchema(
  name: r'CachedPendingPostRecord',
  id: -68828412676968191,
  properties: {
    r'autor': PropertySchema(
      id: 0,
      name: r'autor',
      type: IsarType.string,
    ),
    r'coloniaId': PropertySchema(
      id: 1,
      name: r'coloniaId',
      type: IsarType.string,
    ),
    r'coloniaNombre': PropertySchema(
      id: 2,
      name: r'coloniaNombre',
      type: IsarType.string,
    ),
    r'localId': PropertySchema(
      id: 3,
      name: r'localId',
      type: IsarType.string,
    ),
    r'queuedAt': PropertySchema(
      id: 4,
      name: r'queuedAt',
      type: IsarType.dateTime,
    ),
    r'texto': PropertySchema(
      id: 5,
      name: r'texto',
      type: IsarType.string,
    ),
    r'tipo': PropertySchema(
      id: 6,
      name: r'tipo',
      type: IsarType.string,
    ),
    r'titulo': PropertySchema(
      id: 7,
      name: r'titulo',
      type: IsarType.string,
    ),
    r'uid': PropertySchema(
      id: 8,
      name: r'uid',
      type: IsarType.string,
    ),
    r'urgente': PropertySchema(
      id: 9,
      name: r'urgente',
      type: IsarType.bool,
    )
  },
  estimateSize: _cachedPendingPostRecordEstimateSize,
  serialize: _cachedPendingPostRecordSerialize,
  deserialize: _cachedPendingPostRecordDeserialize,
  deserializeProp: _cachedPendingPostRecordDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'localId': IndexSchema(
      id: 1199848425898359622,
      name: r'localId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'localId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'queuedAt': IndexSchema(
      id: -6218361566030888915,
      name: r'queuedAt',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'queuedAt',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _cachedPendingPostRecordGetId,
  getLinks: _cachedPendingPostRecordGetLinks,
  attach: _cachedPendingPostRecordAttach,
  version: '3.1.0+1',
);

int _cachedPendingPostRecordEstimateSize(
  CachedPendingPostRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.autor.length * 3;
  bytesCount += 3 + object.coloniaId.length * 3;
  bytesCount += 3 + object.coloniaNombre.length * 3;
  bytesCount += 3 + object.localId.length * 3;
  bytesCount += 3 + object.texto.length * 3;
  bytesCount += 3 + object.tipo.length * 3;
  bytesCount += 3 + object.titulo.length * 3;
  bytesCount += 3 + object.uid.length * 3;
  return bytesCount;
}

void _cachedPendingPostRecordSerialize(
  CachedPendingPostRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.autor);
  writer.writeString(offsets[1], object.coloniaId);
  writer.writeString(offsets[2], object.coloniaNombre);
  writer.writeString(offsets[3], object.localId);
  writer.writeDateTime(offsets[4], object.queuedAt);
  writer.writeString(offsets[5], object.texto);
  writer.writeString(offsets[6], object.tipo);
  writer.writeString(offsets[7], object.titulo);
  writer.writeString(offsets[8], object.uid);
  writer.writeBool(offsets[9], object.urgente);
}

CachedPendingPostRecord _cachedPendingPostRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CachedPendingPostRecord();
  object.autor = reader.readString(offsets[0]);
  object.coloniaId = reader.readString(offsets[1]);
  object.coloniaNombre = reader.readString(offsets[2]);
  object.isarId = id;
  object.localId = reader.readString(offsets[3]);
  object.queuedAt = reader.readDateTime(offsets[4]);
  object.texto = reader.readString(offsets[5]);
  object.tipo = reader.readString(offsets[6]);
  object.titulo = reader.readString(offsets[7]);
  object.uid = reader.readString(offsets[8]);
  object.urgente = reader.readBool(offsets[9]);
  return object;
}

P _cachedPendingPostRecordDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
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
    case 9:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cachedPendingPostRecordGetId(CachedPendingPostRecord object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _cachedPendingPostRecordGetLinks(
    CachedPendingPostRecord object) {
  return [];
}

void _cachedPendingPostRecordAttach(
    IsarCollection<dynamic> col, Id id, CachedPendingPostRecord object) {
  object.isarId = id;
}

extension CachedPendingPostRecordByIndex
    on IsarCollection<CachedPendingPostRecord> {
  Future<CachedPendingPostRecord?> getByLocalId(String localId) {
    return getByIndex(r'localId', [localId]);
  }

  CachedPendingPostRecord? getByLocalIdSync(String localId) {
    return getByIndexSync(r'localId', [localId]);
  }

  Future<bool> deleteByLocalId(String localId) {
    return deleteByIndex(r'localId', [localId]);
  }

  bool deleteByLocalIdSync(String localId) {
    return deleteByIndexSync(r'localId', [localId]);
  }

  Future<List<CachedPendingPostRecord?>> getAllByLocalId(
      List<String> localIdValues) {
    final values = localIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'localId', values);
  }

  List<CachedPendingPostRecord?> getAllByLocalIdSync(
      List<String> localIdValues) {
    final values = localIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'localId', values);
  }

  Future<int> deleteAllByLocalId(List<String> localIdValues) {
    final values = localIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'localId', values);
  }

  int deleteAllByLocalIdSync(List<String> localIdValues) {
    final values = localIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'localId', values);
  }

  Future<Id> putByLocalId(CachedPendingPostRecord object) {
    return putByIndex(r'localId', object);
  }

  Id putByLocalIdSync(CachedPendingPostRecord object, {bool saveLinks = true}) {
    return putByIndexSync(r'localId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByLocalId(List<CachedPendingPostRecord> objects) {
    return putAllByIndex(r'localId', objects);
  }

  List<Id> putAllByLocalIdSync(List<CachedPendingPostRecord> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'localId', objects, saveLinks: saveLinks);
  }
}

extension CachedPendingPostRecordQueryWhereSort
    on QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QWhere> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterWhere>
      anyQueuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'queuedAt'),
      );
    });
  }
}

extension CachedPendingPostRecordQueryWhere on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QWhereClause> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> isarIdNotEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: isarId, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: isarId, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> isarIdBetween(
    Id lowerIsarId,
    Id upperIsarId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerIsarId,
        includeLower: includeLower,
        upper: upperIsarId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> localIdEqualTo(String localId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'localId',
        value: [localId],
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> localIdNotEqualTo(String localId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localId',
              lower: [],
              upper: [localId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localId',
              lower: [localId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localId',
              lower: [localId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'localId',
              lower: [],
              upper: [localId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> queuedAtEqualTo(DateTime queuedAt) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'queuedAt',
        value: [queuedAt],
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> queuedAtNotEqualTo(DateTime queuedAt) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'queuedAt',
              lower: [],
              upper: [queuedAt],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'queuedAt',
              lower: [queuedAt],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'queuedAt',
              lower: [queuedAt],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'queuedAt',
              lower: [],
              upper: [queuedAt],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> queuedAtGreaterThan(
    DateTime queuedAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'queuedAt',
        lower: [queuedAt],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> queuedAtLessThan(
    DateTime queuedAt, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'queuedAt',
        lower: [],
        upper: [queuedAt],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterWhereClause> queuedAtBetween(
    DateTime lowerQueuedAt,
    DateTime upperQueuedAt, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'queuedAt',
        lower: [lowerQueuedAt],
        includeLower: includeLower,
        upper: [upperQueuedAt],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension CachedPendingPostRecordQueryFilter on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QFilterCondition> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'autor',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      autorContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'autor',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      autorMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'autor',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autor',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> autorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'autor',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'coloniaId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      coloniaIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'coloniaId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      coloniaIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'coloniaId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'coloniaNombre',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      coloniaNombreContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'coloniaNombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      coloniaNombreMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'coloniaNombre',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> coloniaNombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> isarIdGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> isarIdLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> isarIdBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'isarId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'localId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      localIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'localId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      localIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'localId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'localId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> localIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'localId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> queuedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'queuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> queuedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'queuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> queuedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'queuedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> queuedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'queuedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'texto',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      textoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'texto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      textoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'texto',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'texto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> textoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'texto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tipo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      tipoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'tipo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      tipoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'tipo',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tipoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'titulo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      tituloContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'titulo',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      tituloMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'titulo',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> tituloIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      uidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
          QAfterFilterCondition>
      uidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> uidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord,
      QAfterFilterCondition> urgenteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'urgente',
        value: value,
      ));
    });
  }
}

extension CachedPendingPostRecordQueryObject on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QFilterCondition> {}

extension CachedPendingPostRecordQueryLinks on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QFilterCondition> {}

extension CachedPendingPostRecordQuerySortBy
    on QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QSortBy> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByAutor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByAutorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByLocalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localId', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByLocalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localId', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByQueuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queuedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByQueuedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queuedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      sortByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedPendingPostRecordQuerySortThenBy on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QSortThenBy> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByAutor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByAutorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByLocalId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localId', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByLocalIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'localId', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByQueuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queuedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByQueuedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'queuedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QAfterSortBy>
      thenByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedPendingPostRecordQueryWhereDistinct on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QDistinct> {
  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByAutor({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'autor', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByColoniaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByColoniaNombre({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaNombre',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByLocalId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'localId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByQueuedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'queuedAt');
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByTexto({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'texto', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByTipo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByTitulo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'titulo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByUid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPendingPostRecord, CachedPendingPostRecord, QDistinct>
      distinctByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'urgente');
    });
  }
}

extension CachedPendingPostRecordQueryProperty on QueryBuilder<
    CachedPendingPostRecord, CachedPendingPostRecord, QQueryProperty> {
  QueryBuilder<CachedPendingPostRecord, int, QQueryOperations>
      isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      autorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'autor');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      coloniaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaId');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      coloniaNombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaNombre');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      localIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'localId');
    });
  }

  QueryBuilder<CachedPendingPostRecord, DateTime, QQueryOperations>
      queuedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'queuedAt');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      textoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'texto');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      tipoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipo');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      tituloProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'titulo');
    });
  }

  QueryBuilder<CachedPendingPostRecord, String, QQueryOperations>
      uidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uid');
    });
  }

  QueryBuilder<CachedPendingPostRecord, bool, QQueryOperations>
      urgenteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'urgente');
    });
  }
}
