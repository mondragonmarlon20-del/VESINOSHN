import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/profile/domain/colonia_option.dart';
import 'package:vecino_hn/features/profile/domain/colonia_repository.dart';

final coloniaRepositoryProvider = Provider<ColoniaRepository>((ref) {
  return HybridColoniaRepository(
    remote: FirestoreColoniaRepository(FirebaseFirestore.instance),
    fallback: const SeedColoniaRepository(),
  );
});

class HybridColoniaRepository implements ColoniaRepository {
  HybridColoniaRepository({
    required this.remote,
    required this.fallback,
  });

  final ColoniaRepository remote;
  final ColoniaRepository fallback;

  @override
  Future<List<ColoniaOption>> fetchColonias() async {
    try {
      final remoteItems = await remote.fetchColonias();
      if (remoteItems.isNotEmpty) {
        return remoteItems;
      }
    } catch (_) {
      // The app keeps the pilot colonias available while backend data is empty.
    }

    return fallback.fetchColonias();
  }

  @override
  Future<ColoniaOption?> fetchById(String coloniaId) async {
    try {
      final remoteItem = await remote.fetchById(coloniaId);
      if (remoteItem != null) {
        return remoteItem;
      }
    } catch (_) {
      // The app keeps the pilot colonias available while backend data is empty.
    }

    return fallback.fetchById(coloniaId);
  }
}

class FirestoreColoniaRepository implements ColoniaRepository {
  FirestoreColoniaRepository(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<List<ColoniaOption>> fetchColonias() async {
    final snapshot = await _firestore
        .collection('colonias')
        .where('activa', isEqualTo: true)
        .orderBy('nombre')
        .limit(50)
        .get();

    return snapshot.docs
        .map(
          _mapDocument,
        )
        .toList();
  }

  @override
  Future<ColoniaOption?> fetchById(String coloniaId) async {
    final document = await _firestore.collection('colonias').doc(coloniaId).get();
    if (!document.exists) {
      return null;
    }

    return _mapDocument(document);
  }

  ColoniaOption _mapDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? const <String, dynamic>{};

    return ColoniaOption(
      id: doc.id,
      nombre: data['nombre'] as String? ?? 'Colonia',
      ciudad: data['ciudad'] as String? ?? '',
      depto: data['depto'] as String? ?? '',
      coloniasVecinas: (data['colonias_vecinas'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
    );
  }
}

class SeedColoniaRepository implements ColoniaRepository {
  const SeedColoniaRepository();

  static const _items = [
    ColoniaOption(
      id: 'bo_el_centro',
      nombre: 'Bo. El Centro',
      ciudad: 'Trojes',
      depto: 'El Paraiso',
      coloniasVecinas: ['bo_san_rafael', 'bo_las_flores'],
    ),
    ColoniaOption(
      id: 'bo_san_rafael',
      nombre: 'Bo. San Rafael',
      ciudad: 'Trojes',
      depto: 'El Paraiso',
      coloniasVecinas: ['bo_el_centro'],
    ),
    ColoniaOption(
      id: 'bo_las_flores',
      nombre: 'Bo. Las Flores',
      ciudad: 'Trojes',
      depto: 'El Paraiso',
      coloniasVecinas: ['bo_el_centro'],
    ),
  ];

  @override
  Future<List<ColoniaOption>> fetchColonias() async {
    return _items;
  }

  @override
  Future<ColoniaOption?> fetchById(String coloniaId) async {
    for (final item in _items) {
      if (item.id == coloniaId) {
        return item;
      }
    }

    return null;
  }
}
