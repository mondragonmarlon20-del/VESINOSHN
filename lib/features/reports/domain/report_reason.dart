enum ReportReason {
  spam,
  informacionFalsa,
  lenguajeOfensivo,
  contenidoPeligroso,
  otro,
}

extension ReportReasonLabel on ReportReason {
  String get label {
    return switch (this) {
      ReportReason.spam => 'Spam o publicidad engañosa',
      ReportReason.informacionFalsa => 'Informacion falsa',
      ReportReason.lenguajeOfensivo => 'Lenguaje ofensivo',
      ReportReason.contenidoPeligroso => 'Contenido peligroso',
      ReportReason.otro => 'Otro motivo',
    };
  }
}