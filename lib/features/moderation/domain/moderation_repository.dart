import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';

abstract class ModerationRepository {
  Future<void> resolveCase({
    required String queueId,
    required String postId,
    required String reportId,
    required String reviewerUid,
    required ModerationDecision decision,
  });
}