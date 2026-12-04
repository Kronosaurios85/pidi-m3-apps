// Generado desde tokens/pidi-tokens.json v1.0.0 con tools/generar_temas.py. No editar a mano.

/// Espaciado PIDI en múltiplos de 4 px lógicos.
abstract final class PidiSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Radios de esquina PIDI.
abstract final class PidiRadius {
  /// Controles: botones, segmentados, buscador, campos y chips.
  static const double control = 4;
  static const double none = 0;
  static const double extraSmall = 4;
  static const double small = 8;
  static const double medium = 12;
  static const double large = 16;
  static const double extraLarge = 28;
}

/// Medidas de interacción y accesibilidad PIDI.
abstract final class PidiDimens {
  static const double minTouchTarget = 48;
  static const double controlHeight = 40;
  static const double textFieldHeight = 40;
  static const double focusWidth = 2;
}
