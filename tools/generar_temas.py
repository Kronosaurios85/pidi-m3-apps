"""Genera el tema PIDI para Jetpack Compose y Flutter a partir de tokens/pidi-tokens.json.

Uso:  python3 tools/generar_temas.py
No requiere dependencias externas. Vuelve a ejecutarlo cada vez que cambien los tokens:
sobrescribe solo los archivos marcados como «Generado».
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TOK = json.loads((ROOT / "tokens" / "pidi-tokens.json").read_text(encoding="utf-8"))
KT_DIR = ROOT / "android" / "pidi-theme" / "src" / "main" / "kotlin" / "mx" / "ine" / "pidi" / "theme"
DART_DIR = ROOT / "flutter" / "pidi_theme" / "lib" / "src"
VERSION = TOK["version"]
HEADER = f"Generado desde tokens/pidi-tokens.json v{VERSION} con tools/generar_temas.py. No editar a mano."

light = {k: v["valor"] for k, v in TOK["color"]["esquemas"]["light"].items()}
dark = {k: v["valor"] for k, v in TOK["color"]["esquemas"]["dark"].items()}
ext_l = {k: v["valor"] for k, v in TOK["color"]["extendidos"]["light"].items()}
ext_d = {k: v["valor"] for k, v in TOK["color"]["extendidos"]["dark"].items()}
TYPE = TOK["tipografia"]["escala"]
SHAPE = TOK["forma"]
SPACE = TOK["espacio"]
INT = TOK["interaccion"]

FIXED = [
    "primaryFixed", "onPrimaryFixed", "primaryFixedDim", "onPrimaryFixedVariant",
    "secondaryFixed", "onSecondaryFixed", "secondaryFixedDim", "onSecondaryFixedVariant",
    "tertiaryFixed", "onTertiaryFixed", "tertiaryFixedDim", "onTertiaryFixedVariant",
]
# Roles que acepta lightColorScheme()/darkColorScheme() de Compose Material 3.
COMPOSE_ROLES = [
    "primary", "onPrimary", "primaryContainer", "onPrimaryContainer", "inversePrimary",
    "secondary", "onSecondary", "secondaryContainer", "onSecondaryContainer",
    "tertiary", "onTertiary", "tertiaryContainer", "onTertiaryContainer",
    "background", "onBackground", "surface", "onSurface", "surfaceVariant", "onSurfaceVariant",
    "surfaceTint", "inverseSurface", "inverseOnSurface",
    "error", "onError", "errorContainer", "onErrorContainer",
    "outline", "outlineVariant", "scrim",
    "surfaceBright", "surfaceContainer", "surfaceContainerHigh", "surfaceContainerHighest",
    "surfaceContainerLow", "surfaceContainerLowest", "surfaceDim",
]
# Roles de ColorScheme en Flutter (sin los obsoletos background/onBackground/surfaceVariant).
FLUTTER_ROLES = {
    "primary": "primary", "onPrimary": "onPrimary", "primaryContainer": "primaryContainer",
    "onPrimaryContainer": "onPrimaryContainer", "secondary": "secondary", "onSecondary": "onSecondary",
    "secondaryContainer": "secondaryContainer", "onSecondaryContainer": "onSecondaryContainer",
    "tertiary": "tertiary", "onTertiary": "onTertiary", "tertiaryContainer": "tertiaryContainer",
    "onTertiaryContainer": "onTertiaryContainer", "error": "error", "onError": "onError",
    "errorContainer": "errorContainer", "onErrorContainer": "onErrorContainer",
    "surface": "surface", "onSurface": "onSurface", "onSurfaceVariant": "onSurfaceVariant",
    "outline": "outline", "outlineVariant": "outlineVariant", "shadow": "shadow", "scrim": "scrim",
    "inverseSurface": "inverseSurface", "inverseOnSurface": "onInverseSurface",
    "inversePrimary": "inversePrimary", "surfaceTint": "surfaceTint",
    "surfaceDim": "surfaceDim", "surfaceBright": "surfaceBright",
    "surfaceContainerLowest": "surfaceContainerLowest", "surfaceContainerLow": "surfaceContainerLow",
    "surfaceContainer": "surfaceContainer", "surfaceContainerHigh": "surfaceContainerHigh",
    "surfaceContainerHighest": "surfaceContainerHighest",
    **{f: f for f in FIXED},
}
EXT_DOC = {
    "bordeActivo": "pidi-borde-activo: indicadores, iconos y trazos finos que M3 pinta en primary (radio, pestaña activa, progreso, campo enfocado, manecilla del reloj). El beige queda para rellenos.",
    "foco": "pidi-foco: anillo de foco de teclado de 2 dp, a 3 dp del contenedor visible.",
    "accionHover": "pidi-accion-hover: hover de la acción principal (botón Filled).",
    "accionPresionada": "pidi-accion-presionada: pulsado de la acción principal (botón Filled).",
    "estadoHover": "Hover sobre superficie: botón Text, elementos clicables.",
    "estadoPresionado": "pidi-estado-presionado: pulsado sobre superficie.",
    "beigeClaro": "pidi-beige-claro: fondo del botón Outlined en hover.",
    "inactivoFondo": "pidi-inactivo-fondo: fondo de controles deshabilitados.",
    "inactivoTexto": "pidi-inactivo-texto: texto e iconos deshabilitados.",
    "accionTexto": "Texto de botón Text y enlaces (el beige primary no es para texto).",
    "encabezadoApp": "pidi-encabezado-app: encabezado institucional.",
    "sobreEncabezadoApp": "pidi-sobre-encabezado: texto e iconos sobre el encabezado institucional.",
    "informativoFondo": "Mensaje informativo: fondo.",
    "informativoBorde": "Mensaje informativo: borde e icono.",
    "informativoTexto": "Mensaje informativo: texto.",
    "success": "Mensaje de éxito: borde e icono.",
    "onSuccess": "Texto o icono sobre success (solo texto grande o iconos: contraste 3.5:1).",
    "successContainer": "Mensaje de éxito: fondo.",
    "onSuccessContainer": "Texto sobre successContainer.",
    "alertaFondo": "Mensaje de alerta: fondo (texto en onSurface).",
    "alertaBorde": "Mensaje de alerta: borde e icono.",
    "emergenciaFondo": "Mensaje de emergencia: fondo.",
    "sobreEmergencia": "Texto e iconos sobre emergenciaFondo.",
}
EXT_KEYS = list(EXT_DOC) + FIXED


def argb(h):
    return "0xFF" + h.lstrip("#").upper()


def num(x):
    return str(int(x)) if float(x).is_integer() else str(x)


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")
    print("  ", path.relative_to(ROOT))


# ---------------------------------------------------------------- Kotlin / Compose
def kotlin():
    def scheme(fn, name, s):
        args = "\n".join(f"    {r} = Color({argb(s[r])})," for r in COMPOSE_ROLES)
        return f"internal val {name} = {fn}(\n{args}\n)\n"

    def ext(name, e, s):
        vals = {**e, **{f: s[f] for f in FIXED}}
        args = "\n".join(f"    {k} = Color({argb(vals[k])})," for k in EXT_KEYS)
        return f"internal val {name} = PidiExtendedColors(\n{args}\n)\n"

    props = "\n".join(
        (f"    /** {EXT_DOC[k]} */\n" if k in EXT_DOC else "") + f"    val {k}: Color," for k in EXT_KEYS
    )
    write(KT_DIR / "Color.kt", f"""// {HEADER}
