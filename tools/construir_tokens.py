"""Construye tokens/pidi-tokens.json a partir del sistema de diseño PIDI Material 3.

Fuentes (versión 14 del maestro XD «PIDI-M3-Maestro.xd», observaciones PIDI del 8 dic 2026):
  - Tema Light: tabla de roles de la biblioteca XD (docs/biblioteca-xd/fundamentos.md).
  - Colores PIDI sin rol en M3, estados, forma, espacio y tipografía: fichas de
    docs/sistema-diseno/fundamentos (color, estados-e-interaccion, tipografia,
    forma-espacio-elevacion) y docs/mapeo-pidi-material3.md.
  - Familia de mensajes y colores de apoyo del tema oscuro: paquete pidi_material.
  - Tema Dark: PIDI no lo define. Se calcula con las reglas de tono de Material 3
    sobre las paletas PIDI, con el fondo PIDI #22222C (propuesta de Desarrollo, v1.1).

Cada valor lleva su origen:
  - "pidi":     definido por PIDI o por el maestro XD.
  - "derivado": calculado con reglas de Material 3 sobre la paleta PIDI. Revisar con Diseño.
"""
import json
from pathlib import Path

from color_lab import hex_to_lab, tone

VERSION = "1.3.1"

KEYS = {
    "primary": "#C5A989",
    "secondary": "#454247",
    "tertiary": "#DDD4CE",
    "error": "#AA1700",
    "neutral": "#575453",
    "neutralVariant": "#828A91",
    "success": "#199A56",
}
TONES = [0, 10, 20, 25, 30, 35, 40, 50, 60, 70, 75, 80, 87, 90, 92, 94, 95, 96, 98, 99, 100]

palettes = {
    name: {"clave": key, "tonos": {str(t): tone(key, t) for t in TONES}}
    for name, key in KEYS.items()
}
T = lambda fam, t: palettes[fam]["tonos"][str(t)]  # noqa: E731

P, D = "pidi", "derivado"

# ------------------------------------------------------------------ Tema Light (maestro XD)
light_hex = {
    "primary": "#C5A989", "onPrimary": "#262626",
    "primaryContainer": "#EEE5DC", "onPrimaryContainer": "#453B30",
    "secondary": "#454247", "onSecondary": "#FFFFFF",
    "secondaryContainer": "#ECECED", "onSecondaryContainer": "#181719",
    "tertiary": "#DDD4CE", "onTertiary": "#262626",
    "tertiaryContainer": "#FCFBFA", "onTertiaryContainer": "#4D4A48",
    "error": "#AA1700", "onError": "#FFFFFF",
    "errorContainer": "#E5B7B0", "onErrorContainer": "#262626",
    "background": "#FAFAFA", "onBackground": "#262626",
    "surface": "#FAFAFA", "onSurface": "#262626",
    "surfaceVariant": "#EBEBEB", "onSurfaceVariant": "#575453",
    "outline": "#4E5357", "outlineVariant": "#C5C9CC",
    "shadow": "#000000", "scrim": "#121212",
    "inverseSurface": "#121212", "inverseOnSurface": "#FFFFFF", "inversePrimary": "#C5A989",
    "primaryFixed": "#EEE5DC", "onPrimaryFixed": "#453B30",
    "primaryFixedDim": "#C5A989", "onPrimaryFixedVariant": "#594C3E",
    "secondaryFixed": "#ECECED", "onSecondaryFixed": "#181719",
    "secondaryFixedDim": "#C7C6C8", "onSecondaryFixedVariant": "#302E32",
    "tertiaryFixed": "#F5F2F0", "onTertiaryFixed": "#4D4A48",
    "tertiaryFixedDim": "#DDD4CE", "onTertiaryFixedVariant": "#635F5D",
    "surfaceDim": "#E0E0E0", "surfaceBright": "#FFFFFF",
    "surfaceContainerLowest": "#FFFFFF", "surfaceContainerLow": "#F9FAFA",
    "surfaceContainer": "#F2F3F4", "surfaceContainerHigh": "#ECECED",
    "surfaceContainerHighest": "#EBEBEB",
}
light = {k: (v, P) for k, v in light_hex.items()}
# PIDI no tiñe las superficies elevadas (mapeo: surfaceTint transparente). En código el
# tinte toma el color de la superficie, que equivale a no teñir.
light["surfaceTint"] = ("#FAFAFA", P)

