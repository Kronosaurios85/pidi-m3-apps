# Instrucciones para generar pantallas PIDI con IA

Copia este archivo como `CLAUDE.md` (o como instrucciones del asistente que uses) en la raíz de cada app. Así la IA genera pantallas con el sistema de diseño PIDI Material 3 y no inventa estilos.

---

## Sistema de diseño

Esta app usa **PIDI Material 3**. El tema ya está instalado:
- Jetpack Compose: módulo `pidi-theme`, paquete `mx.ine.pidi.theme`.
- Flutter: paquete `pidi_theme`. Importa Material de `package:material_ui/material_ui.dart`, nunca de `package:flutter/material.dart` (obsoleto desde Flutter 3.47).

## Reglas obligatorias

1. Envuelve la app con el tema PIDI: `PidiTheme { … }` en Compose, o `theme: PidiTheme.light, darkTheme: PidiTheme.dark` en Flutter.
2. **No escribas colores, tamaños de letra ni radios a mano.** Usa siempre:
   - Colores: `MaterialTheme.colorScheme.*` / `Theme.of(context).colorScheme.*` y `PidiTheme.colors.*` / `context.pidiColors.*`.
   - Tipografía: `MaterialTheme.typography.*` / `Theme.of(context).textTheme.*`.
   - Espacio y medidas: `PidiSpacing.*`, `PidiDimens.*`, `PidiShapes.*` / `PidiRadius.*`.
3. Usa solo los componentes del archivo `mapa-componentes.md` con estado **Existe** o **Parcial**. No uses los **Faltantes** (FAB, carrusel, sliders, hojas, avatares, barras de herramientas, grupos de botones) ni las variantes **No PIDI** (botones Tonal y Elevated, campos Filled, chips Assist y Suggestion). La barra de navegación inferior necesita la aprobación de Diseño.
4. En Compose, usa los componentes `Pidi*` cuando existan: `PidiFilledButton`, `PidiOutlinedButton`, `PidiTextButton`, `PidiTextField`, `PidiCheckbox`, `PidiRadioButton` y `PidiSwitch`. En Flutter, los widgets de Material 3 ya tienen el estilo PIDI.
5. Botones: Filled para la acción principal (una por pantalla o tarea) y Outlined para la secundaria. En escritorio, la secundaria a la izquierda y la primaria a la derecha, separadas `PidiSpacing.entreAcciones` (20). En móvil, apiladas a todo el ancho: Cancelar arriba y la primaria abajo. Etiquetas de máximo tres palabras con verbo en infinitivo.
6. Campos de texto: `PidiTextField`, con etiqueta visible arriba; nunca etiqueta flotante ni el marcador como etiqueta. Marca los obligatorios con `required` / `obligatorio`. Si no tienes un error específico, usa `PidiTextos` («Ingresa un valor válido»); si lo tienes, di cómo corregir.
7. Sin ondas (ripple): el tema ya las quita; no agregues `InkWell` con splash ni `indication` propias.
8. El beige `primary` es solo relleno: botón principal y selección (segmentados, chips, navegación, listas), siempre con contenido `onPrimary`. Texto, iconos y trazos finos que Material pinta en `primary` usan `bordeActivo`; el texto de acción usa `accionTexto`.
9. Mensajes (informativo, éxito, alerta, error, emergencia) con sus colores PIDI y siempre con texto e icono, no solo color.
10. Accesibilidad: área táctil mínima de 48, anillo de foco visible en todo control enfocable, nombre accesible en cada icono sin texto, contraste AA.
11. Listas: filas de 56, 72 u 88 según las líneas; el texto que no cabe se corta con «…» (`maxLines` y `overflow: TextOverflow.ellipsis` / `TextOverflow.Ellipsis`), nunca se encima.
12. Contenido: español de México, de **tú** («Escribe tu correo», no «Escriba su correo»), frases cortas, sin signos de exclamación ni emoji. Errores que dicen cómo corregir. Fechas en dd/mm/aaaa y horas en formato de 24 horas.
13. Toda pantalla debe verse bien en tema claro y oscuro. El tema claro es el de producción; el oscuro es una propuesta.

## Patrones de pantalla

- **Inicio de sesión:** barra superior con título, campos `PidiTextField` (usuario y contraseña), botón Filled «Iniciar sesión» y botón Text «¿Olvidaste tu contraseña?».
- **Listado:** barra superior, buscador opcional, `ListItem` / `ListTile` con divisores, estado vacío con mensaje y acción.
- **Detalle:** barra superior con regresar, tarjeta o lista de datos, acción principal al final.
- **Formulario:** campos agrupados por sección, ayuda bajo cada campo, botones «Cancelar» (Outlined) y «Guardar» (Filled) al final.
- **Confirmación destructiva:** `AlertDialog` cuyo título es una pregunta que nombra el objeto («¿Eliminar la solicitud 2027-0142?»), un texto con la consecuencia («No podrás recuperarla.») y botones «Cancelar» y la acción («Eliminar»).
- **Estado vacío:** dice qué falta y cómo empezar: «Aún no tienes solicitudes. Crea la primera con Nueva solicitud.»
