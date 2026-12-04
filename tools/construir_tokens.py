"""Construye tokens/pidi-tokens.json a partir de la paleta PIDI Material 3.

Fuente: documento «Paleta PIDI en el maestro XD de Material 3» (claves PIDI,
paletas tonales, tema Dark y mapeo de colores M3 → PIDI de la biblioteca XD).
Cada rol lleva su origen:
  - "pidi":     color definido por PIDI o usado en la biblioteca XD.
  - "derivado": calculado con las reglas de tono de Material 3 sobre la paleta PIDI.
"""
import json
from pathlib import Path

from color_lab import tone

KEYS = {
    "primary": "#C5A989",
    "secondary": "#454247",
    "tertiary": "#DDD4CE",
    "error": "#AA1700",
    "neutral": "#575453",
    "neutralVariant": "#828A91",
    "success": "#199A56",
}
TONES = [0, 10, 20, 30, 40, 50, 60, 70, 80, 87, 90, 92, 94, 95, 96, 98, 99, 100]

palettes = {
    name: {"clave": key, "tonos": {str(t): tone(key, t) for t in TONES}}
    for name, key in KEYS.items()
}
T = lambda fam, t: palettes[fam]["tonos"][str(t)]  # noqa: E731

P, D = "pidi", "derivado"

light = {
    "primary": ("#C5A989", P),
    "onPrimary": ("#262626", P),
    "primaryContainer": ("#EEE5DC", P),
    "onPrimaryContainer": ("#453B30", P),
    "secondary": ("#454247", P),
    "onSecondary": ("#FFFFFF", D),
    "secondaryContainer": (T("secondary", 90), D),
    "onSecondaryContainer": ("#181719", P),
    "tertiary": ("#DDD4CE", P),
    "onTertiary": ("#262626", D),
    "tertiaryContainer": ("#F5F2F0", P),
    "onTertiaryContainer": ("#4D4A48", P),
    "error": ("#AA1700", P),
    "onError": ("#FFFFFF", D),
    "errorContainer": (T("error", 90), D),
    "onErrorContainer": (T("error", 10), D),
    "background": ("#FAFAFA", P),
    "onBackground": ("#262626", P),
    "surface": ("#FAFAFA", P),
    "onSurface": ("#262626", P),
    "surfaceVariant": (T("neutralVariant", 90), D),
    "onSurfaceVariant": ("#575453", P),
    "outline": ("#4E5357", P),
    "outlineVariant": ("#C5C9CC", P),
    "shadow": ("#000000", D),
    "scrim": ("#000000", D),
    "inverseSurface": ("#121212", P),
    "inverseOnSurface": (T("neutral", 95), D),
    "inversePrimary": ("#C5A989", P),
    "surfaceTint": ("#C5A989", P),
    "primaryFixed": (T("primary", 90), D),
    "onPrimaryFixed": (T("primary", 10), D),
    "primaryFixedDim": (T("primary", 80), D),
    "onPrimaryFixedVariant": (T("primary", 30), D),
    "secondaryFixed": (T("secondary", 90), D),
    "onSecondaryFixed": (T("secondary", 10), D),
    "secondaryFixedDim": (T("secondary", 80), D),
    "onSecondaryFixedVariant": (T("secondary", 30), D),
    "tertiaryFixed": (T("tertiary", 90), D),
    "onTertiaryFixed": (T("tertiary", 10), D),
    "tertiaryFixedDim": (T("tertiary", 80), D),
    "onTertiaryFixedVariant": (T("tertiary", 30), D),
    "surfaceDim": (T("neutral", 87), D),
    "surfaceBright": ("#FAFAFA", P),
    "surfaceContainerLowest": ("#FFFFFF", P),
    "surfaceContainerLow": (T("neutral", 96), D),
    "surfaceContainer": (T("neutral", 94), D),
    "surfaceContainerHigh": (T("neutral", 92), D),
    "surfaceContainerHighest": (T("neutral", 90), D),
}

# Tema Dark: propuesta derivada documentada en la paleta PIDI (PIDI no define tema oscuro).
dark_hex = {
    "primary": "#DFC2A1", "onPrimary": "#402D12", "primaryContainer": "#584327", "onPrimaryContainer": "#FCDEBC",
    "secondary": "#C9C5CB", "onSecondary": "#322F34", "secondaryContainer": "#49464B", "onSecondaryContainer": "#E5E1E7",
    "tertiary": "#CEC5BF", "onTertiary": "#362F2A", "tertiaryContainer": "#4D4540", "onTertiaryContainer": "#EAE1DB",
    "error": "#FFB59F", "onError": "#601300", "errorContainer": "#8E1400", "onErrorContainer": "#FFDBD0",
    "background": "#22222C", "onBackground": "#E5E2E0", "surface": "#22222C", "onSurface": "#E5E2E0",
    "surfaceVariant": "#40484E", "onSurfaceVariant": "#BFC8CF", "outline": "#8A9299", "outlineVariant": "#40484E",
    "shadow": "#000000", "scrim": "#000000", "inverseSurface": "#E5E2E0", "inverseOnSurface": "#32302F",
    "inversePrimary": "#725A3D", "surfaceTint": "#DFC2A1",
    "primaryFixed": "#FCDEBC", "onPrimaryFixed": "#271900", "primaryFixedDim": "#DFC2A1", "onPrimaryFixedVariant": "#584327",
    "secondaryFixed": "#E5E1E7", "onSecondaryFixed": "#1D1B1F", "secondaryFixedDim": "#C9C5CB", "onSecondaryFixedVariant": "#49464B",
    "tertiaryFixed": "#EAE1DB", "onTertiaryFixed": "#201A16", "tertiaryFixedDim": "#CEC5BF", "onTertiaryFixedVariant": "#4D4540",
    "surfaceDim": "#22222C", "surfaceBright": "#3B3938", "surfaceContainerLowest": "#110D0C", "surfaceContainerLow": "#1D1B1A",
    "surfaceContainer": "#221F1E", "surfaceContainerHigh": "#2C2928", "surfaceContainerHighest": "#373433",
}
dark = {k: (v, D) for k, v in dark_hex.items()}