# ------------------------------------------------------------------ Tema Dark (derivado)
SUPERFICIE_OSCURA = "#22222C"
L_FONDO = hex_to_lab(SUPERFICIE_OSCURA)[0]
# Escalera de superficies de M3 relativa al fondo (en M3 el fondo es el tono 6):
# lowest 4, low 10, container 12, high 17, highest 22, bright 24.
sup = lambda delta: tone(SUPERFICIE_OSCURA, L_FONDO + delta)  # noqa: E731

dark = {
    "primary": (T("primary", 80), D), "onPrimary": (T("primary", 20), D),
    "primaryContainer": (T("primary", 30), D), "onPrimaryContainer": (T("primary", 90), D),
    "secondary": (T("secondary", 80), D), "onSecondary": (T("secondary", 20), D),
    "secondaryContainer": (T("secondary", 30), D), "onSecondaryContainer": (T("secondary", 90), D),
    "tertiary": (T("tertiary", 80), D), "onTertiary": (T("tertiary", 20), D),
    "tertiaryContainer": (T("tertiary", 30), D), "onTertiaryContainer": (T("tertiary", 90), D),
    "error": (T("error", 80), D), "onError": (T("error", 20), D),
    "errorContainer": (T("error", 30), D), "onErrorContainer": (T("error", 90), D),
    "background": (SUPERFICIE_OSCURA, P), "onBackground": (T("neutral", 90), D),
    "surface": (SUPERFICIE_OSCURA, P), "onSurface": (T("neutral", 90), D),
    "surfaceVariant": (T("neutralVariant", 30), D), "onSurfaceVariant": (T("neutralVariant", 80), D),
    "outline": (T("neutralVariant", 60), D), "outlineVariant": (T("neutralVariant", 30), D),
    "shadow": ("#000000", D), "scrim": ("#000000", D),
    "inverseSurface": (T("neutral", 90), D), "inverseOnSurface": (T("neutral", 20), D),
    "inversePrimary": (T("primary", 40), D), "surfaceTint": (SUPERFICIE_OSCURA, P),
    # Los roles «fixed» son iguales en claro y oscuro.
    **{k: light[k] for k in light if "Fixed" in k},
    "surfaceDim": (SUPERFICIE_OSCURA, P),
    "surfaceContainerLowest": (sup(-2), D),
    "surfaceContainerLow": (sup(4), D),
    "surfaceContainer": (sup(6), D),
    "surfaceContainerHigh": (sup(11), D),
    "surfaceContainerHighest": (sup(16), D),
    "surfaceBright": (sup(18), D),
}