package mx.ine.pidi.theme

import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color

{scheme("lightColorScheme", "PidiLightColorScheme", light)}
{scheme("darkColorScheme", "PidiDarkColorScheme", dark)}
/**
 * Colores PIDI que no forman parte de ColorScheme: estado de éxito, anillo de foco,
 * color de texto de acción y roles «fixed» de Material 3.
 * Se leen con `PidiTheme.colors`.
 */
@Immutable
data class PidiExtendedColors(
{props}
)

{ext("PidiLightExtendedColors", ext_l, light)}
{ext("PidiDarkExtendedColors", ext_d, dark)}
internal val LocalPidiExtendedColors = staticCompositionLocalOf {{ PidiLightExtendedColors }}
""")

    weights = {400: "FontWeight.Normal", 500: "FontWeight.Medium", 700: "FontWeight.Bold"}
    styles = "\n".join(
        f"    {k} = TextStyle(\n"
        f"        fontFamily = PidiFontFamily,\n"
        f"        fontWeight = {weights[v['peso']]},\n"
        f"        fontSize = {num(v['tamano'])}.sp,\n"
        f"        lineHeight = {num(v['alturaLinea'])}.sp,\n"
        f"        letterSpacing = {('(' + num(v['tracking']) + ')') if v['tracking'] < 0 else num(v['tracking'])}.sp,\n"
        f"    ),"
        for k, v in TYPE.items()
    )
    write(KT_DIR / "Type.kt", f"""// {HEADER}
package mx.ine.pidi.theme

import androidx.compose.material3.Typography
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp

/**
 * Familia tipográfica PIDI: {TOK['tipografia']['familia']}.
 * En Android, FontFamily.Default ya es Roboto. Si la app necesita garantizar Roboto en
 * todos los equipos, agrega los .ttf en res/font y cambia este valor por esa familia.
 */
val PidiFontFamily: FontFamily = FontFamily.Default

internal val PidiTypography = Typography(
{styles}
)
""")

    sc = SHAPE["escala"]
    write(KT_DIR / "Shape.kt", f"""// {HEADER}
