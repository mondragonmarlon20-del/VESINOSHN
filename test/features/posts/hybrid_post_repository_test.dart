import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/posts/data/alert_post_policy.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';

void main() {
  test('queues post locally on recoverable create error', () async {
    final queue = _InMemoryPendingPostQueue();
    final repository = HybridPostRepository(
      remote: _FailingRemoteDataSource('unavailable'),
      pendingQueue: queue,
      alertPolicy: _RecordingAlertPostPolicy(),
    );

    final result = await repository.createPost(_input());

    expect(result.isQueued, isTrue);
    expect(queue.items, hasLength(1));
    expect(queue.items.single.input.titulo, 'Alerta local');
  });

  test('syncs queued posts and clears local queue', () async {
    final queue = _InMemoryPendingPostQueue(
      items: [
        PendingPost(
          localId: 'pending-1',
          input: _input(),
          queuedAt: DateTime(2026, 5, 26, 8),
        ),
      ],
    );
    final remote = _RecordingRemoteDataSource();
    final repository = HybridPostRepository(
      remote: remote,
      pendingQueue: queue,
      alertPolicy: _RecordingAlertPostPolicy(),
    );

    final synced = await repository.syncPendingPosts();

    expect(synced, 1);
    expect(remote.inputs, hasLength(1));
    expect(queue.items, isEmpty);
  });

  test('stops sync when recoverable error persists', () async {
    final queue = _InMemoryPendingPostQueue(
      items: [
        PendingPost(
          localId: 'pending-1',
          input: _input(),
          queuedAt: DateTime(2026, 5, 26, 8),
        ),
      ],
    );
    final repository = HybridPostRepository(
      remote: _FailingRemoteDataSource('deadline-exceeded'),
      pendingQueue: queue,
      alertPolicy: _RecordingAlertPostPolicy(),
    );

    final synced = await repository.syncPendingPosts();

    expect(synced, 0);
    expect(queue.items, hasLength(1));
  });

  test('blocks third alert inside one hour window', () async {
    final queue = _InMemoryPendingPostQueue();
    final repository = HybridPostRepository(
      remote: _RecordingRemoteDataSource(),
      pendingQueue: queue,
      alertPolicy: _FailingAlertPostPolicy(),
    );

    expect(
      () => repository.createPost(_input()),
      throwsA(
        isA<PostPolicyException>().having(
          (error) => error.message,
          'message',
          'Ya alcanzaste el maximo de 2 alertas por hora para tu colonia.',
        ),
      ),
    );
  });
}

CreatePostInput _input() {
  return const CreatePostInput(
    uid: 'uid-1',
    coloniaId: 'bo_el_centro',
    coloniaNombre: 'Bo. El Centro',
    autor: 'Marta Lopez',
    titulo: 'Alerta local',
    texto: 'Se fue la energia en la calle principal.',
    tipo: PostCategory.alerta,
    urgente: true,
  );
}

class _InMemoryPendingPostQueue implements PendingPostQueue {
  _InMemoryPendingPostQueue({List<PendingPost>? items}) : items = items ?? <PendingPost>[];

  final List<PendingPost> items;

  @override
  Future<void> enqueue(PendingPost post) async {
    items.add(post);
  }

  @override
  Future<List<PendingPost>> listPending() async {
    return [...items]..sort((left, right) => left.queuedAt.compareTo(right.queuedAt));
  }

  @override
  Future<void> remove(String localId) async {
    items.removeWhere((item) => item.localId == localId);
  }
}

class _FailingRemoteDataSource implements PostRemoteDataSource {
  _FailingRemoteDataSource(this.code);

  final String code;

  @override
  Future<void> createPost(CreatePostInput input) async {
    throw FirebaseException(plugin: 'cloud_firestore', code: code);
  }
}

class _RecordingRemoteDataSource implements PostRemoteDataSource {
  _RecordingRemoteDataSource();

  final List<CreatePostInput> inputs = <CreatePostInput>[];

  @override
  Future<void> createPost(CreatePostInput input) async {
    inputs.add(input);
  }
}

class _RecordingAlertPostPolicy implements AlertPostPolicy {
  int recordedCount = 0;

  @override
  Future<void> recordCreatedPost(CreatePostInput input) async {
    recordedCount += 1;
  }

  @override
  Future<void> validateBeforeCreate(CreatePostInput input) async {}
}

class _FailingAlertPostPolicy implements AlertPostPolicy {
  @override
  Future<void> recordCreatedPost(CreatePostInput input) async {}

  @override
  Future<void> validateBeforeCreate(CreatePostInput input) async {
    throw const PostPolicyException(
      'Ya alcanzaste el maximo de 2 alertas por hora para tu colonia.',
    );
  }
}