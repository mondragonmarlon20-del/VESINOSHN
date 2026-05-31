import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/post_draft.dart';
import 'package:vecino_hn/features/posts/domain/post_draft_repository.dart';

part 'isar_post_draft_repository.g.dart';

final postDraftRepositoryProvider = Provider<PostDraftRepository>((ref) {
  return const NoOpPostDraftRepository();
});

class NoOpPostDraftRepository implements PostDraftRepository {
  const NoOpPostDraftRepository();

  @override
  Future<void> clearDraft({required String uid, required String coloniaId}) async {}

  @override
  Future<PostDraft?> fetchDraft({required String uid, required String coloniaId}) async {
    return null;
  }

  @override
  Future<void> saveDraft(PostDraft draft) async {}
}

class IsarPostDraftRepository implements PostDraftRepository {
  IsarPostDraftRepository(this._isar);

  final Isar _isar;

  @override
  Future<PostDraft?> fetchDraft({required String uid, required String coloniaId}) async {
    final key = _draftKey(uid: uid, coloniaId: coloniaId);
    final record = await _isar.cachedPostDraftRecords.filter().draftKeyEqualTo(key).findFirst();
    if (record == null) {
      return null;
    }

    return PostDraft(
      uid: record.uid,
      coloniaId: record.coloniaId,
      coloniaNombre: record.coloniaNombre,
      titulo: record.titulo,
      texto: record.texto,
      tipo: _mapCategory(record.tipo),
      urgente: record.urgente,
      updatedAt: record.updatedAt,
    );
  }

  @override
  Future<void> saveDraft(PostDraft draft) async {
    final record = CachedPostDraftRecord()
      ..draftKey = _draftKey(uid: draft.uid, coloniaId: draft.coloniaId)
      ..uid = draft.uid
      ..coloniaId = draft.coloniaId
      ..coloniaNombre = draft.coloniaNombre
      ..titulo = draft.titulo
      ..texto = draft.texto
      ..tipo = draft.tipo.name
      ..urgente = draft.urgente
      ..updatedAt = draft.updatedAt;

    await _isar.writeTxn(() async {
      await _isar.cachedPostDraftRecords.put(record);
    });
  }

  @override
  Future<void> clearDraft({required String uid, required String coloniaId}) async {
    final key = _draftKey(uid: uid, coloniaId: coloniaId);
    await _isar.writeTxn(() async {
      await _isar.cachedPostDraftRecords.filter().draftKeyEqualTo(key).deleteFirst();
    });
  }

  PostCategory _mapCategory(String value) {
    return PostCategory.values.firstWhere(
      (item) => item.name == value,
      orElse: () => PostCategory.alerta,
    );
  }
}

String _draftKey({required String uid, required String coloniaId}) {
  return '$uid|$coloniaId';
}

@collection
class CachedPostDraftRecord {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String draftKey;

  late String uid;
  late String coloniaId;
  late String coloniaNombre;
  late String titulo;
  late String texto;
  late String tipo;
  late bool urgente;
  late DateTime updatedAt;
}