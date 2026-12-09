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
| `docs/capturas/` | Capturas de esas pantallas en claro y oscuro (son de la v1.1.1: regenerarlas con `flutter test test/capturas_test.dart`) | Todos |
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

## Origen de los valores

Desde la versión 1.3.0 el paquete sigue el **maestro XD PIDI Material 3 v14** (observaciones PIDI del 8 dic 2026) y las fichas del sistema de diseño (`docs/sistema-diseno` del proyecto de Diseño):

- **Tema claro:** los 49 roles salen de la tabla de la biblioteca XD. Ningún color del tema claro es derivado.
- **Colores PIDI sin rol en M3:** `bordeActivo`, `foco`, hover y pulsado, inactivo, encabezado institucional y la familia de mensajes.
- **Estados:** sin ondas (ripple); hover y pulsado con colores explícitos; foco con anillo de 2 px a 3 px del contenedor.
- **Selección:** beige `#C5A989` (hover #B1987B, presionado #9E876E) con contenido `onPrimary`; indicadores, iconos y trazos en `#8A7660`.
- **Tipografía:** escala responsiva PIDI (títulos en Bold, tracking 0).
- **Forma:** 4 · 6 · 8 · 12 px.

Cada color en `pidi-tokens.json` indica su `origen`:
- **pidi:** definido por PIDI o por el maestro XD.
- **derivado:** calculado con las reglas de tono de Material 3 sobre las paletas PIDI. Diseño debe validarlo.

El tema **Dark** es una propuesta: PIDI no define tema oscuro. Se calcula con las reglas de tono de Material 3 sobre las paletas PIDI; el único valor fijo es el fondo `#22222C`, y las superficies (tarjetas, menús, hojas) se aclaran a partir de él con su mismo tono. **No coincide con el tema Dark del maestro XD**, que tiene contenedores más oscuros que el fondo; hay que actualizar el maestro o volver a esta tabla cuando Diseño decida.

## Versiones

- Flutter 3.47 o posterior (el equipo usa 3.50). Material se importa de `package:material_ui/material_ui.dart`: desde Flutter 3.47, `package:flutter/material.dart` está obsoleto.
- Android Gradle Plugin 9 y Compose BOM 2026.12.00 (ver el README de `android/pidi-theme` si el proyecto sigue en AGP 8).

## Pendientes de validar con Diseño

**Contraste del contenido en `#8A7660` (maestro v14).** La regla «el contenido nunca va en beige» pide texto, iconos y trazos en `#8A7660`. El paquete la aplica a indicadores, iconos y trazos (necesitan 3:1), pero no en tres casos donde el texto no alcanza AA (4.5:1):

| Caso de la ficha | Contraste | Qué hace el paquete |
|---|---|---|
| Texto e iconos `#8A7660` sobre la selección beige (segmentados, chips) | 1.9:1 | `onPrimary` #262626 (6.8:1) |
| Texto de pestaña activa en `#8A7660` sobre el fondo | 4.2:1 | `onSurface` #262626; indicador e icono sí en `#8A7660` |
| Texto del botón Text en `#8A7660` | 4.2–4.3:1 | `accionTexto` #453B30 (10.5:1) |

Otros pendientes:
- Tema oscuro completo (propuesta; no coincide con el Dark del maestro XD), en especial el fondo `#22222C` junto a textos cálidos, y sus colores de estado, selección e indicadores (derivados).
- Barra de navegación inferior: la ficha la marca como faltante en PIDI, pero es el patrón de Material para apps móviles.
- `success` (#199A56) como color de texto o con texto blanco tiene contraste 3.5:1: sirve para iconos, bordes y texto grande.
- Anillo de foco: en Flutter el tema lo dibuja como borde del control; el anillo a 3 px de la ficha requiere `PidiFocusRing`.
- Bordes e iconos de mensajes (1.3.1): dos colores PIDI no llegaban al 3:1 que piden y se cambiaron por tonos derivados de su mismo matiz.

  | Color | Antes | Contraste | Ahora | Contraste |
  |---|---|---|---|---|
  | `alertaBorde` claro, sobre `alertaFondo` #FDEEB0 | #C6A000 | 2.1:1 | #907400 | 3.9:1 |
  | `informativoBorde` oscuro, sobre `informativoFondo` #0B2A47 | #0062B8 | 2.4:1 | #81AAFF | 6.4:1 |
- Checkbox marcado (1.3.1): relleno beige con borde `#8A7660`. Con el borde beige, el contorno sobre blanco daba 2.2:1.
