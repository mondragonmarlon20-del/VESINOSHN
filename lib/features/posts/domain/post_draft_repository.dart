import 'package:vecino_hn/features/posts/domain/post_draft.dart';

abstract class PostDraftRepository {
  Future<PostDraft?> fetchDraft({
    required String uid,
    required String coloniaId,
  });

  Future<void> saveDraft(PostDraft draft);

  Future<void> clearDraft({
    required String uid,
    required String coloniaId,
  });
}