package mx.ine.pidi.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Shapes
import androidx.compose.ui.unit.dp

/** Escala de forma para contenedores (tarjetas, diálogos, hojas, menús). */
internal val PidiShapeScale = Shapes(
    extraSmall = RoundedCornerShape({sc['extraSmall']}.dp),
    small = RoundedCornerShape({sc['small']}.dp),
    medium = RoundedCornerShape({sc['medium']}.dp),
    large = RoundedCornerShape({sc['large']}.dp),
    extraLarge = RoundedCornerShape({sc['extraLarge']}.dp),
)

object PidiShapes {{
    /**
     * radius-100: {SHAPE['control']} dp para botones, botones segmentados, buscador, campos,
     * menús, snackbar y tooltip. Material 3 usa píldora; PIDI no.
     */
    val control = RoundedCornerShape({SHAPE['control']}.dp)
    /** radius-150: {SHAPE['chip']} dp para chips, combos y calendario. */
    val chip = RoundedCornerShape({SHAPE['chip']}.dp)
    /** radius-200: {SHAPE['tarjeta']} dp para tarjetas. */
    val card = RoundedCornerShape({SHAPE['tarjeta']}.dp)
    /** radius-300: {SHAPE['modal']} dp para diálogos y hojas. */
    val modal = RoundedCornerShape({SHAPE['modal']}.dp)
}}
""")

    sp = "\n".join(f"    val {k} = {v}.dp" for k, v in SPACE.items() if k != "base")
    write(KT_DIR / "Spacing.kt", f"""// {HEADER}
package mx.ine.pidi.theme

import androidx.compose.ui.unit.dp

/** Espaciado PIDI (base de {SPACE['base']} dp). */
object PidiSpacing {{
{sp}
}}

/** Medidas de interacción y accesibilidad PIDI. */
object PidiDimens {{
    /** Área táctil mínima de cualquier control. */
    val minTouchTarget = {INT['areaTactilMinima']}.dp
    /** Alto visual de botones. */
    val controlHeight = {INT['altoControl']}.dp
    /** Alto de la caja de los campos de texto (etiqueta fija arriba). */
    val textFieldHeight = {INT['altoCampoTexto']}.dp
    /** Grosor del anillo de foco. */
    val focusWidth = {INT['anchoFoco']}.dp
    /** Separación entre el contenedor visible y el anillo de foco. */
    val focusOffset = {INT['separacionFoco']}.dp
    val chipHeight = {INT['altoChip']}.dp
    val searchBarHeight = {INT['altoBuscador']}.dp
    val menuItemHeight = {INT['altoElementoMenu']}.dp
    val listItemMinHeight = {INT['altoFilaLista']}.dp
    val listItemTwoLineHeight = {INT['altoFilaLista2']}.dp
    val listItemThreeLineHeight = {INT['altoFilaLista3']}.dp
    val listItemDenseHeight = {INT['altoFilaDensa']}.dp
    val listItemCompactHeight = {INT['altoFilaCompacta']}.dp
    val circularProgressSize = {INT['tamanoProgresoCircular']}.dp
    val appBarHeight = {INT['altoBarraApp']}.dp
    val tabIndicatorHeight = {INT['grosorIndicadorPestana']}.dp
    val progressThickness = {INT['grosorProgreso']}.dp
}}

/** Textos predeterminados PIDI. */
object PidiTextos {{
    /** Mensaje de error cuando el campo no trae uno propio. */
    const val ERROR_PREDETERMINADO = "{INT['mensajeErrorPredeterminado']}"
}}
""")


# ---------------------------------------------------------------- Dart / Flutter
def dart():
    def scheme(name, bright, s):
        args = "\n".join(f"  {fl}: Color({argb(s[tk])})," for tk, fl in FLUTTER_ROLES.items())
        return f"const ColorScheme {name} = ColorScheme(\n  brightness: Brightness.{bright},\n{args}\n);\n"

    keys = list(EXT_DOC)
    fields = "\n".join(f"  /// {EXT_DOC[k]}\n  final Color {k};" for k in keys)
    ctor = "\n".join(f"    required this.{k}," for k in keys)
    inst = lambda e: "\n".join(f"    {k}: Color({argb(e[k])})," for k in keys)  # noqa: E731
    copy_params = ", ".join(f"Color? {k}" for k in keys)
    copy_body = "\n".join(f"      {k}: {k} ?? this.{k}," for k in keys)
    lerp_body = "\n".join(f"      {k}: Color.lerp({k}, other.{k}, t)!," for k in keys)

    write(DART_DIR / "pidi_colors.dart", f"""// {HEADER}
import 'package:material_ui/material_ui.dart';

