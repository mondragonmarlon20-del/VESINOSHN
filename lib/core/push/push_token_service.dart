import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/push/push_open_payload.dart';

final pushTokenServiceProvider = Provider<PushTokenService>((ref) {
  return const NoopPushTokenService();
});

abstract class PushTokenService {
  Future<String?> getToken();

  Future<PushOpenPayload?> getInitialOpenPayload();

  Stream<String> get tokenRefreshes;

  Stream<PushOpenPayload> get openedPayloads;
}

class NoopPushTokenService implements PushTokenService {
  const NoopPushTokenService();

  @override
  Future<String?> getToken() async {
    return null;
  }

  @override
  Future<PushOpenPayload?> getInitialOpenPayload() async {
    return null;
  }

  @override
  Stream<String> get tokenRefreshes => const Stream<String>.empty();

  @override
  Stream<PushOpenPayload> get openedPayloads => const Stream<PushOpenPayload>.empty();
}