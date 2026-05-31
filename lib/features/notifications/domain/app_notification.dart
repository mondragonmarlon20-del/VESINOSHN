class AppNotification {
  const AppNotification({
    required this.id,
    required this.uid,
    required this.tipo,
    required this.postId,
    required this.coloniaId,
    required this.titulo,
    required this.cuerpo,
    required this.prioridad,
    required this.leida,
    required this.createdAt,
    required this.createdAtLabel,
  });

  final String id;
  final String uid;
  final String tipo;
  final String? postId;
  final String? coloniaId;
  final String titulo;
  final String cuerpo;
  final String prioridad;
  final bool leida;
  final DateTime createdAt;
  final String createdAtLabel;

  bool get isCriticalAlert {
    final normalizedType = tipo.trim().toLowerCase();
    final normalizedPriority = prioridad.trim().toLowerCase();
    return normalizedType.startsWith('alerta_critica') || normalizedPriority == 'alta';
  }

  bool get isModerationResolution => tipo.trim().toLowerCase() == 'moderacion_resuelta';

  bool get canOpenModerationResolutionFeed {
    if (!isModerationResolution || (postId ?? '').isEmpty) {
      return false;
    }

    return moderationOutcomeLabel == 'Visible tras revision';
  }

  String? get moderationOutcomeLabel {
    if (!isModerationResolution) {
      return null;
    }

    final combinedText = '${titulo.trim().toLowerCase()} ${cuerpo.trim().toLowerCase()}';
    if (combinedText.contains('sigue visible') ||
        combinedText.contains('mantuvo visible') ||
        combinedText.contains('mantenerla visible')) {
      return 'Visible tras revision';
    }

    if (combinedText.contains('ocult') || combinedText.contains('retir')) {
      return 'Ocultada del feed';
    }

    return 'Resolucion aplicada';
  }

  String get priorityLabel {
    return switch (prioridad.trim().toLowerCase()) {
      'alta' => 'Alta prioridad',
      'media' => 'Prioridad media',
      _ => 'Prioridad normal',
    };
  }

  String get typeLabel {
    final normalizedType = tipo.trim().toLowerCase();
    if (normalizedType.startsWith('alerta_critica')) {
      return 'Alerta critica';
    }

    return switch (normalizedType) {
      'moderacion_resuelta' => 'Moderacion',
      'resumen_diario' => 'Resumen diario',
      'verificacion' => 'Verificacion',
      _ => 'Notificacion',
    };
  }

  String? get alertStageLabel {
    if (!isCriticalAlert) {
      return null;
    }

    final normalizedType = tipo.trim().toLowerCase();
    final normalizedTitle = titulo.trim().toLowerCase();
    final normalizedBody = cuerpo.trim().toLowerCase();
    final combinedText = '$normalizedTitle $normalizedBody';

    if (normalizedType.contains('cierre') || normalizedType.contains('cerr')) {
      return 'Cierre';
    }

    if (normalizedType.contains('actual')) {
      return 'Actualizacion';
    }

    if (normalizedType.contains('confirm')) {
      return 'Confirmada';
    }

    if (combinedText.contains('cerrad') ||
        combinedText.contains('cerrad') ||
        combinedText.contains('resuelt')) {
      return 'Cierre';
    }

    if (combinedText.contains('actualizacion')) {
      return 'Actualizacion';
    }

    if (combinedText.contains('confirmad')) {
      return 'Confirmada';
    }

    return 'Seguimiento';
  }
}