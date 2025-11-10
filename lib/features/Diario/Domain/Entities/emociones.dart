// lib/features/Diario/Domain/Entities/emociones.dart

class Emociones {
  // Lógica para obtener el emoji basado en la emoción
  static String getEmoji(String emocion) {
    switch (emocion) {
      case 'Feliz':
        return '😄';
      case 'Triste':
        return '😢';
      case 'Ansioso':
        return '😟';
      case 'Enojado':
        return '😠';
      case 'Tranquilo':
        return '😌';
      default:
        return '😐';
    }
  }
}