# ------------------------------------------------------------------ Colores PIDI sin rol en M3
# Nombres de las fichas: pidi-borde-activo, pidi-foco, pidi-accion-hover, etc.
extended = {
    "light": {
        # Interacción
        "bordeActivo": ("#8A7660", P),          # pidi-borde-activo: indicadores, iconos y trazos finos que M3 pinta en primary
        "foco": ("#4D4A48", P),                 # pidi-foco: anillo de foco de teclado
        "accionHover": ("#B1987B", P),          # pidi-accion-hover
        "accionPresionada": ("#9E876E", P),     # pidi-accion-presionada
        "estadoHover": ("#EEE5DC", P),          # hover sobre superficie
        "estadoPresionado": ("#DCCBB8", P),     # pidi-estado-presionado
        "beigeClaro": ("#F9F6F3", P),           # pidi-beige-claro: hover del botón Outlined
        "inactivoFondo": ("#EBEBEB", P),        # pidi-inactivo-fondo
        "inactivoTexto": ("#575453", P),        # pidi-inactivo-texto
        "accionTexto": ("#453B30", P),          # texto de botón Text y enlaces (el beige no es para texto)
        # Encabezado institucional
        "encabezadoApp": ("#181719", P),        # pidi-encabezado-app
        "sobreEncabezadoApp": ("#FFFFFF", P),   # pidi-sobre-encabezado
        # Mensajes: informativo, éxito, alerta, error y emergencia
        "informativoFondo": ("#D2E7FF", P),
        "informativoBorde": ("#0062B8", P),
        "informativoTexto": ("#004A8A", P),
        "success": ("#199A56", P),              # éxito: borde e icono
        "onSuccess": ("#FFFFFF", P),
        "successContainer": ("#BAECD1", P),     # éxito: fondo
        "onSuccessContainer": ("#262626", P),
        "alertaFondo": ("#FDEEB0", P),
        # #C6A000 da 2.1:1 sobre alertaFondo (borde e icono piden 3:1). Revisar con Diseño.
        "alertaBorde": (tone("#C6A000", 50), D),
        "emergenciaFondo": ("#881200", P),
        "sobreEmergencia": ("#FFFFFF", P),
    },
    "dark": {
        "bordeActivo": (T("primary", 80), D),
        "foco": ("#F9F6F3", P),                 # foco sobre oscuro
        "accionHover": (T("primary", 75), D),
        "accionPresionada": (T("primary", 70), D),
        "estadoHover": (T("primary", 25), D),
        "estadoPresionado": (T("primary", 35), D),
        "beigeClaro": (T("primary", 20), D),
        "inactivoFondo": ("#2E2E2E", P),
        "inactivoTexto": ("#9EA1A3", P),
        "accionTexto": (T("primary", 80), D),
        "encabezadoApp": ("#171717", P),
        "sobreEncabezadoApp": ("#FAFAFA", P),
        "informativoFondo": ("#0B2A47", P),
        # #0062B8 da 2.4:1 sobre el fondo oscuro (borde e icono piden 3:1). Revisar con Diseño.
        "informativoBorde": (tone("#0062B8", 70), D),
        "informativoTexto": ("#D2E7FF", P),
        "success": (T("success", 80), D),
        "onSuccess": (T("success", 20), D),
        "successContainer": ("#103A24", P),
        "onSuccessContainer": (T("neutral", 90), D),
        "alertaFondo": ("#3D3410", P),
        "alertaBorde": ("#C6A000", P),
        "emergenciaFondo": ("#881200", P),
        "sobreEmergencia": ("#FFFFFF", P),
    },
}


def scheme(d):
    return {k: {"valor": v, "origen": o} for k, (v, o) in d.items()}


# ------------------------------------------------------------------ Tipografía (escala responsiva PIDI)
# tamaño en sp, alto de línea = tamaño × factor PIDI, tracking 0, peso numérico.
def estilo(size, weight, factor):
    return {"tamano": size, "alturaLinea": round(size * factor, 1), "tracking": 0, "peso": weight}


type_scale = {
    "displayLarge": estilo(52, 700, 1.15),    # h1
    "displayMedium": estilo(48, 700, 1.15),   # h2
    "displaySmall": estilo(40, 700, 1.2),     # h3
    "headlineLarge": estilo(28, 700, 1.2),    # h4
    "headlineMedium": estilo(24, 700, 1.25),  # h5
    "headlineSmall": estilo(20, 700, 1.3),    # h6
    "titleLarge": estilo(20, 700, 1.3),       # h6
    "titleMedium": estilo(16, 700, 1.5),      # p3
    "titleSmall": estilo(14, 500, 1.45),      # texto-pequeño-medium
    "bodyLarge": estilo(16, 400, 1.5),        # p1
    "bodyMedium": estilo(14, 400, 1.45),      # texto-pequeño
    "bodySmall": estilo(12, 400, 1.4),        # xs
    "labelLarge": estilo(14, 700, 1.45),      # botón
    "labelMedium": estilo(12, 500, 1.4),      # etiqueta de campo
    "labelSmall": estilo(11, 500, 1.4),       # insignias
}

