import 'package:material_ui/material_ui.dart';

import 'pidi_colors.dart';
import 'pidi_tokens.dart';
import 'pidi_typography.dart';

/// Tema PIDI Material 3 para Flutter (maestro XD PIDI Material 3 v14).
///
/// ```dart
/// MaterialApp(
///   theme: PidiTheme.light,
///   darkTheme: PidiTheme.dark,
///   home: const MiPantalla(),
/// );
/// ```
///
/// Todos los widgets de Material 3 toman los colores, la tipografía y las formas PIDI.
/// Además aplica las decisiones en que PIDI se separa de M3:
///  1. Sin ondas (ripple): hover y pulsado con colores explícitos PIDI.
///  2. Foco de teclado con borde sólido de 2 px `foco` (para el anillo a 3 px del
///     contenedor de la ficha, envuelve el control en [PidiFocusRing]).
///  3. Radios PIDI: 4 controles, 6 chips y calendario, 8 tarjetas, 12 diálogos y hojas.
///  4. Botón Outlined con fondo blanco, borde `primary` y texto `onSurface`; botón Text
///     en café `accionTexto`. El beige nunca es color de texto.
///  5. Selección en beige `primary` (hover #B1987B, presionado #9E876E) con contenido
///     `onPrimary`: segmentados, chips, navegación y listas.
///  6. Indicadores, iconos y trazos finos que M3 pinta en primary (radio, pestaña,
///     progreso, campo enfocado, manecilla del reloj) en `bordeActivo`.
///  7. Campos con etiqueta fija arriba: usa [PidiTextField].
///  8. Superficies elevadas sin tinte.
abstract final class PidiTheme {
  static ThemeData get light => _build(pidiLightColorScheme, PidiColors.light);
  static ThemeData get dark => _build(pidiDarkColorScheme, PidiColors.dark);

  static ThemeData _build(ColorScheme cs, PidiColors pidi) {
    RoundedRectangleBorder radio(double r, [BorderSide side = BorderSide.none]) =>
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(r), side: side);
    final control = radio(PidiRadius.control);
    const minSize = Size(64, PidiDimens.controlHeight);
    const sinCapa = WidgetStatePropertyAll<Color?>(Colors.transparent);
    final focoLado = BorderSide(color: pidi.foco, width: PidiDimens.focusWidth);

    WidgetStateProperty<T> porEstado<T>(T Function(Set<WidgetState> s) f) =>
        WidgetStateProperty.resolveWith(f);
    bool deshabilitado(Set<WidgetState> s) => s.contains(WidgetState.disabled);
    bool presionado(Set<WidgetState> s) => s.contains(WidgetState.pressed);
    bool encima(Set<WidgetState> s) => s.contains(WidgetState.hovered);
    bool enfocado(Set<WidgetState> s) => s.contains(WidgetState.focused);

