// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_local_cache.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCachedFeedPostRecordCollection on Isar {
  IsarCollection<CachedFeedPostRecord> get cachedFeedPostRecords =>
      this.collection();
}

const CachedFeedPostRecordSchema = CollectionSchema(
  name: r'CachedFeedPostRecord',
  id: 5102665240556868234,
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
    r'createdAt': PropertySchema(
      id: 3,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'createdAtLabel': PropertySchema(
      id: 4,
      name: r'createdAtLabel',
      type: IsarType.string,
    ),
    r'descripcion': PropertySchema(
      id: 5,
      name: r'descripcion',
      type: IsarType.string,
    ),
    r'postId': PropertySchema(
      id: 6,
      name: r'postId',
      type: IsarType.string,
    ),
    r'scopeKey': PropertySchema(
      id: 7,
      name: r'scopeKey',
      type: IsarType.string,
    ),
    r'scopedPostId': PropertySchema(
      id: 8,
      name: r'scopedPostId',
      type: IsarType.string,
    ),
    r'tipo': PropertySchema(
      id: 9,
      name: r'tipo',
      type: IsarType.string,
    ),
    r'titulo': PropertySchema(
      id: 10,
      name: r'titulo',
      type: IsarType.string,
    ),
    r'urgente': PropertySchema(
      id: 11,
      name: r'urgente',
      type: IsarType.bool,
    )
  },
  estimateSize: _cachedFeedPostRecordEstimateSize,
  serialize: _cachedFeedPostRecordSerialize,
  deserialize: _cachedFeedPostRecordDeserialize,
  deserializeProp: _cachedFeedPostRecordDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'scopedPostId': IndexSchema(
      id: 5485192092237474804,
      name: r'scopedPostId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'scopedPostId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    ),
    r'scopeKey': IndexSchema(
      id: -388923758492624597,
      name: r'scopeKey',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'scopeKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _cachedFeedPostRecordGetId,
  getLinks: _cachedFeedPostRecordGetLinks,
  attach: _cachedFeedPostRecordAttach,
  version: '3.1.0+1',
);

int _cachedFeedPostRecordEstimateSize(
  CachedFeedPostRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.autor.length * 3;
  bytesCount += 3 + object.coloniaId.length * 3;
  bytesCount += 3 + object.coloniaNombre.length * 3;
  bytesCount += 3 + object.createdAtLabel.length * 3;
  bytesCount += 3 + object.descripcion.length * 3;
  bytesCount += 3 + object.postId.length * 3;
  bytesCount += 3 + object.scopeKey.length * 3;
  bytesCount += 3 + object.scopedPostId.length * 3;
  bytesCount += 3 + object.tipo.length * 3;
  bytesCount += 3 + object.titulo.length * 3;
  return bytesCount;
}

void _cachedFeedPostRecordSerialize(
  CachedFeedPostRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.autor);
  writer.writeString(offsets[1], object.coloniaId);
  writer.writeString(offsets[2], object.coloniaNombre);
  writer.writeDateTime(offsets[3], object.createdAt);
  writer.writeString(offsets[4], object.createdAtLabel);
  writer.writeString(offsets[5], object.descripcion);
  writer.writeString(offsets[6], object.postId);
  writer.writeString(offsets[7], object.scopeKey);
  writer.writeString(offsets[8], object.scopedPostId);
  writer.writeString(offsets[9], object.tipo);
  writer.writeString(offsets[10], object.titulo);
  writer.writeBool(offsets[11], object.urgente);
}

CachedFeedPostRecord _cachedFeedPostRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CachedFeedPostRecord();
  object.autor = reader.readString(offsets[0]);
  object.coloniaId = reader.readString(offsets[1]);
  object.coloniaNombre = reader.readString(offsets[2]);
  object.createdAt = reader.readDateTime(offsets[3]);
  object.createdAtLabel = reader.readString(offsets[4]);
  object.descripcion = reader.readString(offsets[5]);
  object.isarId = id;
  object.postId = reader.readString(offsets[6]);
  object.scopeKey = reader.readString(offsets[7]);
  object.scopedPostId = reader.readString(offsets[8]);
  object.tipo = reader.readString(offsets[9]);
  object.titulo = reader.readString(offsets[10]);
  object.urgente = reader.readBool(offsets[11]);
  return object;
}

P _cachedFeedPostRecordDeserializeProp<P>(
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
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readString(offset)) as P;
    case 8:
      return (reader.readString(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    case 11:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cachedFeedPostRecordGetId(CachedFeedPostRecord object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _cachedFeedPostRecordGetLinks(
    CachedFeedPostRecord object) {
  return [];
}

void _cachedFeedPostRecordAttach(
    IsarCollection<dynamic> col, Id id, CachedFeedPostRecord object) {
  object.isarId = id;
}

extension CachedFeedPostRecordByIndex on IsarCollection<CachedFeedPostRecord> {
  Future<CachedFeedPostRecord?> getByScopedPostId(String scopedPostId) {
    return getByIndex(r'scopedPostId', [scopedPostId]);
  }

  CachedFeedPostRecord? getByScopedPostIdSync(String scopedPostId) {
    return getByIndexSync(r'scopedPostId', [scopedPostId]);
  }

  Future<bool> deleteByScopedPostId(String scopedPostId) {
    return deleteByIndex(r'scopedPostId', [scopedPostId]);
  }

  bool deleteByScopedPostIdSync(String scopedPostId) {
    return deleteByIndexSync(r'scopedPostId', [scopedPostId]);
  }

  Future<List<CachedFeedPostRecord?>> getAllByScopedPostId(
      List<String> scopedPostIdValues) {
    final values = scopedPostIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'scopedPostId', values);
  }

  List<CachedFeedPostRecord?> getAllByScopedPostIdSync(
      List<String> scopedPostIdValues) {
    final values = scopedPostIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'scopedPostId', values);
  }

  Future<int> deleteAllByScopedPostId(List<String> scopedPostIdValues) {
    final values = scopedPostIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'scopedPostId', values);
  }

  int deleteAllByScopedPostIdSync(List<String> scopedPostIdValues) {
    final values = scopedPostIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'scopedPostId', values);
  }

  Future<Id> putByScopedPostId(CachedFeedPostRecord object) {
    return putByIndex(r'scopedPostId', object);
  }

  Id putByScopedPostIdSync(CachedFeedPostRecord object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'scopedPostId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByScopedPostId(List<CachedFeedPostRecord> objects) {
    return putAllByIndex(r'scopedPostId', objects);
  }

  List<Id> putAllByScopedPostIdSync(List<CachedFeedPostRecord> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'scopedPostId', objects, saveLinks: saveLinks);
  }
}

