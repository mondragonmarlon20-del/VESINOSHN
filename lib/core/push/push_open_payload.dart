class PushOpenPayload {
  const PushOpenPayload({
    required this.type,
    this.postId,
  });

  final String type;
  final String? postId;
}

String routeForPushOpen(PushOpenPayload payload) {
  final normalizedType = payload.type.trim().toLowerCase();
  final normalizedPostId = payload.postId?.trim();

  if (normalizedPostId != null && normalizedPostId.isNotEmpty) {
    if (normalizedType == 'moderacion_resuelta') {
      return '/feed?postId=$normalizedPostId&focusSource=moderationResolution';
    }

    if (normalizedType.startsWith('alerta_critica')) {
      return '/feed?postId=$normalizedPostId&focusSource=alert';
    }
  }

  if (normalizedType == 'resumen_diario') {
    return '/feed';
  }

  return '/notifications';
}