{scheme("pidiLightColorScheme", "light", light)}
{scheme("pidiDarkColorScheme", "dark", dark)}
/// Colores PIDI que no forman parte de [ColorScheme].
/// Se leen con `Theme.of(context).extension<PidiColors>()!` o `context.pidiColors`.
@immutable
class PidiColors extends ThemeExtension<PidiColors> {{
  const PidiColors({{
{ctor}
  }});

{fields}

  static const PidiColors light = PidiColors(
{inst(ext_l)}
  );

  static const PidiColors dark = PidiColors(
{inst(ext_d)}
  );

  @override
  PidiColors copyWith({{{copy_params}}}) {{
    return PidiColors(
{copy_body}
    );
  }}

  @override
  PidiColors lerp(covariant ThemeExtension<PidiColors>? other, double t) {{
    if (other is! PidiColors) return this;
    return PidiColors(
{lerp_body}
    );
  }}
}}

extension PidiColorsContext on BuildContext {{
  /// Atajo para `Theme.of(context).extension<PidiColors>()!`.
  PidiColors get pidiColors => Theme.of(this).extension<PidiColors>()!;
}}
""")

    w = {400: "FontWeight.w400", 500: "FontWeight.w500", 700: "FontWeight.w700"}
    styles = "\n".join(
        f"  {k}: TextStyle(\n"
        f"    fontFamily: pidiFontFamily,\n"
        f"    fontWeight: {w[v['peso']]},\n"
        f"    fontSize: {num(v['tamano'])},\n"
        f"    height: {round(v['alturaLinea'] / v['tamano'], 4)},\n"
        f"    letterSpacing: {num(v['tracking'])},\n"
        f"  ),"
        for k, v in TYPE.items()
    )
    write(DART_DIR / "pidi_typography.dart", f"""// {HEADER}
import 'package:material_ui/material_ui.dart';

/// Familia tipográfica PIDI. Android ya la trae; en iOS y web la app debe declarar
/// Roboto en su pubspec.yaml (ver README del paquete).
const String pidiFontFamily = '{TOK['tipografia']['familia']}';

/// Escala tipográfica Material 3 con {TOK['tipografia']['familia']}.
const TextTheme pidiTextTheme = TextTheme(
{styles}
);
""")

    sp = "\n".join(f"  static const double {k} = {v};" for k, v in SPACE.items() if k != "base")
    sc = "\n".join(f"  static const double {k} = {v};" for k, v in SHAPE["escala"].items() if k != "full")
    write(DART_DIR / "pidi_tokens.dart", f"""// {HEADER}

/// Espaciado PIDI (base de {SPACE['base']} px lógicos).
abstract final class PidiSpacing {{
{sp}
}}

/// Radios de esquina PIDI.
abstract final class PidiRadius {{
  /// radius-100: botones, segmentados, buscador, campos, menús, snackbar y tooltip.
  static const double control = {SHAPE['control']};
  /// radius-150: chips, combos y calendario.
  static const double chip = {SHAPE['chip']};
  /// radius-200: tarjetas.
  static const double tarjeta = {SHAPE['tarjeta']};
  /// radius-300: diálogos y hojas.
  static const double modal = {SHAPE['modal']};
{sc}
}}

/// Medidas de interacción y accesibilidad PIDI.
abstract final class PidiDimens {{
  static const double minTouchTarget = {INT['areaTactilMinima']};
  static const double controlHeight = {INT['altoControl']};
  static const double textFieldHeight = {INT['altoCampoTexto']};
  static const double focusWidth = {INT['anchoFoco']};
  static const double focusOffset = {INT['separacionFoco']};
  static const double chipHeight = {INT['altoChip']};
  static const double searchBarHeight = {INT['altoBuscador']};
  static const double menuItemHeight = {INT['altoElementoMenu']};
  static const double listItemMinHeight = {INT['altoFilaLista']};
  static const double listItemTwoLineHeight = {INT['altoFilaLista2']};
  static const double listItemThreeLineHeight = {INT['altoFilaLista3']};
  static const double listItemDenseHeight = {INT['altoFilaDensa']};
  static const double listItemCompactHeight = {INT['altoFilaCompacta']};
  static const double circularProgressSize = {INT['tamanoProgresoCircular']};
  static const double appBarHeight = {INT['altoBarraApp']};
  static const double tabIndicatorHeight = {INT['grosorIndicadorPestana']};
  static const double progressThickness = {INT['grosorProgreso']};
  static const double scrimOpacity = {INT['opacidadVelo']};
}}

/// Textos predeterminados PIDI.
abstract final class PidiTextos {{
  /// Mensaje de error cuando el campo no trae uno propio.
  static const String errorPredeterminado = '{INT['mensajeErrorPredeterminado']}';
}}
""")


if __name__ == "__main__":
    print("Jetpack Compose:")
    kotlin()
    print("Flutter:")
    dart()
