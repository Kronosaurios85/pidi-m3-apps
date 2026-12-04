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
   - Espacio y medidas: `PidiSpacing.*`, `PidiDimens.*`, `PidiShapes.control` / `PidiRadius.control`.
3. Usa solo los componentes del archivo `mapa-componentes.md` con estado **Existe** o **Parcial**. No uses los **Faltantes** (FAB, carrusel, sliders, hojas, avatares, barras de herramientas, grupos de botones).
4. En Compose, los botones son `PidiFilledButton`, `PidiTonalButton`, `PidiOutlinedButton`, `PidiTextButton` y `PidiElevatedButton`. En Flutter, los botones de Material 3 ya tienen el estilo PIDI.
5. Los campos de texto son `PidiTextField`, con etiqueta visible arriba.
6. Una sola acción principal (botón Filled) por pantalla.
7. El beige `primary` nunca se usa como color de texto sobre fondo claro; para enlaces y texto de acción usa `accionTexto`.
8. Accesibilidad: área táctil mínima de 48, foco visible, descripción de contenido en cada icono sin texto, contraste AA.
9. Textos en español y hablando de **tú** a la persona usuaria («Escribe tu correo», no «Escriba su correo»).
10. Toda pantalla debe verse bien en tema claro y oscuro.

## Patrones de pantalla

- **Inicio de sesión:** barra superior con título, campos `PidiTextField` (usuario y contraseña), botón Filled «Iniciar sesión» y botón Text «¿Olvidaste tu contraseña?».
- **Listado:** barra superior, buscador opcional, `ListItem` / `ListTile` con divisores, estado vacío con mensaje y acción.
- **Detalle:** barra superior con regresar, tarjeta o lista de datos, acción principal al final.
- **Formulario:** campos agrupados por sección, ayuda bajo cada campo, botones «Cancelar» (Outlined) y «Guardar» (Filled) al final.
- **Confirmación destructiva:** `AlertDialog` con título que nombra la acción y botones «Cancelar» y la acción (por ejemplo «Eliminar»).
