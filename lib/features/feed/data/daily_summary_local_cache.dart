import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';

part 'daily_summary_local_cache.g.dart';

final dailySummaryLocalCacheProvider = Provider<DailySummaryLocalCache>((ref) {
  return const NoOpDailySummaryLocalCache();
});

abstract class DailySummaryLocalCache {
  Future<DailySummary?> fetchSummary({required String coloniaId});

  Future<void> saveSummary(DailySummary summary);
}

class NoOpDailySummaryLocalCache implements DailySummaryLocalCache {
  const NoOpDailySummaryLocalCache();

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    return null;
  }

  @override
  Future<void> saveSummary(DailySummary summary) async {}
}

class IsarDailySummaryLocalCache implements DailySummaryLocalCache {
  IsarDailySummaryLocalCache(this._isar);

  final Isar _isar;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    final record = await _isar.cachedDailySummaryRecords
        .filter()
        .coloniaIdEqualTo(coloniaId)
        .findFirst();

    if (record == null) {
      return null;
    }

    return DailySummary(
      id: record.summaryId,
      coloniaId: record.coloniaId,
      fecha: record.fecha,
      resumenTexto: record.resumenTexto,
      topPostIds: record.topPostIds,
    );
  }

  @override
  Future<void> saveSummary(DailySummary summary) async {
    final record = CachedDailySummaryRecord()
      ..coloniaId = summary.coloniaId
      ..summaryId = summary.id
      ..fecha = summary.fecha
      ..resumenTexto = summary.resumenTexto
      ..topPostIds = summary.topPostIds;

    await _isar.writeTxn(() async {
      await _isar.cachedDailySummaryRecords.put(record);
    });
  }
}

@collection
class CachedDailySummaryRecord {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String coloniaId;

  late String summaryId;
  late String fecha;
  late String resumenTexto;
  late List<String> topPostIds;
}