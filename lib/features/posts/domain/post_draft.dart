import 'package:vecino_hn/features/posts/domain/create_post_input.dart';

class PostDraft {
  const PostDraft({
    required this.uid,
    required this.coloniaId,
    required this.coloniaNombre,
    required this.titulo,
    required this.texto,
    required this.tipo,
    required this.urgente,
    required this.updatedAt,
  });

  final String uid;
  final String coloniaId;
  final String coloniaNombre;
  final String titulo;
  final String texto;
  final PostCategory tipo;
  final bool urgente;
  final DateTime updatedAt;
}