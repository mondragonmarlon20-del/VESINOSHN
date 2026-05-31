import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/feed/data/daily_summary_local_cache.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary_repository.dart';

final dailySummaryRepositoryProvider = Provider<DailySummaryRepository>((ref) {
  return HybridDailySummaryRepository(
    remote: FirestoreDailySummaryRepository(FirebaseFirestore.instance),
    fallback: const EmptyDailySummaryRepository(),
    cache: ref.watch(dailySummaryLocalCacheProvider),
  );
});

class HybridDailySummaryRepository implements DailySummaryRepository {
  HybridDailySummaryRepository({
    required this.remote,
    required this.fallback,
    required this.cache,
  });

  final DailySummaryRepository remote;
  final DailySummaryRepository fallback;
  final DailySummaryLocalCache cache;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    final cachedSummary = await cache.fetchSummary(coloniaId: coloniaId);

    try {
      final summary = await remote.fetchSummary(coloniaId: coloniaId);
      if (summary != null) {
        await cache.saveSummary(summary);
        return summary;
      }
    } catch (_) {
      return cachedSummary ?? fallback.fetchSummary(coloniaId: coloniaId);
    }

    return cachedSummary ?? fallback.fetchSummary(coloniaId: coloniaId);
  }
}

class FirestoreDailySummaryRepository implements DailySummaryRepository {
  FirestoreDailySummaryRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    final document = await _firestore.collection('daily_summaries').doc(coloniaId).get();

    if (!document.exists) {
      return null;
    }

    final data = document.data();
    if (data == null) {
      return null;
    }

    return DailySummary(
      id: document.id,
      coloniaId: data['colonia_id'] as String? ?? coloniaId,
      fecha: data['fecha'] as String? ?? '',
      resumenTexto: data['resumen_texto'] as String? ?? '',
      topPostIds: (data['top_post_ids'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
    );
  }
}

class EmptyDailySummaryRepository implements DailySummaryRepository {
  const EmptyDailySummaryRepository();

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    return null;
  }
}