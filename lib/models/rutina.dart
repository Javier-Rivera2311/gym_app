class Rutina {
  final String nombre;
  final int ejercicios;
  final String tiempo;
  final bool esHoy;

  const Rutina({
    required this.nombre,
    required this.ejercicios,
    required this.tiempo,
    this.esHoy = false,
  });
}
