import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/features/profile/domain/profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return InMemoryProfileRepository();
});

class InMemoryProfileRepository implements ProfileRepository {
  InMemoryProfileRepository([Map<String, UserProfile>? entries])
      : _profiles = entries ?? <String, UserProfile>{};

  final Map<String, UserProfile> _profiles;

  @override
  Future<UserProfile?> fetchByUid(String uid) async {
    return _profiles[uid];
  }

  @override
  Future<List<UserProfile>> fetchPendingVerificationRequests() async {
    final items = _profiles.values
        .where((profile) => profile.normalizedVerificationLevel == 'recibo_pendiente')
        .toList();
    items.sort((left, right) {
      final leftName = '${left.nombre ?? ''} ${left.apellido ?? ''}'.trim().toLowerCase();
      final rightName = '${right.nombre ?? ''} ${right.apellido ?? ''}'.trim().toLowerCase();
      return leftName.compareTo(rightName);
    });
    return items;
  }

  @override
  Future<List<UserProfile>> fetchAdminManageableProfiles() async {
    final items = _profiles.values
        .where((profile) => (profile.rol?.trim().toLowerCase() ?? 'vecino') != 'admin')
        .toList();
    items.sort((left, right) {
      final leftName = '${left.nombre ?? ''} ${left.apellido ?? ''}'.trim().toLowerCase();
      final rightName = '${right.nombre ?? ''} ${right.apellido ?? ''}'.trim().toLowerCase();
      return leftName.compareTo(rightName);
    });
    return items;
  }

  @override
  Future<void> approveVerificationRequest({required String uid}) async {
    final profile = _profiles[uid];
    if (profile == null) {
      return;
    }

    _profiles[uid] = profile.copyWith(nivelVerificacion: 'recibo_aprobado');
  }

  @override
  Future<void> updateAccountState({required String uid, required String estadoCuenta}) async {
    final profile = _profiles[uid];
    if (profile == null) {
      return;
    }

    _profiles[uid] = profile.copyWith(estadoCuenta: estadoCuenta);
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    _profiles[profile.uid] = profile;
  }

  @override
  Future<void> savePushToken({required String uid, required String token}) async {}
}

class FirestoreProfileRepository implements ProfileRepository {
  FirestoreProfileRepository(this._firestore);

  final FirebaseFirestore _firestore;

  UserProfile _mapProfile(String uid, Map<String, dynamic> data) {
    return UserProfile(
      uid: uid,
      nombre: data['nombre'] as String?,
      apellido: data['apellido'] as String?,
      coloniaId: data['colonia_id'] as String?,
      coloniaNombre: data['colonia_nombre'] as String?,
      ciudad: data['ciudad'] as String?,
      depto: data['depto'] as String?,
      nivelVerificacion: data['nivel_verificacion'] as String?,
      rol: data['rol'] as String?,
      estadoCuenta: data['estado_cuenta'] as String?,
      reputacionBase: (data['reputacion_base'] as num?)?.toInt(),
    );
  }

  @override
  Future<UserProfile?> fetchByUid(String uid) async {
    try {
      final snapshot = await _firestore.collection('users').doc(uid).get();
      final data = snapshot.data();

      if (data == null) {
        return null;
      }

      return _mapProfile(uid, data);
    } on FirebaseException catch (error) {
      if (error.code == 'permission-denied') {
        return null;
      }

      rethrow;
    }
  }

  @override
  Future<List<UserProfile>> fetchPendingVerificationRequests() async {
    final snapshot = await _firestore
        .collection('users')
        .where('nivel_verificacion', isEqualTo: 'recibo_pendiente')
        .get();

    final items = snapshot.docs
        .map((doc) => _mapProfile(doc.id, doc.data()))
        .toList();
    items.sort((left, right) {
      final leftName = '${left.nombre ?? ''} ${left.apellido ?? ''}'.trim().toLowerCase();
      final rightName = '${right.nombre ?? ''} ${right.apellido ?? ''}'.trim().toLowerCase();
      return leftName.compareTo(rightName);
    });
    return items;
  }

  @override
  Future<List<UserProfile>> fetchAdminManageableProfiles() async {
    final snapshot = await _firestore.collection('users').get();

    final items = snapshot.docs
        .map((doc) => _mapProfile(doc.id, doc.data()))
        .where((profile) => (profile.rol?.trim().toLowerCase() ?? 'vecino') != 'admin')
        .toList();
    items.sort((left, right) {
      final leftName = '${left.nombre ?? ''} ${left.apellido ?? ''}'.trim().toLowerCase();
      final rightName = '${right.nombre ?? ''} ${right.apellido ?? ''}'.trim().toLowerCase();
      return leftName.compareTo(rightName);
    });
    return items;
  }

  @override
  Future<void> approveVerificationRequest({required String uid}) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'nivel_verificacion': 'recibo_aprobado',
      'actualizado': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> updateAccountState({required String uid, required String estadoCuenta}) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'estado_cuenta': estadoCuenta,
      'actualizado': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final document = _firestore.collection('users').doc(profile.uid);
    final payload = <String, Object?>{
      'uid': profile.uid,
      'nombre': profile.nombre,
      'apellido': profile.apellido,
      'colonia_id': profile.coloniaId,
      'ciudad': profile.ciudad,
      'depto': profile.depto,
      'actualizado': FieldValue.serverTimestamp(),
      'ultimo_login': FieldValue.serverTimestamp(),
    };

    if (profile.coloniaNombre != null && profile.coloniaNombre!.isNotEmpty) {
      payload['colonia_nombre'] = profile.coloniaNombre;
    }

    if (profile.nivelVerificacion != null && profile.nivelVerificacion!.isNotEmpty) {
      payload['nivel_verificacion'] = profile.nivelVerificacion;
    }

    if (profile.reputacionBase != null) {
      payload['reputacion_base'] = profile.reputacionBase;
    }

    try {
      await document.update(payload);
    } on FirebaseException catch (error) {
      if (error.code != 'not-found') {
        rethrow;
      }

      await document.set({
        ...payload,
        'creado': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }

  @override
  Future<void> savePushToken({required String uid, required String token}) async {
    if (token.trim().isEmpty) {
      return;
    }

    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'push_tokens': FieldValue.arrayUnion([token.trim()]),
      'actualizado': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}