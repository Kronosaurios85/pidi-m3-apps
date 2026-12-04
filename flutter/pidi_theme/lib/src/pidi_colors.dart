// Generado desde tokens/pidi-tokens.json v1.1.0 con tools/generar_temas.py. No editar a mano.
import 'package:material_ui/material_ui.dart';

const ColorScheme pidiLightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFFC5A989),
  onPrimary: Color(0xFF262626),
  primaryContainer: Color(0xFFEEE5DC),
  onPrimaryContainer: Color(0xFF453B30),
  secondary: Color(0xFF454247),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE5E1E7),
  onSecondaryContainer: Color(0xFF181719),
  tertiary: Color(0xFFDDD4CE),
  onTertiary: Color(0xFF262626),
  tertiaryContainer: Color(0xFFF5F2F0),
  onTertiaryContainer: Color(0xFF4D4A48),
  error: Color(0xFFAA1700),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFDBD0),
  onErrorContainer: Color(0xFF351000),
  surface: Color(0xFFFAFAFA),
  onSurface: Color(0xFF262626),
  onSurfaceVariant: Color(0xFF575453),
  outline: Color(0xFF4E5357),
  outlineVariant: Color(0xFFC5C9CC),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFF121212),
  onInverseSurface: Color(0xFFF4F0EF),
  inversePrimary: Color(0xFFC5A989),
  surfaceTint: Color(0xFFC5A989),
  surfaceDim: Color(0xFFDDD9D8),
  surfaceBright: Color(0xFFFAFAFA),
  surfaceContainerLowest: Color(0xFFFFFFFF),
  surfaceContainerLow: Color(0xFFF6F3F2),
  surfaceContainer: Color(0xFFF1EDEC),
  surfaceContainerHigh: Color(0xFFEBE7E6),
  surfaceContainerHighest: Color(0xFFE5E2E0),
  primaryFixed: Color(0xFFFCDEBC),
  onPrimaryFixed: Color(0xFF271900),
  primaryFixedDim: Color(0xFFDFC2A1),
  onPrimaryFixedVariant: Color(0xFF584327),
  secondaryFixed: Color(0xFFE5E1E7),
  onSecondaryFixed: Color(0xFF1D1B1F),
  secondaryFixedDim: Color(0xFFC9C5CB),
  onSecondaryFixedVariant: Color(0xFF49464B),
  tertiaryFixed: Color(0xFFEAE1DB),
  onTertiaryFixed: Color(0xFF201A16),
  tertiaryFixedDim: Color(0xFFCEC5BF),
  onTertiaryFixedVariant: Color(0xFF4D4540),
);

const ColorScheme pidiDarkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFFDFC2A1),
  onPrimary: Color(0xFF402D12),
  primaryContainer: Color(0xFF584327),
  onPrimaryContainer: Color(0xFFFCDEBC),
  secondary: Color(0xFFC9C5CB),
  onSecondary: Color(0xFF322F34),
  secondaryContainer: Color(0xFF49464B),
  onSecondaryContainer: Color(0xFFE5E1E7),
  tertiary: Color(0xFFCEC5BF),
  onTertiary: Color(0xFF362F2A),
  tertiaryContainer: Color(0xFF4D4540),
  onTertiaryContainer: Color(0xFFEAE1DB),
  error: Color(0xFFFFB49F),
  onError: Color(0xFF601300),
  errorContainer: Color(0xFF8E1400),
  onErrorContainer: Color(0xFFFFDBD0),
  surface: Color(0xFF22222C),
  onSurface: Color(0xFFE5E2E0),
  onSurfaceVariant: Color(0xFFBFC8CF),
  outline: Color(0xFF8A9299),
  outlineVariant: Color(0xFF40484E),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFE5E2E0),
  onInverseSurface: Color(0xFF32302F),
  inversePrimary: Color(0xFF725A3D),
  surfaceTint: Color(0xFFDFC2A1),
  surfaceDim: Color(0xFF22222C),
  surfaceBright: Color(0xFF4A4955),
  surfaceContainerLowest: Color(0xFF1E1E28),
  surfaceContainerLow: Color(0xFF2A2A35),
  surfaceContainer: Color(0xFF2F2F39),
  surfaceContainerHigh: Color(0xFF3A3A44),
  surfaceContainerHighest: Color(0xFF454550),
  primaryFixed: Color(0xFFFCDEBC),
  onPrimaryFixed: Color(0xFF271900),
  primaryFixedDim: Color(0xFFDFC2A1),
  onPrimaryFixedVariant: Color(0xFF584327),
  secondaryFixed: Color(0xFFE5E1E7),
  onSecondaryFixed: Color(0xFF1D1B1F),
  secondaryFixedDim: Color(0xFFC9C5CB),
  onSecondaryFixedVariant: Color(0xFF49464B),
  tertiaryFixed: Color(0xFFEAE1DB),
  onTertiaryFixed: Color(0xFF201A16),
  tertiaryFixedDim: Color(0xFFCEC5BF),
  onTertiaryFixedVariant: Color(0xFF4D4540),
);

/// Colores PIDI que no forman parte de [ColorScheme].
/// Se leen con `Theme.of(context).extension<PidiColors>()!` o `context.pidiColors`.
@immutable
class PidiColors extends ThemeExtension<PidiColors> {
  const PidiColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.focusRing,
    required this.accionTexto,
  });

  /// Éxito: confirmaciones y estados correctos.
  final Color success;
  /// Texto o icono sobre success.
  final Color onSuccess;
  /// Fondo de mensajes de éxito.
  final Color successContainer;
  /// Texto sobre successContainer.
  final Color onSuccessContainer;
  /// Indicador de foco de 2 dp (contraste >= 3:1 sobre surface).
  final Color focusRing;
  /// Texto e iconos de acción sobre superficie: botones Text/Outlined y enlaces.
  final Color accionTexto;

  static const PidiColors light = PidiColors(
    success: Color(0xFF199A56),
    onSuccess: Color(0xFFFFFFFF),
    successContainer: Color(0xFF87FAAE),
    onSuccessContainer: Color(0xFF00210C),
    focusRing: Color(0xFF453B30),
    accionTexto: Color(0xFF453B30),
  );

  static const PidiColors dark = PidiColors(
    success: Color(0xFF6ADD93),
    onSuccess: Color(0xFF00391B),
    successContainer: Color(0xFF00522A),
    onSuccessContainer: Color(0xFF87FAAE),
    focusRing: Color(0xFFFCDEBC),
    accionTexto: Color(0xFFDFC2A1),
  );

  @override
  PidiColors copyWith({Color? success, Color? onSuccess, Color? successContainer, Color? onSuccessContainer, Color? focusRing, Color? accionTexto}) {
    return PidiColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      focusRing: focusRing ?? this.focusRing,
      accionTexto: accionTexto ?? this.accionTexto,
    );
  }

  @override
  PidiColors lerp(covariant ThemeExtension<PidiColors>? other, double t) {
    if (other is! PidiColors) return this;
    return PidiColors(
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(successContainer, other.successContainer, t)!,
      onSuccessContainer: Color.lerp(onSuccessContainer, other.onSuccessContainer, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      accionTexto: Color.lerp(accionTexto, other.accionTexto, t)!,
    );
  }
}

extension PidiColorsContext on BuildContext {
  /// Atajo para `Theme.of(context).extension<PidiColors>()!`.
  PidiColors get pidiColors => Theme.of(this).extension<PidiColors>()!;
}
