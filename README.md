# PIDI Material 3 para apps

Paquete para el equipo de Desarrollo de apps: lleva el sistema de diseño PIDI Material 3 (la biblioteca XD del equipo de Diseño) a **Jetpack Compose** y **Flutter**.

## Contenido

| Carpeta | Qué es | Para quién |
|---|---|---|
| `tokens/pidi-tokens.json` | Fuente única: colores Light/Dark, paletas tonales, tipografía, forma, espacio, elevación e interacción | Diseño y Desarrollo |
| `android/pidi-theme/` | Módulo de librería Android con `PidiTheme` y componentes PIDI para Compose | Desarrollo Kotlin |
| `flutter/pidi_theme/` | Paquete Dart con `PidiTheme.light/dark` y `PidiTextField` | Desarrollo Flutter |
| `docs/mapa-componentes.md` | Qué componente de código corresponde a cada componente de la biblioteca XD y cuáles están aprobados | Todos |
| `flutter/ejemplo_pantallas/` | App de ejemplo con 9 pantallas completas hechas solo con componentes PIDI; también genera capturas | Desarrollo Flutter |
| `docs/capturas/` | Capturas de esas pantallas en claro y oscuro | Todos |
| `docs/instrucciones-ia.md` | Reglas para que un asistente de IA genere pantallas PIDI | Desarrollo |
| `tools/` | Scripts que construyen los tokens y generan los temas | Quien mantenga el sistema |

## Inicio rápido

**Compose**
```kotlin
PidiTheme {
    PidiFilledButton(onClick = { /* … */ }) { Text("Guardar") }
}
```

**Flutter**
```dart
import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

MaterialApp(theme: PidiTheme.light, darkTheme: PidiTheme.dark, home: const MiPantalla());
```

Más detalle en el README de cada librería.

## Cómo se mantiene

1. Diseño cambia un valor (por ejemplo, un color) en `tokens/pidi-tokens.json`. Si cambia una clave o un color base PIDI, se edita `tools/construir_tokens.py` y se ejecuta.
2. Se ejecuta `python3 tools/generar_temas.py` (Python 3, sin dependencias).
3. Se sube la versión de las dos librerías y se publican. Todas las apps reciben el cambio al actualizar la dependencia.

## Origen de los colores

Cada color en `pidi-tokens.json` indica su `origen`:
- **pidi:** definido por PIDI o usado en la biblioteca XD.
- **derivado:** calculado con las reglas de tono de Material 3 sobre las paletas PIDI. Diseño debe validarlo.

El tema **Dark** es una propuesta: PIDI no define tema oscuro. Se calcula con las reglas de tono de Material 3 sobre las paletas PIDI; el único valor fijo es el fondo `#22222C`, y las superficies (tarjetas, menús, hojas) se aclaran a partir de él con su mismo tono.

## Versiones

- Flutter 3.47 o posterior (el equipo usa 3.50). Material se importa de `package:material_ui/material_ui.dart`: desde Flutter 3.47, `package:flutter/material.dart` está obsoleto.
- Android Gradle Plugin 9 y Compose BOM 2026.12.00 (ver el README de `android/pidi-theme` si el proyecto sigue en AGP 8).

## Pendientes de validar con Diseño

- Roles derivados del tema claro (contenedores de superficie, `secondaryContainer`, `errorContainer`, roles fixed).
- Tema oscuro completo, en especial el fondo `#22222C` (gris azulado) junto a textos y bordes de matiz cálido.
- `success` (#199A56) con texto blanco tiene contraste 3.6:1: sirve para iconos y texto grande, no para texto normal.
- `accionTexto` (#453B30) para botones Text/Outlined y enlaces, en lugar del beige `primary`, que no cumple AA como texto.
- Escala de radios para contenedores (tarjetas 12, diálogos 28): se tomó de M3; los controles usan 4.
