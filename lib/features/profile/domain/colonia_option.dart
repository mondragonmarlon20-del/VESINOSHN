class ColoniaOption {
  const ColoniaOption({
    required this.id,
    required this.nombre,
    required this.ciudad,
    required this.depto,
    this.coloniasVecinas = const [],
  });

  final String id;
  final String nombre;
  final String ciudad;
  final String depto;
  final List<String> coloniasVecinas;
}
