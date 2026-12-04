import 'package:material_ui/material_ui.dart';

import 'pidi_colors.dart';
import 'pidi_tokens.dart';
import 'pidi_typography.dart';

/// Tema PIDI Material 3 para Flutter.
///
/// ```dart
/// MaterialApp(
///   theme: PidiTheme.light,
///   darkTheme: PidiTheme.dark,
///   home: const MiPantalla(),
/// );
/// ```
///
/// Todos los widgets de Material 3 (FilledButton, TextField, Card, NavigationBar…)
/// toman los colores, la tipografía y las formas PIDI. Además aplica las tres
/// decisiones en que PIDI se separa de M3:
///  1. Esquinas de 4 px en botones, segmentados, buscador, campos, menús desplegables y chips.
///  2. Texto de acción en café PIDI en botones Text y Outlined (contraste AA).
///  3. Campos con etiqueta fija (usa [PidiTextField] para la etiqueta arriba de la caja).
abstract final class PidiTheme {
  static ThemeData get light => _build(pidiLightColorScheme, PidiColors.light);
  static ThemeData get dark => _build(pidiDarkColorScheme, PidiColors.dark);

  static ThemeData _build(ColorScheme cs, PidiColors pidi) {
    const control = RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(PidiRadius.control)),
    );
    const minSize = Size(64, PidiDimens.controlHeight);
    OutlineInputBorder border(Color color, [double width = 1]) => OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(PidiRadius.control)),
          borderSide: BorderSide(color: color, width: width),
        );

    final entrada = InputDecorationThemeData(
      floatingLabelBehavior: FloatingLabelBehavior.always,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: PidiSpacing.sm,
        vertical: PidiSpacing.xs,
      ),
      border: border(cs.outline),
      enabledBorder: border(cs.outline),
      focusedBorder: border(pidi.focusRing, PidiDimens.focusWidth),
      errorBorder: border(cs.error),
      focusedErrorBorder: border(cs.error, PidiDimens.focusWidth),
      disabledBorder: border(cs.onSurface.withValues(alpha: 0.12)),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      textTheme: pidiTextTheme,
      fontFamily: pidiFontFamily,
      scaffoldBackgroundColor: cs.surface,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: <ThemeExtension<dynamic>>[pidi],
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(shape: control, minimumSize: minSize),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: control,
          minimumSize: minSize,
          foregroundColor: pidi.accionTexto,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: control,
          minimumSize: minSize,
          foregroundColor: pidi.accionTexto,
          side: BorderSide(color: cs.outline),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: control,
          minimumSize: minSize,
          foregroundColor: pidi.accionTexto,
        ),
      ),
      segmentedButtonTheme: const SegmentedButtonThemeData(
        style: ButtonStyle(shape: WidgetStatePropertyAll<OutlinedBorder>(control)),
      ),
      searchBarTheme: const SearchBarThemeData(
        shape: WidgetStatePropertyAll<OutlinedBorder>(control),
      ),
      chipTheme: const ChipThemeData(shape: control),
      inputDecorationTheme: entrada,
      // El menú desplegable usa la misma caja de 40 que los campos de texto.
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: entrada.copyWith(
          constraints: const BoxConstraints.tightFor(height: PidiDimens.textFieldHeight),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(cursorColor: pidi.focusRing),
    );
  }
}
