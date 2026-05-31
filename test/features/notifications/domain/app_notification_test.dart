import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/notifications/domain/app_notification.dart';

void main() {
  test('labels daily summary notification type clearly', () {
    final notification = AppNotification(
      id: 'n1',
      uid: 'u1',
      tipo: 'resumen_diario',
      postId: null,
      coloniaId: 'bo_el_centro',
      titulo: 'Resumen diario disponible',
      cuerpo: 'Tu resumen de hoy ya esta listo.',
      prioridad: 'normal',
      leida: false,
      createdAt: DateTime(2026, 5, 30, 12, 0),
      createdAtLabel: 'Ahora',
    );

    expect(notification.typeLabel, 'Resumen diario');
  });
}
