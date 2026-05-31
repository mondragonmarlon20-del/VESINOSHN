import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/posts/data/alert_post_policy.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';
import 'package:vecino_hn/features/posts/domain/post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';

final postRepositoryProvider = Provider<PostRepository>((ref) {
  return HybridPostRepository(
    remote: FirestorePostRemoteDataSource(FirebaseFirestore.instance),
    pendingQueue: ref.watch(pendingPostQueueProvider),
    alertPolicy: ref.watch(alertPostPolicyProvider),
  );
});

abstract class PostRemoteDataSource {
  Future<void> createPost(CreatePostInput input);
}

class HybridPostRepository implements PostRepository {
  HybridPostRepository({
    required this.remote,
    required this.pendingQueue,
    required this.alertPolicy,
  });

  final PostRemoteDataSource remote;
  final PendingPostQueue pendingQueue;
  final AlertPostPolicy alertPolicy;

  @override
  Future<PostCreateResult> createPost(CreatePostInput input) async {
    await alertPolicy.validateBeforeCreate(input);

    try {
      await remote.createPost(input);
      await alertPolicy.recordCreatedPost(input);
      return const PostCreateResult.published();
    } on FirebaseException catch (error) {
      if (!_isRecoverableWriteError(error)) {
        rethrow;
      }

      await pendingQueue.enqueue(
        PendingPost(
          localId: _buildLocalId(input.uid),
          input: input,
          queuedAt: DateTime.now(),
        ),
      );
      await alertPolicy.recordCreatedPost(input);

      return const PostCreateResult.queued();
    }
  }

  @override
  Future<int> syncPendingPosts() async {
    final pendingPosts = await pendingQueue.listPending();
    var synced = 0;

    for (final post in pendingPosts) {
      try {
        await alertPolicy.validateBeforeCreate(post.input);
        await remote.createPost(post.input);
        await pendingQueue.remove(post.localId);
        synced += 1;
      } on FirebaseException catch (error) {
        if (_isRecoverableWriteError(error)) {
          break;
        }

        break;
      } catch (_) {
        break;
      }
    }

    return synced;
  }

  bool _isRecoverableWriteError(FirebaseException error) {
    return error.code == 'unavailable' ||
        error.code == 'deadline-exceeded' ||
        error.code == 'aborted';
  }

  String _buildLocalId(String uid) {
    return '$uid-${DateTime.now().microsecondsSinceEpoch}';
  }
}

class FirestorePostRemoteDataSource implements PostRemoteDataSource {
  FirestorePostRemoteDataSource(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<void> createPost(CreatePostInput input) async {
    final document = _firestore.collection('posts').doc();
    final now = FieldValue.serverTimestamp();

    await document.set({
      'uid': input.uid,
      'colonia_id': input.coloniaId,
      'colonia_nombre': input.coloniaNombre,
      'tipo': input.tipo.name,
      'subtipo': null,
      'titulo': input.titulo.trim(),
      'texto': input.texto.trim(),
      'texto_normalizado': input.texto.trim().toLowerCase(),
      'foto_url': null,
      'thumb_url': null,
      'autor': input.autor,
      'likes_count': 0,
      'comentarios_count': 0,
      'reportes_count': 0,
      'estado': 'published',
      'prioridad': input.urgente ? 'alta' : 'normal',
      'anonimo_controlado': false,
      'urgente': input.urgente,
      'destacado': false,
      'moderado_por_ia': false,
      'moderado_manual': false,
      'created_at': now,
      'updated_at': now,
    });
  }
}