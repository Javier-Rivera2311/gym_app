import '../models/rutina.dart';

final List<Rutina> rutinasGuardadas = [
  const Rutina(nombre: 'Full Body A', ejercicios: 8, tiempo: '45 min'),
  const Rutina(nombre: 'Cardio HIIT', ejercicios: 6, tiempo: '30 min'),
  const Rutina(nombre: 'Upper Body', ejercicios: 10, tiempo: '50 min'),
];

const Rutina rutinaHoy = Rutina(
  nombre: 'Full Body A',
  ejercicios: 8,
  tiempo: '45 min',
  esHoy: true,
);
