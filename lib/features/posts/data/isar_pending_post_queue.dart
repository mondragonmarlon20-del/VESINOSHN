import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';

part 'isar_pending_post_queue.g.dart';

final pendingPostQueueProvider = Provider<PendingPostQueue>((ref) {
  return const NoOpPendingPostQueue();
});

class NoOpPendingPostQueue implements PendingPostQueue {
  const NoOpPendingPostQueue();

  @override
  Future<void> enqueue(PendingPost post) async {}

  @override
  Future<List<PendingPost>> listPending() async {
    return const [];
  }

  @override
  Future<void> remove(String localId) async {}
}

class IsarPendingPostQueue implements PendingPostQueue {
  IsarPendingPostQueue(this._isar);

  final Isar _isar;

  @override
  Future<void> enqueue(PendingPost post) async {
    final record = CachedPendingPostRecord()
      ..localId = post.localId
      ..uid = post.input.uid
      ..coloniaId = post.input.coloniaId
      ..coloniaNombre = post.input.coloniaNombre
      ..autor = post.input.autor
      ..titulo = post.input.titulo
      ..texto = post.input.texto
      ..tipo = post.input.tipo.name
      ..urgente = post.input.urgente
      ..queuedAt = post.queuedAt;

    await _isar.writeTxn(() async {
      await _isar.cachedPendingPostRecords.put(record);
    });
  }

  @override
  Future<List<PendingPost>> listPending() async {
    final records = await _isar.cachedPendingPostRecords.where().sortByQueuedAt().findAll();
    return records
        .map(
          (record) => PendingPost(
            localId: record.localId,
            queuedAt: record.queuedAt,
            input: CreatePostInput(
              uid: record.uid,
              coloniaId: record.coloniaId,
              coloniaNombre: record.coloniaNombre,
              autor: record.autor,
              titulo: record.titulo,
              texto: record.texto,
              tipo: _mapCategory(record.tipo),
              urgente: record.urgente,
            ),
          ),
        )
        .toList();
  }

  @override
  Future<void> remove(String localId) async {
    await _isar.writeTxn(() async {
      await _isar.cachedPendingPostRecords.filter().localIdEqualTo(localId).deleteFirst();
    });
  }

  PostCategory _mapCategory(String value) {
    return PostCategory.values.firstWhere(
      (item) => item.name == value,
      orElse: () => PostCategory.alerta,
    );
  }
}

@collection
class CachedPendingPostRecord {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String localId;

  @Index()
  late DateTime queuedAt;

  late String uid;
  late String coloniaId;
  late String coloniaNombre;
  late String autor;
  late String titulo;
  late String texto;
  late String tipo;
  late bool urgente;
}