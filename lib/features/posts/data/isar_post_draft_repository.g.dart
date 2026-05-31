// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'isar_post_draft_repository.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCachedPostDraftRecordCollection on Isar {
  IsarCollection<CachedPostDraftRecord> get cachedPostDraftRecords =>
      this.collection();
}

const CachedPostDraftRecordSchema = CollectionSchema(
  name: r'CachedPostDraftRecord',
  id: 7538557192910723308,
  properties: {
    r'coloniaId': PropertySchema(
      id: 0,
      name: r'coloniaId',
      type: IsarType.string,
    ),
    r'coloniaNombre': PropertySchema(
      id: 1,
      name: r'coloniaNombre',
      type: IsarType.string,
    ),
    r'draftKey': PropertySchema(
      id: 2,
      name: r'draftKey',
      type: IsarType.string,
    ),
    r'texto': PropertySchema(
      id: 3,
      name: r'texto',
      type: IsarType.string,
    ),
    r'tipo': PropertySchema(
      id: 4,
      name: r'tipo',
      type: IsarType.string,
    ),
    r'titulo': PropertySchema(
      id: 5,
      name: r'titulo',
      type: IsarType.string,
    ),
    r'uid': PropertySchema(
      id: 6,
      name: r'uid',
      type: IsarType.string,
    ),
    r'updatedAt': PropertySchema(
      id: 7,
      name: r'updatedAt',
      type: IsarType.dateTime,
    ),
    r'urgente': PropertySchema(
      id: 8,
      name: r'urgente',
      type: IsarType.bool,
    )
  },
  estimateSize: _cachedPostDraftRecordEstimateSize,
  serialize: _cachedPostDraftRecordSerialize,
  deserialize: _cachedPostDraftRecordDeserialize,
  deserializeProp: _cachedPostDraftRecordDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'draftKey': IndexSchema(
      id: -6531847789214907499,
      name: r'draftKey',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'draftKey',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _cachedPostDraftRecordGetId,
  getLinks: _cachedPostDraftRecordGetLinks,
  attach: _cachedPostDraftRecordAttach,
  version: '3.1.0+1',
);

int _cachedPostDraftRecordEstimateSize(
  CachedPostDraftRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.coloniaId.length * 3;
  bytesCount += 3 + object.coloniaNombre.length * 3;
  bytesCount += 3 + object.draftKey.length * 3;
  bytesCount += 3 + object.texto.length * 3;
  bytesCount += 3 + object.tipo.length * 3;
  bytesCount += 3 + object.titulo.length * 3;
  bytesCount += 3 + object.uid.length * 3;
  return bytesCount;
}

void _cachedPostDraftRecordSerialize(
  CachedPostDraftRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.coloniaId);
  writer.writeString(offsets[1], object.coloniaNombre);
  writer.writeString(offsets[2], object.draftKey);
  writer.writeString(offsets[3], object.texto);
  writer.writeString(offsets[4], object.tipo);
  writer.writeString(offsets[5], object.titulo);
  writer.writeString(offsets[6], object.uid);
  writer.writeDateTime(offsets[7], object.updatedAt);
  writer.writeBool(offsets[8], object.urgente);
}

CachedPostDraftRecord _cachedPostDraftRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CachedPostDraftRecord();
  object.coloniaId = reader.readString(offsets[0]);
  object.coloniaNombre = reader.readString(offsets[1]);
  object.draftKey = reader.readString(offsets[2]);
  object.isarId = id;
  object.texto = reader.readString(offsets[3]);
  object.tipo = reader.readString(offsets[4]);
  object.titulo = reader.readString(offsets[5]);
  object.uid = reader.readString(offsets[6]);
  object.updatedAt = reader.readDateTime(offsets[7]);
  object.urgente = reader.readBool(offsets[8]);
  return object;
}