extension CachedFeedPostRecordQueryWhereSort
    on QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QWhere> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CachedFeedPostRecordQueryWhere
    on QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QWhereClause> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      isarIdNotEqualTo(Id isarId) {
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      isarIdBetween(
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      scopedPostIdEqualTo(String scopedPostId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'scopedPostId',
        value: [scopedPostId],
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      scopedPostIdNotEqualTo(String scopedPostId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopedPostId',
              lower: [],
              upper: [scopedPostId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopedPostId',
              lower: [scopedPostId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopedPostId',
              lower: [scopedPostId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopedPostId',
              lower: [],
              upper: [scopedPostId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      scopeKeyEqualTo(String scopeKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'scopeKey',
        value: [scopeKey],
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterWhereClause>
      scopeKeyNotEqualTo(String scopeKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopeKey',
              lower: [],
              upper: [scopeKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopeKey',
              lower: [scopeKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopeKey',
              lower: [scopeKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'scopeKey',
              lower: [],
              upper: [scopeKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CachedFeedPostRecordQueryFilter on QueryBuilder<CachedFeedPostRecord,
    CachedFeedPostRecord, QFilterCondition> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> autorIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'autor',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> autorIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'autor',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> coloniaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> coloniaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> coloniaNombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> coloniaNombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAtLabel',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      createdAtLabelContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'createdAtLabel',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      createdAtLabelMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'createdAtLabel',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAtLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> createdAtLabelIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'createdAtLabel',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'descripcion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      descripcionContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'descripcion',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      descripcionMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'descripcion',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'descripcion',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> descripcionIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'descripcion',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'postId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      postIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'postId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      postIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'postId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'postId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> postIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'postId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'scopeKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      scopeKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'scopeKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      scopeKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'scopeKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scopeKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopeKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'scopeKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'scopedPostId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      scopedPostIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'scopedPostId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
          QAfterFilterCondition>
      scopedPostIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'scopedPostId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'scopedPostId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> scopedPostIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'scopedPostId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> tipoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> tipoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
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

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> tituloIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> tituloIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord,
      QAfterFilterCondition> urgenteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'urgente',
        value: value,
      ));
    });
  }
}

extension CachedFeedPostRecordQueryObject on QueryBuilder<CachedFeedPostRecord,
    CachedFeedPostRecord, QFilterCondition> {}

extension CachedFeedPostRecordQueryLinks on QueryBuilder<CachedFeedPostRecord,
    CachedFeedPostRecord, QFilterCondition> {}

extension CachedFeedPostRecordQuerySortBy
    on QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QSortBy> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByAutor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByAutorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByCreatedAtLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAtLabel', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByCreatedAtLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAtLabel', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByDescripcion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descripcion', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByDescripcionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descripcion', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByScopeKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopeKey', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByScopeKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopeKey', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByScopedPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopedPostId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByScopedPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopedPostId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      sortByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedFeedPostRecordQuerySortThenBy
    on QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QSortThenBy> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByAutor() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByAutorDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'autor', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByCreatedAtLabel() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAtLabel', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByCreatedAtLabelDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAtLabel', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByDescripcion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descripcion', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByDescripcionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'descripcion', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'postId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByScopeKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopeKey', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByScopeKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopeKey', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByScopedPostId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopedPostId', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByScopedPostIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'scopedPostId', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QAfterSortBy>
      thenByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedFeedPostRecordQueryWhereDistinct
    on QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct> {
  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByAutor({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'autor', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByColoniaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByColoniaNombre({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaNombre',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByCreatedAtLabel({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAtLabel',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByDescripcion({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'descripcion', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByPostId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'postId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByScopeKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scopeKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByScopedPostId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'scopedPostId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByTipo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByTitulo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'titulo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedFeedPostRecord, CachedFeedPostRecord, QDistinct>
      distinctByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'urgente');
    });
  }
}

extension CachedFeedPostRecordQueryProperty on QueryBuilder<
    CachedFeedPostRecord, CachedFeedPostRecord, QQueryProperty> {
  QueryBuilder<CachedFeedPostRecord, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations> autorProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'autor');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      coloniaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaId');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      coloniaNombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaNombre');
    });
  }

  QueryBuilder<CachedFeedPostRecord, DateTime, QQueryOperations>
      createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      createdAtLabelProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAtLabel');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      descripcionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'descripcion');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      postIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'postId');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      scopeKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scopeKey');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      scopedPostIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'scopedPostId');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations> tipoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipo');
    });
  }

  QueryBuilder<CachedFeedPostRecord, String, QQueryOperations>
      tituloProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'titulo');
    });
  }

  QueryBuilder<CachedFeedPostRecord, bool, QQueryOperations> urgenteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'urgente');
    });
  }
}
