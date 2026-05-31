import 'package:vecino_hn/features/posts/domain/create_post_input.dart';

class PendingPost {
  const PendingPost({
    required this.localId,
    required this.input,
    required this.queuedAt,
  });

  final String localId;
  final CreatePostInput input;
  final DateTime queuedAt;
}