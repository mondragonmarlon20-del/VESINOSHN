class FeedPost {
  const FeedPost({
    required this.id,
    required this.coloniaId,
    required this.coloniaNombre,
    required this.tipo,
    required this.titulo,
    required this.descripcion,
    required this.autor,
    required this.urgente,
    required this.createdAt,
    required this.createdAtLabel,
    this.status = FeedPostStatus.published,
    this.pendingLocalId,
  });

  final String id;
  final String coloniaId;
  final String coloniaNombre;
  final FeedPostType tipo;
  final String titulo;
  final String descripcion;
  final String autor;
  final bool urgente;
  final DateTime createdAt;
  final String createdAtLabel;
  final FeedPostStatus status;
  final String? pendingLocalId;

  bool get isPendingSync => status == FeedPostStatus.pendingSync;
}

enum FeedPostStatus {
  published,
  pendingSync,
}

enum FeedPostType {
  alerta,
  seguridad,
  recomienda,
  clasificado,
  comunidad,
}