tokens = {
    "$schema": "pidi-m3-tokens/1.0",
    "nombre": "PIDI Material 3",
    "version": VERSION,
    "fuente": "Maestro XD PIDI Material 3 v14 (observaciones PIDI del 8 dic 2026) y fichas del sistema de diseño.",
    "descripcion": "Tokens de diseño PIDI Material 3 para apps (Jetpack Compose y Flutter). Fuente única: los temas se generan con tools/generar_temas.py.",
    "origenes": {
        "pidi": "Definido por PIDI o por el maestro XD PIDI Material 3.",
        "derivado": "Calculado con las reglas de tono de Material 3 sobre las paletas PIDI. Revisar con Diseño.",
    },
    "color": {
        "paletas": palettes,
        "esquemas": {"light": scheme(light), "dark": scheme(dark)},
        "extendidos": {m: scheme(v) for m, v in extended.items()},
    },
    "tipografia": {"familia": "Roboto", "escala": type_scale},
    "forma": {
        "nota": "radius-100 (4) botones, campos, menús, snackbar, tooltip; radius-150 (6) chips, combos, calendario; radius-200 (8) tarjetas; radius-300 (12) diálogos, hojas, FAB, barras de herramientas; full solo círculos.",
        "control": 4,
        "chip": 6,
        "tarjeta": 8,
        "modal": 12,
        "escala": {"none": 0, "extraSmall": 4, "small": 6, "medium": 8, "large": 12, "extraLarge": 12, "full": 9999},
    },
    "espacio": {
        "base": 8,
        "xxs": 4, "xs": 8, "sm": 12, "md": 16, "entreAcciones": 20, "lg": 24, "xl": 32, "xxl": 48,
    },
    "elevacion": {
        "nota": "Sombras negras al 24 %; las superficies no se tiñen al elevarse.",
        "opacidadSombra": 0.24,
        "menu": 2, "snackbar": 3, "hoja": 6, "dialogo": 8,
    },
    "interaccion": {
        "areaTactilMinima": 48,
        "altoControl": 40,
        "altoCampoTexto": 40,
        "altoChip": 32,
        "altoBuscador": 48,
        "altoElementoMenu": 44,
        "altoFilaLista": 56,
        "altoFilaLista2": 72,
        "altoFilaLista3": 88,
        "altoFilaDensa": 48,
        "altoFilaCompacta": 40,
        "tamanoProgresoCircular": 48,
        "altoBarraApp": 64,
        "anchoFoco": 2,
        "separacionFoco": 3,
        "grosorIndicadorPestana": 4,
        "grosorProgreso": 4,
        "opacidadVelo": 0.32,
        "ripple": False,
        "estados": "Sin ondas (ripple). Hover y pulsado con colores explícitos; foco con anillo sólido de 2 px a 3 px del contenedor visible.",
        "seleccion": "Relleno beige primary (#C5A989), hover accionHover, presionado accionPresionada; contenido sobre la selección en onPrimary. Fuera de la selección, el contenido que M3 pinta en primary usa bordeActivo (#8A7660).",
        "mensajeErrorPredeterminado": "Ingresa un valor válido",
        "campoTexto": {"etiqueta": "fija arriba de la caja en labelMedium (no flotante)"},
    },
}

out = Path(__file__).resolve().parent.parent / "tokens" / "pidi-tokens.json"
out.parent.mkdir(parents=True, exist_ok=True)
out.write_text(json.dumps(tokens, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
print("Escrito", out)
