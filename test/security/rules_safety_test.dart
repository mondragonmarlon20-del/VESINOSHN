import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('firestore and storage rules keep restricted MVP boundaries', () {
    final firestoreRules = File('firestore.rules').readAsStringSync();
    final storageRules = File('storage.rules').readAsStringSync();

    expect(firestoreRules, contains('match /{document=**} {'),);
    expect(firestoreRules, contains('allow read, write: if false;'));
    expect(firestoreRules, contains("rol in ['admin', 'moderador']"));
    expect(firestoreRules, contains("request.resource.data.nivel_verificacion == 'recibo_pendiente'"));
    expect(firestoreRules, contains('match /admin_audit_logs/{logId} {'));
    expect(firestoreRules, contains("allow read: if isModerator();"));
    expect(firestoreRules, contains("allow read: if isOwnNotification();"));
    expect(firestoreRules, contains("function isValidModeratorUserUpdate() {"));
    expect(firestoreRules, contains("changedKeys.hasOnly(['nivel_verificacion', 'estado_cuenta', 'reputacion_base', 'actualizado'])"));
    expect(firestoreRules, contains("request.resource.data.reputacion_base is int"));

    expect(storageRules, contains('match /user_uploads/{uid}/{allPaths=**}'));
    expect(storageRules, contains('match /post_uploads/{uid}/{allPaths=**}'));
    expect(storageRules, contains('match /{allPaths=**} {'));
    expect(storageRules, contains('allow read, write: if false;'));
    expect(storageRules, contains('request.resource.size < 10 * 1024 * 1024'));
    expect(storageRules, contains("request.resource.contentType in ['image/jpeg', 'image/png', 'image/webp']"));
  });
}