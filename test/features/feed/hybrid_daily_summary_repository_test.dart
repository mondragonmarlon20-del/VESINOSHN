import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/feed/data/daily_summary_local_cache.dart';
import 'package:vecino_hn/features/feed/data/firestore_daily_summary_repository.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary_repository.dart';

void main() {
  test('stores remote daily summary in cache after successful read', () async {
    final cache = _FakeDailySummaryLocalCache();
    final summary = DailySummary(
      id: 'summary-1',
      coloniaId: 'bo_el_centro',
      fecha: '2026-05-25',
      resumenTexto: 'Dia tranquilo.',
      topPostIds: const ['1', '2'],
    );

    final repository = HybridDailySummaryRepository(
      remote: _StaticDailySummaryRepository(summary),
      fallback: const EmptyDailySummaryRepository(),
      cache: cache,
    );

    final result = await repository.fetchSummary(coloniaId: 'bo_el_centro');

    expect(result?.id, 'summary-1');
    expect(cache.savedSummary?.id, 'summary-1');
  });

  test('uses cached daily summary when remote read fails', () async {
    final cache = _FakeDailySummaryLocalCache(
      summary: DailySummary(
        id: 'cached-summary',
        coloniaId: 'bo_el_centro',
        fecha: '2026-05-24',
        resumenTexto: 'Resumen offline.',
        topPostIds: const ['3'],
      ),
    );

    final repository = HybridDailySummaryRepository(
      remote: _ThrowingDailySummaryRepository(),
      fallback: const EmptyDailySummaryRepository(),
      cache: cache,
    );

    final result = await repository.fetchSummary(coloniaId: 'bo_el_centro');

    expect(result?.id, 'cached-summary');
    expect(result?.resumenTexto, 'Resumen offline.');
  });
}

class _StaticDailySummaryRepository implements DailySummaryRepository {
  const _StaticDailySummaryRepository(this.summary);

  final DailySummary summary;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    return summary;
  }
}

class _ThrowingDailySummaryRepository implements DailySummaryRepository {
  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    throw Exception('offline');
  }
}

class _FakeDailySummaryLocalCache implements DailySummaryLocalCache {
  _FakeDailySummaryLocalCache({this.summary});

  DailySummary? summary;
  DailySummary? savedSummary;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    return summary;
  }

  @override
  Future<void> saveSummary(DailySummary summary) async {
    savedSummary = summary;
  }
}