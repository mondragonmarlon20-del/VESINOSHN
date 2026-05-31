import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';

class ReportReputationPolicy {
  static const int startingScore = 100;
  static const int minimumScoreToReport = 40;
  static const int keepVisiblePenalty = 15;
  static const int hidePostReward = 5;

  const ReportReputationPolicy();

  bool canReport(int reputationBase) {
    return reputationBase >= minimumScoreToReport;
  }

  int nextScoreAfterModeration({
    required int currentScore,
    required ModerationDecision decision,
  }) {
    final delta = switch (decision) {
      ModerationDecision.keepVisible => -keepVisiblePenalty,
      ModerationDecision.hidePost => hidePostReward,
    };

    return (currentScore + delta).clamp(0, 100).toInt();
  }
}