    // Estilo base de los botones PIDI: sin ripple, 40 de alto, radio 4,
    // relleno horizontal 16, etiqueta label-large y borde de foco.
    ButtonStyle base({
      required WidgetStateProperty<Color?> fondo,
      required WidgetStateProperty<Color?> texto,
      BorderSide? lado,
      BorderSide? ladoHover,
    }) {
      return ButtonStyle(
        backgroundColor: fondo,
        foregroundColor: texto,
        iconColor: texto,
        overlayColor: sinCapa,
        splashFactory: NoSplash.splashFactory,
        elevation: const WidgetStatePropertyAll(0),
        shadowColor: const WidgetStatePropertyAll(Colors.transparent),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        minimumSize: const WidgetStatePropertyAll(minSize),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: PidiSpacing.md),
        ),
        iconSize: const WidgetStatePropertyAll(18),
        textStyle: WidgetStatePropertyAll(pidiTextTheme.labelLarge),
        shape: WidgetStatePropertyAll(control),
        side: porEstado((s) {
          if (enfocado(s) && !deshabilitado(s)) return focoLado;
          if (deshabilitado(s)) return lado == null ? null : BorderSide(color: pidi.inactivoFondo);
          if ((encima(s) || presionado(s)) && ladoHover != null) return ladoHover;
          return lado;
        }),
      );
    }

    final textoInactivo = pidi.inactivoTexto;
    bool seleccionado(Set<WidgetState> s) => s.contains(WidgetState.selected);

    // Selección PIDI (v14): relleno beige con hover y presionado PIDI.
    Color? fondoSeleccion(Set<WidgetState> s) {
      if (presionado(s)) return pidi.accionPresionada;
      if (encima(s)) return pidi.accionHover;
      return cs.primary;
    }

    // Campos: caja blanca de 40, borde outline; hover onSurface; foco 2 px bordeActivo.
    final cajaCampo = WidgetStateInputBorder.resolveWith((s) {
      Color color = cs.outline;
      double ancho = 1;
      if (s.contains(WidgetState.error)) {
        color = cs.error;
        if (enfocado(s)) ancho = PidiDimens.focusWidth;
      } else if (deshabilitado(s)) {
        color = pidi.inactivoFondo;
      } else if (enfocado(s)) {
        color = pidi.bordeActivo;
        ancho = PidiDimens.focusWidth;
      } else if (encima(s)) {
        color = cs.onSurface;
      }
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(PidiRadius.control),
        borderSide: BorderSide(color: color, width: ancho),
      );
    });

    final entrada = InputDecorationThemeData(
      floatingLabelBehavior: FloatingLabelBehavior.never,
      isDense: true,
      filled: true,
      fillColor: WidgetStateColor.resolveWith(
        (s) => deshabilitado(s) ? pidi.inactivoFondo : cs.surfaceContainerLowest,
      ),
      hoverColor: Colors.transparent,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: PidiSpacing.sm,
        vertical: PidiSpacing.xs,
      ),
      hintStyle: pidiTextTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
      helperStyle: pidiTextTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant),
      errorStyle: pidiTextTheme.bodySmall?.copyWith(color: cs.error),
      border: cajaCampo,
    );

    final estiloMenu = MenuStyle(
      backgroundColor: WidgetStatePropertyAll(cs.surfaceContainer),
      surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
      elevation: const WidgetStatePropertyAll(2),
      shape: WidgetStatePropertyAll(control),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: cs,
      textTheme: pidiTextTheme,
      fontFamily: pidiFontFamily,
      scaffoldBackgroundColor: cs.surface,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      splashFactory: NoSplash.splashFactory,
      hoverColor: cs.surfaceContainer,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      shadowColor: Colors.black.withValues(alpha: 0.24),
      dividerColor: cs.outlineVariant,
      extensions: <ThemeExtension<dynamic>>[pidi],

      // ---------------------------------------------------------------- Botones
      // Filled: botón primario PIDI.
      filledButtonTheme: FilledButtonThemeData(
        style: base(
          fondo: porEstado((s) {
            if (deshabilitado(s)) return pidi.inactivoFondo;
            if (presionado(s)) return pidi.accionPresionada;
            if (encima(s)) return pidi.accionHover;
            return cs.primary;
          }),
          texto: porEstado((s) => deshabilitado(s) ? textoInactivo : cs.onPrimary),
        ),
      ),
      // Outlined: botón secundario PIDI.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: base(
          fondo: porEstado((s) {
            if (deshabilitado(s)) return pidi.inactivoFondo;
            if (presionado(s)) return pidi.estadoPresionado;
            if (encima(s)) return pidi.beigeClaro;
            return cs.surfaceContainerLowest;
          }),
          texto: porEstado((s) => deshabilitado(s) ? textoInactivo : cs.onSurface),
          lado: BorderSide(color: cs.primary),
          ladoHover: BorderSide(color: pidi.bordeActivo),
        ),
      ),
      // Text: bajo énfasis o enlace de acción.
      textButtonTheme: TextButtonThemeData(
        style: base(
          fondo: porEstado((s) {
            if (deshabilitado(s)) return Colors.transparent;
            if (presionado(s)) return pidi.estadoPresionado;
            if (encima(s)) return pidi.estadoHover;
            return Colors.transparent;
          }),
          texto: porEstado((s) => deshabilitado(s) ? textoInactivo : pidi.accionTexto),
        ),
      ),
      // Tonal y Elevated no son PIDI: se ven como Outlined para no romper pantallas.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: base(
          fondo: porEstado((s) {
            if (deshabilitado(s)) return pidi.inactivoFondo;
            if (presionado(s)) return pidi.estadoPresionado;
            if (encima(s)) return pidi.beigeClaro;
            return cs.surfaceContainerLowest;
          }),
          texto: porEstado((s) => deshabilitado(s) ? textoInactivo : cs.onSurface),
          lado: BorderSide(color: cs.primary),
          ladoHover: BorderSide(color: pidi.bordeActivo),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          overlayColor: sinCapa,
          splashFactory: NoSplash.splashFactory,
          minimumSize: const WidgetStatePropertyAll(Size.square(PidiDimens.controlHeight)),
          iconSize: const WidgetStatePropertyAll(24),
          backgroundColor: porEstado((s) {
            if (deshabilitado(s)) return null;
            if (presionado(s)) return pidi.estadoPresionado;
            if (encima(s)) return cs.surfaceContainer;
            return null;
          }),
          foregroundColor: porEstado(
            (s) => deshabilitado(s) ? textoInactivo : cs.onSurfaceVariant,
          ),
          side: porEstado((s) => enfocado(s) ? focoLado : null),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(control),
          overlayColor: sinCapa,
          splashFactory: NoSplash.splashFactory,
          minimumSize: const WidgetStatePropertyAll(minSize),
          side: porEstado((s) => enfocado(s) ? focoLado : BorderSide(color: cs.outline)),
          backgroundColor: porEstado((s) {
            if (deshabilitado(s)) return pidi.inactivoFondo;
            if (seleccionado(s)) return fondoSeleccion(s);
            if (presionado(s)) return pidi.estadoPresionado;
            if (encima(s)) return cs.surfaceContainer;
            return cs.surfaceContainerLowest;
          }),
          // Sobre la selección beige el contenido va en onPrimary (#262626, 6.8:1).
          // La ficha pide #8A7660, pero sobre beige da 1.9:1: pendiente de Diseño.
          foregroundColor: porEstado((s) {
            if (deshabilitado(s)) return textoInactivo;
            if (seleccionado(s)) return cs.onPrimary;
            return cs.onSurface;
          }),
          iconColor: porEstado((s) {
            if (deshabilitado(s)) return textoInactivo;
            if (seleccionado(s)) return cs.onPrimary;
            return pidi.bordeActivo;
          }),
        ),
      ),

      // ---------------------------------------------------------------- Selección
      radioTheme: RadioThemeData(
        fillColor: porEstado((s) {
          if (deshabilitado(s)) return textoInactivo;
          if (s.contains(WidgetState.selected)) return pidi.bordeActivo;
          return cs.outline;
        }),
        overlayColor: porEstado(
          (s) => encima(s) || presionado(s) ? pidi.estadoHover : Colors.transparent,
        ),
        splashRadius: 20,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: porEstado((s) {
          if (deshabilitado(s)) {
            return s.contains(WidgetState.selected) ? pidi.inactivoFondo : Colors.transparent;
          }
          if (s.contains(WidgetState.error) && s.contains(WidgetState.selected)) return cs.error;
          if (s.contains(WidgetState.selected)) return cs.primary;
          return Colors.transparent;
        }),
        checkColor: porEstado(
          (s) => deshabilitado(s) ? textoInactivo : (s.contains(WidgetState.error) ? cs.onError : cs.onPrimary),
        ),
        side: WidgetStateBorderSide.resolveWith((s) {
          if (deshabilitado(s)) return BorderSide(color: textoInactivo, width: 2);
          if (s.contains(WidgetState.error)) return BorderSide(color: cs.error, width: 2);
          // Borde en bordeActivo: el beige sobre blanco da 2.2:1 y el contorno pide 3:1.
          if (s.contains(WidgetState.selected)) return BorderSide(color: pidi.bordeActivo, width: 2);
          return BorderSide(color: cs.outline, width: 2);
        }),
        overlayColor: porEstado(
          (s) => encima(s) || presionado(s) ? pidi.estadoHover : Colors.transparent,
        ),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
      ),
      switchTheme: SwitchThemeData(
        trackColor: porEstado((s) {
          if (deshabilitado(s)) return pidi.inactivoFondo;
          if (s.contains(WidgetState.selected)) return cs.primary;
          return cs.surfaceContainerHighest;
        }),
        trackOutlineColor: porEstado((s) {
          if (deshabilitado(s)) return textoInactivo;
          if (s.contains(WidgetState.selected)) return pidi.bordeActivo;
          return cs.outline;
        }),
        thumbColor: porEstado((s) {
          if (deshabilitado(s)) return textoInactivo;
          if (s.contains(WidgetState.selected)) return cs.onPrimary;
          return cs.outline;
        }),
        overlayColor: porEstado(
          (s) => encima(s) || presionado(s) ? pidi.estadoHover : Colors.transparent,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: radio(PidiRadius.chip),
        side: BorderSide(color: cs.outline),
        color: porEstado((s) {
          if (deshabilitado(s)) return pidi.inactivoFondo;
          if (seleccionado(s)) return fondoSeleccion(s);
          if (presionado(s)) return pidi.estadoPresionado;
          if (encima(s)) return cs.surfaceContainer;
          return cs.surfaceContainerLowest;
        }),
        backgroundColor: cs.surfaceContainerLowest,
        selectedColor: cs.primary,
        disabledColor: pidi.inactivoFondo,
        checkmarkColor: cs.onPrimary,
        labelStyle: pidiTextTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: WidgetStateColor.resolveWith((s) {
            if (deshabilitado(s)) return textoInactivo;
            if (seleccionado(s)) return cs.onPrimary;
            return cs.onSurface;
          }),
        ),
        iconTheme: IconThemeData(size: 18, color: cs.onSurfaceVariant),
        padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.xs),
        elevation: 0,
        pressElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),

      // ---------------------------------------------------------------- Campos y búsqueda
      inputDecorationTheme: entrada,
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: entrada.copyWith(
          constraints: const BoxConstraints.tightFor(height: PidiDimens.textFieldHeight),
        ),
        menuStyle: estiloMenu,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: cs.onSurface,
        selectionColor: cs.primaryContainer,
        selectionHandleColor: pidi.bordeActivo,
      ),
      searchBarTheme: SearchBarThemeData(
        shape: WidgetStatePropertyAll(control),
        backgroundColor: WidgetStatePropertyAll(cs.surfaceContainerHigh),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        overlayColor: sinCapa,
        elevation: const WidgetStatePropertyAll(0),
        constraints: const BoxConstraints(minHeight: PidiDimens.searchBarHeight),
        side: porEstado(
          (s) => enfocado(s)
              ? BorderSide(color: pidi.bordeActivo, width: PidiDimens.focusWidth)
              : BorderSide.none,
        ),
        textStyle: WidgetStatePropertyAll(pidiTextTheme.bodyLarge),
      ),

      // ---------------------------------------------------------------- Menús
      menuTheme: MenuThemeData(style: estiloMenu),
      menuButtonTheme: MenuButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(112, PidiDimens.menuItemHeight)),
          overlayColor: sinCapa,
          splashFactory: NoSplash.splashFactory,
          backgroundColor: porEstado(
            (s) => encima(s) || enfocado(s) ? cs.surfaceContainerHighest : Colors.transparent,
          ),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shape: control,
      ),

      // ---------------------------------------------------------------- Contenedores
      cardTheme: CardThemeData(
        color: cs.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: radio(PidiRadius.tarjeta, BorderSide(color: cs.outlineVariant)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: cs.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: radio(PidiRadius.modal),
        titleTextStyle: pidiTextTheme.headlineMedium?.copyWith(color: cs.onSurface),
        contentTextStyle: pidiTextTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
        barrierColor: cs.scrim.withValues(alpha: PidiDimens.scrimOpacity),
        actionsPadding: const EdgeInsets.fromLTRB(
          PidiSpacing.lg, 0, PidiSpacing.lg, PidiSpacing.lg,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: cs.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(PidiRadius.modal)),
        ),
      ),
      listTileTheme: ListTileThemeData(
        minTileHeight: PidiDimens.listItemMinHeight,
        selectedTileColor: cs.primary,
        selectedColor: cs.onPrimary,
        iconColor: cs.onSurfaceVariant,
        titleTextStyle: pidiTextTheme.bodyLarge?.copyWith(color: cs.onSurface),
        subtitleTextStyle: pidiTextTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
      ),
      dividerTheme: DividerThemeData(color: cs.outlineVariant, thickness: 1, space: 1),

      // ---------------------------------------------------------------- Navegación y barras
      appBarTheme: AppBarThemeData(
        backgroundColor: cs.surface,
        foregroundColor: cs.onSurface,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 2,
        toolbarHeight: PidiDimens.appBarHeight,
        titleTextStyle: pidiTextTheme.titleLarge?.copyWith(color: cs.onSurface),
        shape: Border(bottom: BorderSide(color: cs.outlineVariant)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cs.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        indicatorColor: cs.primary,
        overlayColor: sinCapa,
        iconTheme: porEstado(
          (s) => IconThemeData(
            size: 24,
            color: seleccionado(s) ? cs.onPrimary : cs.onSurfaceVariant,
          ),
        ),
        labelTextStyle: porEstado(
          (s) => pidiTextTheme.labelMedium?.copyWith(
            fontWeight: s.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
            color: s.contains(WidgetState.selected) ? cs.onSurface : cs.onSurfaceVariant,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: cs.surfaceContainer,
        indicatorColor: cs.primary,
        selectedIconTheme: IconThemeData(color: cs.onPrimary),
        unselectedIconTheme: IconThemeData(color: cs.onSurfaceVariant),
        minWidth: 56,
        selectedLabelTextStyle: pidiTextTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: cs.onSurface,
        ),
        unselectedLabelTextStyle: pidiTextTheme.labelMedium?.copyWith(color: cs.onSurfaceVariant),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: cs.onSurface,
        unselectedLabelColor: cs.onSurfaceVariant,
        labelStyle: pidiTextTheme.labelLarge,
        unselectedLabelStyle: pidiTextTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: pidi.bordeActivo, width: PidiDimens.tabIndicatorHeight),
        ),
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: cs.outlineVariant,
        overlayColor: porEstado(
          (s) => encima(s) || presionado(s) ? pidi.estadoHover : Colors.transparent,
        ),
        splashFactory: NoSplash.splashFactory,
      ),

      // ---------------------------------------------------------------- Mensajes y apoyo
      snackBarTheme: SnackBarThemeData(
        backgroundColor: cs.inverseSurface,
        contentTextStyle: pidiTextTheme.bodyMedium?.copyWith(color: cs.onInverseSurface),
        actionTextColor: cs.inversePrimary,
        shape: control,
        elevation: 3,
        behavior: SnackBarBehavior.floating,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: cs.inverseSurface,
          borderRadius: BorderRadius.circular(PidiRadius.control),
        ),
        textStyle: pidiTextTheme.bodySmall?.copyWith(color: cs.onInverseSurface),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: pidi.bordeActivo,
        linearTrackColor: cs.primaryContainer,
        circularTrackColor: cs.primaryContainer,
        linearMinHeight: PidiDimens.progressThickness,
        strokeWidth: PidiDimens.progressThickness,
        constraints: const BoxConstraints.tightFor(
          width: PidiDimens.circularProgressSize,
          height: PidiDimens.circularProgressSize,
        ),
      ),
      badgeTheme: BadgeThemeData(
        backgroundColor: cs.error,
        textColor: cs.onError,
        textStyle: pidiTextTheme.labelSmall,
        smallSize: 6,
        largeSize: 16,
      ),
      datePickerTheme: DatePickerThemeData(
        backgroundColor: cs.surfaceContainerHigh,
        surfaceTintColor: Colors.transparent,
        shape: radio(PidiRadius.chip),
        dayForegroundColor: porEstado((s) {
          if (deshabilitado(s)) return textoInactivo;
          if (s.contains(WidgetState.selected)) return cs.onPrimary;
          return cs.onSurface;
        }),
        dayBackgroundColor: porEstado(
          (s) => s.contains(WidgetState.selected) ? cs.primary : Colors.transparent,
        ),
        todayBorder: BorderSide(color: pidi.bordeActivo),
        yearShape: WidgetStatePropertyAll(control),
        yearBackgroundColor: porEstado((s) {
          if (seleccionado(s)) return fondoSeleccion(s);
          return cs.surfaceContainerLowest;
        }),
        yearForegroundColor: porEstado((s) {
          if (deshabilitado(s)) return textoInactivo;
          if (seleccionado(s)) return cs.onPrimary;
          return cs.onSurface;
        }),
        yearOverlayColor: sinCapa,
        rangeSelectionBackgroundColor: cs.primaryContainer,
        todayForegroundColor: WidgetStatePropertyAll(cs.onSurface),
        dayOverlayColor: sinCapa,
        inputDecorationTheme: entrada,
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: cs.surfaceContainerHigh,
        dialHandColor: pidi.bordeActivo,
        hourMinuteColor: WidgetStateColor.resolveWith(
          (s) => seleccionado(s) ? cs.primaryContainer : cs.surfaceContainerHighest,
        ),
        shape: radio(PidiRadius.modal),
        inputDecorationTheme: entrada,
      ),
    );
  }
}
