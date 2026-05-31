import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/core/push/push_open_payload.dart';

void main() {
  test('routes moderation resolution pushes to focused moderation result', () {
    const payload = PushOpenPayload(
      type: 'moderacion_resuelta',
      postId: 'post-1',
    );

    expect(
      routeForPushOpen(payload),
      '/feed?postId=post-1&focusSource=moderationResolution',
    );
  });

  test('routes critical alert pushes to focused alert feed', () {
    const payload = PushOpenPayload(
      type: 'alerta_critica_actualizacion',
      postId: 'post-2',
    );

    expect(
      routeForPushOpen(payload),
      '/feed?postId=post-2&focusSource=alert',
    );
  });

  test('falls back to notifications when no routable post is present', () {
    const payload = PushOpenPayload(type: 'verificacion');

    expect(routeForPushOpen(payload), '/notifications');
  });

  test('routes daily summary pushes to feed', () {
    const payload = PushOpenPayload(type: 'resumen_diario');

    expect(routeForPushOpen(payload), '/feed');
  });
}

