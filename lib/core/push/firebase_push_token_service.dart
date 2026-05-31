import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:vecino_hn/core/push/push_open_payload.dart';
import 'package:vecino_hn/core/push/push_token_service.dart';

class FirebasePushTokenService implements PushTokenService {
  FirebasePushTokenService(this._messaging);

  final FirebaseMessaging _messaging;
  bool _requestedPermission = false;

  @override
  Future<String?> getToken() async {
    if (!_requestedPermission) {
      _requestedPermission = true;
      await _messaging.requestPermission();
    }

    return _messaging.getToken();
  }

  @override
  Future<PushOpenPayload?> getInitialOpenPayload() async {
    final message = await _messaging.getInitialMessage();
    return _mapPayload(message);
  }

  @override
  Stream<String> get tokenRefreshes => _messaging.onTokenRefresh;

  @override
    Stream<PushOpenPayload> get openedPayloads => FirebaseMessaging.onMessageOpenedApp
      .map(_mapPayload)
      .where((payload) => payload != null)
      .cast<PushOpenPayload>();

  PushOpenPayload? _mapPayload(RemoteMessage? message) {
    final data = message?.data;
    if (data == null || data.isEmpty) {
      return null;
    }

    final type = data['tipo']?.trim() ?? data['type']?.trim() ?? '';
    if (type.isEmpty) {
      return null;
    }

    final postId = data['post_id']?.trim();
    return PushOpenPayload(type: type, postId: postId);
  }
}