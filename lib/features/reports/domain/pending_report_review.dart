class PendingReportReview {
  const PendingReportReview({
    required this.uid,
    required this.postId,
    required this.postTitle,
    required this.coloniaNombre,
    required this.createdAt,
  });

  final String uid;
  final String postId;
  final String postTitle;
  final String coloniaNombre;
  final DateTime createdAt;

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'post_id': postId,
      'post_title': postTitle,
      'colonia_nombre': coloniaNombre,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static PendingReportReview? fromJson(Map<String, dynamic> json) {
    final uid = json['uid'] as String?;
    final postId = json['post_id'] as String?;
    final postTitle = json['post_title'] as String?;
    final coloniaNombre = json['colonia_nombre'] as String?;
    final createdAt = DateTime.tryParse(json['created_at'] as String? ?? '');
    if (uid == null || postId == null || postTitle == null || coloniaNombre == null || createdAt == null) {
      return null;
    }

    return PendingReportReview(
      uid: uid,
      postId: postId,
      postTitle: postTitle,
      coloniaNombre: coloniaNombre,
      createdAt: createdAt,
    );
  }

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