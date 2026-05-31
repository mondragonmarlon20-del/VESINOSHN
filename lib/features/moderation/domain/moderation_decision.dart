enum ModerationDecision {
  keepVisible,
  hidePost,
}

extension ModerationDecisionLabels on ModerationDecision {
  String get queueStatus {
    return switch (this) {
      ModerationDecision.keepVisible => 'kept_visible',
      ModerationDecision.hidePost => 'hidden',
    };
  }

  String get postStatus {
    return switch (this) {
      ModerationDecision.keepVisible => 'published',
      ModerationDecision.hidePost => 'hidden',
    };
  }

  String get reportStatus {
    return switch (this) {
      ModerationDecision.keepVisible => 'reviewed_no_action',
      ModerationDecision.hidePost => 'reviewed_hidden',
    };
  }
}