P _cachedPostDraftRecordDeserializeProp<P>(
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
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readDateTime(offset)) as P;
    case 8:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cachedPostDraftRecordGetId(CachedPostDraftRecord object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _cachedPostDraftRecordGetLinks(
    CachedPostDraftRecord object) {
  return [];
}

void _cachedPostDraftRecordAttach(
    IsarCollection<dynamic> col, Id id, CachedPostDraftRecord object) {
  object.isarId = id;
}

extension CachedPostDraftRecordByIndex
    on IsarCollection<CachedPostDraftRecord> {
  Future<CachedPostDraftRecord?> getByDraftKey(String draftKey) {
    return getByIndex(r'draftKey', [draftKey]);
  }

  CachedPostDraftRecord? getByDraftKeySync(String draftKey) {
    return getByIndexSync(r'draftKey', [draftKey]);
  }

  Future<bool> deleteByDraftKey(String draftKey) {
    return deleteByIndex(r'draftKey', [draftKey]);
  }

  bool deleteByDraftKeySync(String draftKey) {
    return deleteByIndexSync(r'draftKey', [draftKey]);
  }

  Future<List<CachedPostDraftRecord?>> getAllByDraftKey(
      List<String> draftKeyValues) {
    final values = draftKeyValues.map((e) => [e]).toList();
    return getAllByIndex(r'draftKey', values);
  }

  List<CachedPostDraftRecord?> getAllByDraftKeySync(
      List<String> draftKeyValues) {
    final values = draftKeyValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'draftKey', values);
  }

  Future<int> deleteAllByDraftKey(List<String> draftKeyValues) {
    final values = draftKeyValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'draftKey', values);
  }

  int deleteAllByDraftKeySync(List<String> draftKeyValues) {
    final values = draftKeyValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'draftKey', values);
  }

  Future<Id> putByDraftKey(CachedPostDraftRecord object) {
    return putByIndex(r'draftKey', object);
  }

  Id putByDraftKeySync(CachedPostDraftRecord object, {bool saveLinks = true}) {
    return putByIndexSync(r'draftKey', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByDraftKey(List<CachedPostDraftRecord> objects) {
    return putAllByIndex(r'draftKey', objects);
  }

  List<Id> putAllByDraftKeySync(List<CachedPostDraftRecord> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'draftKey', objects, saveLinks: saveLinks);
  }
}

extension CachedPostDraftRecordQueryWhereSort
    on QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QWhere> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CachedPostDraftRecordQueryWhere on QueryBuilder<CachedPostDraftRecord,
    CachedPostDraftRecord, QWhereClause> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
      isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
      isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
      isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
      draftKeyEqualTo(String draftKey) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'draftKey',
        value: [draftKey],
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterWhereClause>
      draftKeyNotEqualTo(String draftKey) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'draftKey',
              lower: [],
              upper: [draftKey],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'draftKey',
              lower: [draftKey],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'draftKey',
              lower: [draftKey],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'draftKey',
              lower: [],
              upper: [draftKey],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CachedPostDraftRecordQueryFilter on QueryBuilder<
    CachedPostDraftRecord, CachedPostDraftRecord, QFilterCondition> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> coloniaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> coloniaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> coloniaNombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> coloniaNombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaNombre',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'draftKey',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
          QAfterFilterCondition>
      draftKeyContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'draftKey',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
          QAfterFilterCondition>
      draftKeyMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'draftKey',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'draftKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> draftKeyIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'draftKey',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> textoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'texto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> textoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'texto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> tipoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> tipoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'tipo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> tituloIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> tituloIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'titulo',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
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

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> uidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> uidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> updatedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> updatedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> updatedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'updatedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> updatedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'updatedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord,
      QAfterFilterCondition> urgenteEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'urgente',
        value: value,
      ));
    });
  }
}

extension CachedPostDraftRecordQueryObject on QueryBuilder<
    CachedPostDraftRecord, CachedPostDraftRecord, QFilterCondition> {}

extension CachedPostDraftRecordQueryLinks on QueryBuilder<CachedPostDraftRecord,
    CachedPostDraftRecord, QFilterCondition> {}

extension CachedPostDraftRecordQuerySortBy
    on QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QSortBy> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByDraftKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'draftKey', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByDraftKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'draftKey', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      sortByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedPostDraftRecordQuerySortThenBy
    on QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QSortThenBy> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByColoniaNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByColoniaNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaNombre', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByDraftKey() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'draftKey', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByDraftKeyDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'draftKey', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'texto', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTipo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTipoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tipo', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTitulo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByTituloDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'titulo', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUpdatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'updatedAt', Sort.desc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.asc);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QAfterSortBy>
      thenByUrgenteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'urgente', Sort.desc);
    });
  }
}

extension CachedPostDraftRecordQueryWhereDistinct
    on QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct> {
  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByColoniaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByColoniaNombre({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaNombre',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByDraftKey({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'draftKey', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByTexto({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'texto', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByTipo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tipo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByTitulo({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'titulo', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByUid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByUpdatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'updatedAt');
    });
  }

  QueryBuilder<CachedPostDraftRecord, CachedPostDraftRecord, QDistinct>
      distinctByUrgente() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'urgente');
    });
  }
}

extension CachedPostDraftRecordQueryProperty on QueryBuilder<
    CachedPostDraftRecord, CachedPostDraftRecord, QQueryProperty> {
  QueryBuilder<CachedPostDraftRecord, int, QQueryOperations> isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations>
      coloniaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaId');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations>
      coloniaNombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaNombre');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations>
      draftKeyProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'draftKey');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations>
      textoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'texto');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations> tipoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tipo');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations>
      tituloProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'titulo');
    });
  }

  QueryBuilder<CachedPostDraftRecord, String, QQueryOperations> uidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uid');
    });
  }

  QueryBuilder<CachedPostDraftRecord, DateTime, QQueryOperations>
      updatedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'updatedAt');
    });
  }

  QueryBuilder<CachedPostDraftRecord, bool, QQueryOperations>
      urgenteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'urgente');
    });
  }
}
