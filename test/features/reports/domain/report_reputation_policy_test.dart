import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';
import 'package:vecino_hn/features/reports/domain/report_reputation_policy.dart';

void main() {
  test('blocks reporting when reputation score is too low', () {
    const policy = ReportReputationPolicy();

    expect(policy.canReport(39), isFalse);
    expect(policy.canReport(40), isTrue);
  });

  test('adjusts reputation after moderation resolution', () {
    const policy = ReportReputationPolicy();

    expect(
      policy.nextScoreAfterModeration(
        currentScore: 50,
        decision: ModerationDecision.keepVisible,
      ),
      35,
    );
    expect(
      policy.nextScoreAfterModeration(
        currentScore: 50,
        decision: ModerationDecision.hidePost,
      ),
      55,
    );
  });
}
