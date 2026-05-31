import 'package:vecino_hn/features/admin/domain/admin_audit_log_entry.dart';

abstract class AdminAuditLogRepository {
  Future<List<AdminAuditLogEntry>> fetchRecentActions({int limit = 10});

  Future<void> recordAction({
    required String actorUid,
    required String action,
    required String targetUid,
    required String targetType,
    required String summary,
    Map<String, Object?> details = const {},
  });
}
