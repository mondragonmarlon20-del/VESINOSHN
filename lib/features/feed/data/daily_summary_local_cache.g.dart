// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_summary_local_cache.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetCachedDailySummaryRecordCollection on Isar {
  IsarCollection<CachedDailySummaryRecord> get cachedDailySummaryRecords =>
      this.collection();
}

const CachedDailySummaryRecordSchema = CollectionSchema(
  name: r'CachedDailySummaryRecord',
  id: -200349698816658898,
  properties: {
    r'coloniaId': PropertySchema(
      id: 0,
      name: r'coloniaId',
      type: IsarType.string,
    ),
    r'fecha': PropertySchema(
      id: 1,
      name: r'fecha',
      type: IsarType.string,
    ),
    r'resumenTexto': PropertySchema(
      id: 2,
      name: r'resumenTexto',
      type: IsarType.string,
    ),
    r'summaryId': PropertySchema(
      id: 3,
      name: r'summaryId',
      type: IsarType.string,
    ),
    r'topPostIds': PropertySchema(
      id: 4,
      name: r'topPostIds',
      type: IsarType.stringList,
    )
  },
  estimateSize: _cachedDailySummaryRecordEstimateSize,
  serialize: _cachedDailySummaryRecordSerialize,
  deserialize: _cachedDailySummaryRecordDeserialize,
  deserializeProp: _cachedDailySummaryRecordDeserializeProp,
  idName: r'isarId',
  indexes: {
    r'coloniaId': IndexSchema(
      id: -7152947802246726667,
      name: r'coloniaId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'coloniaId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _cachedDailySummaryRecordGetId,
  getLinks: _cachedDailySummaryRecordGetLinks,
  attach: _cachedDailySummaryRecordAttach,
  version: '3.1.0+1',
);

int _cachedDailySummaryRecordEstimateSize(
  CachedDailySummaryRecord object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.coloniaId.length * 3;
  bytesCount += 3 + object.fecha.length * 3;
  bytesCount += 3 + object.resumenTexto.length * 3;
  bytesCount += 3 + object.summaryId.length * 3;
  bytesCount += 3 + object.topPostIds.length * 3;
  {
    for (var i = 0; i < object.topPostIds.length; i++) {
      final value = object.topPostIds[i];
      bytesCount += value.length * 3;
    }
  }
  return bytesCount;
}

void _cachedDailySummaryRecordSerialize(
  CachedDailySummaryRecord object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.coloniaId);
  writer.writeString(offsets[1], object.fecha);
  writer.writeString(offsets[2], object.resumenTexto);
  writer.writeString(offsets[3], object.summaryId);
  writer.writeStringList(offsets[4], object.topPostIds);
}

CachedDailySummaryRecord _cachedDailySummaryRecordDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = CachedDailySummaryRecord();
  object.coloniaId = reader.readString(offsets[0]);
  object.fecha = reader.readString(offsets[1]);
  object.isarId = id;
  object.resumenTexto = reader.readString(offsets[2]);
  object.summaryId = reader.readString(offsets[3]);
  object.topPostIds = reader.readStringList(offsets[4]) ?? [];
  return object;
}

P _cachedDailySummaryRecordDeserializeProp<P>(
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
      return (reader.readStringList(offset) ?? []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _cachedDailySummaryRecordGetId(CachedDailySummaryRecord object) {
  return object.isarId;
}

List<IsarLinkBase<dynamic>> _cachedDailySummaryRecordGetLinks(
    CachedDailySummaryRecord object) {
  return [];
}

void _cachedDailySummaryRecordAttach(
    IsarCollection<dynamic> col, Id id, CachedDailySummaryRecord object) {
  object.isarId = id;
}

extension CachedDailySummaryRecordByIndex
    on IsarCollection<CachedDailySummaryRecord> {
  Future<CachedDailySummaryRecord?> getByColoniaId(String coloniaId) {
    return getByIndex(r'coloniaId', [coloniaId]);
  }

  CachedDailySummaryRecord? getByColoniaIdSync(String coloniaId) {
    return getByIndexSync(r'coloniaId', [coloniaId]);
  }

  Future<bool> deleteByColoniaId(String coloniaId) {
    return deleteByIndex(r'coloniaId', [coloniaId]);
  }

  bool deleteByColoniaIdSync(String coloniaId) {
    return deleteByIndexSync(r'coloniaId', [coloniaId]);
  }

  Future<List<CachedDailySummaryRecord?>> getAllByColoniaId(
      List<String> coloniaIdValues) {
    final values = coloniaIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'coloniaId', values);
  }

  List<CachedDailySummaryRecord?> getAllByColoniaIdSync(
      List<String> coloniaIdValues) {
    final values = coloniaIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'coloniaId', values);
  }

  Future<int> deleteAllByColoniaId(List<String> coloniaIdValues) {
    final values = coloniaIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'coloniaId', values);
  }

  int deleteAllByColoniaIdSync(List<String> coloniaIdValues) {
    final values = coloniaIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'coloniaId', values);
  }

  Future<Id> putByColoniaId(CachedDailySummaryRecord object) {
    return putByIndex(r'coloniaId', object);
  }

  Id putByColoniaIdSync(CachedDailySummaryRecord object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'coloniaId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByColoniaId(List<CachedDailySummaryRecord> objects) {
    return putAllByIndex(r'coloniaId', objects);
  }

  List<Id> putAllByColoniaIdSync(List<CachedDailySummaryRecord> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'coloniaId', objects, saveLinks: saveLinks);
  }
}

