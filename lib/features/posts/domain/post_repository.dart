import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';

abstract class PostRepository {
  Future<PostCreateResult> createPost(CreatePostInput input);

  Future<int> syncPendingPosts();
}