extended = {
    "light": {
        "success": ("#199A56", P), "onSuccess": ("#FFFFFF", D),
        "successContainer": (T("success", 90), D), "onSuccessContainer": (T("success", 10), D),
        "focusRing": ("#453B30", D),
        "accionTexto": ("#453B30", P),
    },
    "dark": {
        "success": (T("success", 80), D), "onSuccess": (T("success", 20), D),
        "successContainer": (T("success", 30), D), "onSuccessContainer": (T("success", 90), D),
        "focusRing": ("#FCDEBC", D),
        "accionTexto": ("#DFC2A1", D),
    },
}

# accionTexto: color para texto e iconos de acción sobre superficie (botones Text y
# Outlined, enlaces). El beige Primary #C5A989 sobre #FAFAFA tiene contraste 2.1:1 y no
# cumple AA como texto; #453B30 es el café PIDI que la biblioteca usa en lugar del azul de M3.

def scheme(d):
    return {k: {"valor": v, "origen": o} for k, (v, o) in d.items()}

# Escala tipográfica M3 en Roboto (la usan los 101 estilos de carácter de la biblioteca XD).
# tamaño/altura de línea en sp, tracking en sp, peso numérico.
type_scale = {
    "displayLarge": (57, 64, -0.25, 400), "displayMedium": (45, 52, 0, 400), "displaySmall": (36, 44, 0, 400),
    "headlineLarge": (32, 40, 0, 400), "headlineMedium": (28, 36, 0, 400), "headlineSmall": (24, 32, 0, 400),
    "titleLarge": (22, 28, 0, 400), "titleMedium": (16, 24, 0.15, 500), "titleSmall": (14, 20, 0.1, 500),
    "bodyLarge": (16, 24, 0.5, 400), "bodyMedium": (14, 20, 0.25, 400), "bodySmall": (12, 16, 0.4, 400),
    "labelLarge": (14, 20, 0.1, 500), "labelMedium": (12, 16, 0.5, 500), "labelSmall": (11, 16, 0.5, 500),
}

tokens = {
    "$schema": "pidi-m3-tokens/1.0",
    "nombre": "PIDI Material 3",
    "version": "1.0.0",
    "descripcion": "Tokens de diseño PIDI Material 3 para apps (Jetpack Compose y Flutter). Fuente única: los temas se generan con tools/generar_temas.py.",
    "origenes": {
        "pidi": "Color definido por PIDI o usado en la biblioteca XD PIDI Material 3.",
        "derivado": "Calculado con las reglas de tono de Material 3 sobre las paletas PIDI. Revisar con Diseño.",
    },
    "color": {
        "paletas": palettes,
        "esquemas": {"light": scheme(light), "dark": scheme(dark)},
        "extendidos": {m: scheme(v) for m, v in extended.items()},
    },
    "tipografia": {
        "familia": "Roboto",
        "escala": {
            k: {"tamano": s, "alturaLinea": lh, "tracking": tr, "peso": w}
            for k, (s, lh, tr, w) in type_scale.items()
        },
    },
    "forma": {
        "nota": "PIDI usa esquinas de 4 px en controles (botones, botones segmentados, buscador, campos, chips). Contenedores grandes usan la escala M3.",
        "control": 4,
        "escala": {"none": 0, "extraSmall": 4, "small": 8, "medium": 12, "large": 16, "extraLarge": 28, "full": 9999},
    },
    "espacio": {"base": 4, "xxs": 4, "xs": 8, "sm": 12, "md": 16, "lg": 24, "xl": 32, "xxl": 48},
    "elevacion": {"nivel0": 0, "nivel1": 1, "nivel2": 3, "nivel3": 6, "nivel4": 8, "nivel5": 12},
    "interaccion": {
        "areaTactilMinima": 48,
        "altoControl": 40,
        "altoCampoTexto": 40,
        "anchoFoco": 2,
        "opacidadEstados": {"hover": 0.08, "foco": 0.10, "pulsado": 0.10, "arrastre": 0.16},
        "opacidadDeshabilitado": {"contenido": 0.38, "contenedor": 0.12},
        "campoTexto": {"etiqueta": "fija arriba de la caja (no flotante)"},
    },
}

out = Path(__file__).resolve().parent.parent / "tokens" / "pidi-tokens.json"
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(json.dumps(tokens, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print("Escrito", out)
