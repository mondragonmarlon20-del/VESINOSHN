class UserProfile {
  const UserProfile({
    required this.uid,
    this.nombre,
    this.apellido,
    this.coloniaId,
    this.coloniaNombre,
    this.ciudad,
    this.depto,
    this.nivelVerificacion,
    this.rol,
    this.estadoCuenta,
    this.reputacionBase,
  });

  final String uid;
  final String? nombre;
  final String? apellido;
  final String? coloniaId;
  final String? coloniaNombre;
  final String? ciudad;
  final String? depto;
  final String? nivelVerificacion;
  final String? rol;
  final String? estadoCuenta;
  final int? reputacionBase;

  String get normalizedVerificationLevel => nivelVerificacion?.trim().toLowerCase() ?? 'none';

  bool get canRequestDocumentReview =>
      normalizedVerificationLevel == 'none' || normalizedVerificationLevel == 'telefono';

  String get verificationBadgeLabel {
    return switch (normalizedVerificationLevel) {
      'recibo_aprobado' => 'Verificacion aprobada',
      'recibo_pendiente' => 'Verificacion en revision',
      'telefono' => 'Verificado por telefono',
      _ => 'Sin verificacion',
    };
  }

  UserProfile copyWith({
    String? nombre,
    String? apellido,
    String? coloniaId,
    String? coloniaNombre,
    String? ciudad,
    String? depto,
    String? nivelVerificacion,
    String? rol,
    String? estadoCuenta,
    int? reputacionBase,
  }) {
    return UserProfile(
      uid: uid,
      nombre: nombre ?? this.nombre,
      apellido: apellido ?? this.apellido,
      coloniaId: coloniaId ?? this.coloniaId,
      coloniaNombre: coloniaNombre ?? this.coloniaNombre,
      ciudad: ciudad ?? this.ciudad,
      depto: depto ?? this.depto,
      nivelVerificacion: nivelVerificacion ?? this.nivelVerificacion,
      rol: rol ?? this.rol,
      estadoCuenta: estadoCuenta ?? this.estadoCuenta,
      reputacionBase: reputacionBase ?? this.reputacionBase,
    );
  }

  String get normalizedEstadoCuenta => estadoCuenta?.trim().toLowerCase() ?? 'activa';

  bool get canCreatePosts => normalizedEstadoCuenta == 'activa';

  bool get canInteract => !{'suspendida', 'baneada'}.contains(normalizedEstadoCuenta);

  int get normalizedReputationBase => reputacionBase ?? 100;

  String? get createPostRestrictionMessage {
    return switch (normalizedEstadoCuenta) {
      'limitada' => 'Tu cuenta esta limitada. No puedes publicar por ahora.',
      'suspendida' => 'Tu cuenta esta suspendida. No puedes publicar por ahora.',
      'baneada' => 'Tu cuenta esta baneada. No puedes usar esta accion.',
      _ => null,
    };
  }

  String? get interactionRestrictionMessage {
    return switch (normalizedEstadoCuenta) {
      'suspendida' => 'Tu cuenta esta suspendida. No puedes interactuar por ahora.',
      'baneada' => 'Tu cuenta esta baneada. No puedes usar esta accion.',
      _ => null,
    };
  }
}