class AdminAuditLogEntry {
  const AdminAuditLogEntry({
    required this.id,
    required this.actorUid,
    required this.action,
    required this.targetUid,
    required this.targetType,
    required this.summary,
    required this.createdAt,
  });

  final String id;
  final String actorUid;
  final String action;
  final String targetUid;
  final String targetType;
  final String summary;
  final DateTime createdAt;

  String get createdAtLabel {
    final difference = DateTime.now().difference(createdAt);
    if (difference.inMinutes < 1) {
      return 'Ahora';
    }
    if (difference.inMinutes < 60) {
      return 'Hace ${difference.inMinutes} min';
    }
    if (difference.inHours < 24) {
      return 'Hace ${difference.inHours} h';
    }
    return 'Hace ${difference.inDays} d';
  }
}
