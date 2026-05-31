import 'package:vecino_hn/features/moderation/domain/moderation_queue_item.dart';

abstract class ModerationQueueRepository {
  Future<List<ModerationQueueItem>> fetchQueue();
}