enum PostCategory {
  alerta,
  seguridad,
  recomienda,
  clasificado,
  comunidad,
}

class CreatePostInput {
  const CreatePostInput({
    required this.uid,
    required this.coloniaId,
    required this.coloniaNombre,
    required this.autor,
    required this.titulo,
    required this.texto,
    required this.tipo,
    required this.urgente,
  });

  final String uid;
  final String coloniaId;
  final String coloniaNombre;
  final String autor;
  final String titulo;
  final String texto;
  final PostCategory tipo;
  final bool urgente;
}