extension CachedDailySummaryRecordQueryWhereSort on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QWhere> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterWhere>
      anyIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension CachedDailySummaryRecordQueryWhere on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QWhereClause> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterWhereClause> isarIdEqualTo(Id isarId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: isarId,
        upper: isarId,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterWhereClause> isarIdGreaterThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: isarId, includeLower: include),
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterWhereClause> isarIdLessThan(Id isarId, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: isarId, includeUpper: include),
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterWhereClause> coloniaIdEqualTo(String coloniaId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'coloniaId',
        value: [coloniaId],
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterWhereClause> coloniaIdNotEqualTo(String coloniaId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'coloniaId',
              lower: [],
              upper: [coloniaId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'coloniaId',
              lower: [coloniaId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'coloniaId',
              lower: [coloniaId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'coloniaId',
              lower: [],
              upper: [coloniaId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension CachedDailySummaryRecordQueryFilter on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QFilterCondition> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> coloniaIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> coloniaIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'coloniaId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fecha',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      fechaContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fecha',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      fechaMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fecha',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fecha',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> fechaIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fecha',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> isarIdEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isarId',
        value: value,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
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

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'resumenTexto',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      resumenTextoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'resumenTexto',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      resumenTextoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'resumenTexto',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'resumenTexto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> resumenTextoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'resumenTexto',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'summaryId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      summaryIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'summaryId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      summaryIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'summaryId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'summaryId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> summaryIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'summaryId',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'topPostIds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      topPostIdsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'topPostIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
          QAfterFilterCondition>
      topPostIdsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'topPostIds',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'topPostIds',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'topPostIds',
        value: '',
      ));
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord,
      QAfterFilterCondition> topPostIdsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'topPostIds',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension CachedDailySummaryRecordQueryObject on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QFilterCondition> {}

extension CachedDailySummaryRecordQueryLinks on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QFilterCondition> {}

extension CachedDailySummaryRecordQuerySortBy on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QSortBy> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByResumenTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resumenTexto', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortByResumenTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resumenTexto', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortBySummaryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryId', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      sortBySummaryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryId', Sort.desc);
    });
  }
}

extension CachedDailySummaryRecordQuerySortThenBy on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QSortThenBy> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByColoniaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByColoniaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coloniaId', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByFecha() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByFechaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fecha', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByIsarId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByIsarIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isarId', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByResumenTexto() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resumenTexto', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenByResumenTextoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'resumenTexto', Sort.desc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenBySummaryId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryId', Sort.asc);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QAfterSortBy>
      thenBySummaryIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'summaryId', Sort.desc);
    });
  }
}

extension CachedDailySummaryRecordQueryWhereDistinct on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct> {
  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct>
      distinctByColoniaId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coloniaId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct>
      distinctByFecha({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fecha', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct>
      distinctByResumenTexto({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'resumenTexto', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct>
      distinctBySummaryId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'summaryId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<CachedDailySummaryRecord, CachedDailySummaryRecord, QDistinct>
      distinctByTopPostIds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'topPostIds');
    });
  }
}

extension CachedDailySummaryRecordQueryProperty on QueryBuilder<
    CachedDailySummaryRecord, CachedDailySummaryRecord, QQueryProperty> {
  QueryBuilder<CachedDailySummaryRecord, int, QQueryOperations>
      isarIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isarId');
    });
  }

  QueryBuilder<CachedDailySummaryRecord, String, QQueryOperations>
      coloniaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coloniaId');
    });
  }

  QueryBuilder<CachedDailySummaryRecord, String, QQueryOperations>
      fechaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fecha');
    });
  }

  QueryBuilder<CachedDailySummaryRecord, String, QQueryOperations>
      resumenTextoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'resumenTexto');
    });
  }

  QueryBuilder<CachedDailySummaryRecord, String, QQueryOperations>
      summaryIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'summaryId');
    });
  }

  QueryBuilder<CachedDailySummaryRecord, List<String>, QQueryOperations>
      topPostIdsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'topPostIds');
    });
  }
}
