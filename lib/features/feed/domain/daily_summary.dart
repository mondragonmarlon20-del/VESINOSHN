class DailySummary {
  const DailySummary({
    required this.id,
    required this.coloniaId,
    required this.fecha,
    required this.resumenTexto,
    required this.topPostIds,
  });

  final String id;
  final String coloniaId;
  final String fecha;
  final String resumenTexto;
  final List<String> topPostIds;
}