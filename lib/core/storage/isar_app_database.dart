import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vecino_hn/features/feed/data/daily_summary_local_cache.dart';
import 'package:vecino_hn/features/feed/data/feed_local_cache.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/data/isar_post_draft_repository.dart';

const _databaseName = 'vecino_hn';

Future<Isar?> openAppDatabase() async {
  final existing = Isar.getInstance(_databaseName);
  if (existing != null) {
    return existing;
  }

  try {
    final directory = await getApplicationSupportDirectory();
    return Isar.open(
      [
        CachedFeedPostRecordSchema,
        CachedDailySummaryRecordSchema,
        CachedPendingPostRecordSchema,
        CachedPostDraftRecordSchema,
      ],
      directory: directory.path,
      name: _databaseName,
    );
  } catch (_) {
    return null;
  }
}