# Mapa de componentes PIDI Material 3 → código

Relaciona cada componente de la biblioteca XD «PIDI Material 3» (maestro v14, observaciones PIDI del 8 dic 2026) con su equivalente en Jetpack Compose (Material 3) y en Flutter.

**Estado en PIDI** viene de las fichas del sistema de diseño:
- **Existe en PIDI:** se usa en producción.
- **Parcial:** existe una parte o un equivalente; revisa la ficha antes de usarlo.
- **Faltante:** no se usa en producción hasta que Diseño apruebe su propuesta.
- **No PIDI:** variante de M3 que PIDI no usa.

En Flutter, el tema `PidiTheme` ya aplica el estilo PIDI a todos los widgets de la tabla. En Compose, el tema aplica colores, tipografía y formas; los estados de hover y pulsado, el anillo de foco y los indicadores en `bordeActivo` vienen en los componentes `Pidi*`, y la selección beige de los demás componentes en `PidiDefaults.*Colors()`.

## Reglas comunes

- **Sin ondas (ripple).** Hover y pulsado usan colores explícitos PIDI.
- **Foco de teclado:** anillo sólido de 2 dp `foco` (#4D4A48), a 3 dp del contenedor visible y con su radio + 3 (radio 0 → 2). Lo llevan todos los componentes con estado Focused. En Flutter el tema lo dibuja como borde del control; para el anillo exacto envuelve el control en `PidiFocusRing`. En Compose lo dibujan los componentes `Pidi*` y el modificador `Modifier.pidiFocusRing`.
- **Selección en beige:** relleno `primary` (#C5A989), hover `accionHover` (#B1987B), presionado `accionPresionada` (#9E876E) y contenido `onPrimary` (#262626). Aplica a segmentados, chips, navegación, listas y selector de periodo.
- **Radios:** 4 controles, menús, snackbar y tooltip · 6 chips, combos y calendario · 8 tarjetas · 12 diálogos y hojas.
- **El beige es solo relleno.** Texto, iconos y trazos finos que M3 pinta en `primary` usan `bordeActivo` (#8A7660); el texto de acción usa `accionTexto` (#453B30).
- **Deshabilitado:** fondo `inactivoFondo` y texto `inactivoTexto`.

| Componente (biblioteca XD) | Estado en PIDI | Jetpack Compose | Flutter | Nota PIDI |
|---|---|---|---|---|
| Barras de aplicación | Existe | `TopAppBar` | `AppBar` | 64 de alto, superficie con borde inferior; encabezado institucional en `encabezadoApp` |
| Botón Filled | Existe | `PidiFilledButton` | `FilledButton` | Primario. Hover #B1987B, pulsado #9E876E |
| Botón Outlined | Existe | `PidiOutlinedButton` | `OutlinedButton` | Secundario. Fondo blanco, borde `primary`, texto `onSurface`; hover `beigeClaro` y borde `bordeActivo` |
| Botón Text | Existe | `PidiTextButton` | `TextButton` | Texto `accionTexto`; hover `estadoHover` |
| Botón Tonal | No PIDI | (`PidiTonalButton`, obsoleto) | (`FilledButton.tonal`) | Usa Outlined |
| Botón Elevated | No PIDI | (`PidiElevatedButton`, obsoleto) | (`ElevatedButton`, se ve como Outlined) | Usa Outlined |
| Botones de icono | Existe | `IconButton`, `FilledIconButton`, `OutlinedIconButton` | `IconButton`, `IconButton.filled`, `IconButton.outlined` | Icono 24 `onSurfaceVariant`; hover `surfaceContainer`; nombre accesible siempre |
| Botones segmentados | Existe | `SingleChoiceSegmentedButtonRow` + `SegmentedButton(shape = PidiShapes.control, colors = PidiDefaults.segmentedButtonColors())` | `SegmentedButton` | 40 de alto, borde `outline`; seleccionado beige con contenido `onPrimary` |
| Campos de texto | Existe | `PidiTextField` | `PidiTextField` | Etiqueta `labelMedium` arriba, caja blanca de 40, foco 2 px `bordeActivo`; `required`/`obligatorio` agrega asterisco; error predeterminado «Ingresa un valor válido» (`PidiTextos`) |
| Checkbox | Existe | `PidiCheckbox` | `Checkbox`, `CheckboxListTile` | Caja con borde `outline`; seleccionada `primary` con marca `onPrimary` |
| Radio | Existe | `PidiRadioButton` | `Radio` / `RadioGroup`, `RadioListTile` | Seleccionado en `bordeActivo` |
| Switch | Existe | `PidiSwitch` | `Switch`, `SwitchListTile` | Encendido: pista `primary` con borde `bordeActivo` |
| Diálogos | Existe | `AlertDialog` (`shape = PidiShapes.modal`) | `AlertDialog` | `surfaceContainerHigh`, radio 12, título `headlineMedium`, velo al 32 % |
| Snackbar | Existe | `SnackbarHost` + `Snackbar` | `ScaffoldMessenger.showSnackBar` | `inverseSurface`, radio 4, acción `inversePrimary` |
| Pestañas | Existe | `PrimaryTabRow` + `TabRowDefaults.PrimaryIndicator(color = PidiTheme.colors.bordeActivo, height = 4.dp)` | `TabBar` | Indicador de 4 e icono activo en `bordeActivo`; texto activo `onSurface` (pendiente de Diseño); foco con anillo rectangular |
| Indicadores de progreso | Existe | `LinearProgressIndicator` / `CircularProgressIndicator` con `color = PidiTheme.colors.bordeActivo`, `trackColor = MaterialTheme.colorScheme.primaryContainer` | `LinearProgressIndicator`, `CircularProgressIndicator` | Avance `bordeActivo`, pista `primaryContainer` (#EEE5DC); lineal de 4, circular de 48 con trazo de 4; pasos de 10 % |
| Selectores de fecha | Existe | `DatePicker`, `DatePickerDialog` | `showDatePicker` | `surfaceContainerHigh`, radio 6; día seleccionado `primary`; selector de periodo con radio 4, fondo blanco y selección beige; fechas dd/mm/aaaa |
| Tooltips | Existe | `TooltipBox` + `PlainTooltip` | `Tooltip` | `inverseSurface`, radio 4, `bodySmall` |
| Selectores de hora | Parcial | `TimeInput(colors = PidiDefaults.timePickerColors())` | `showTimePicker` | Equivale al selector de teclado PIDI; 24 horas; manecilla del reloj en `bordeActivo` de 2 |
| Búsqueda | Parcial | `SearchBar` (`shape = PidiShapes.control`) | `SearchBar`, `SearchAnchor` | 48 de alto, `surfaceContainerHigh`, foco con borde `bordeActivo` |
| Chips | Parcial | `FilterChip`, `InputChip` (`shape = PidiShapes.chip`, `colors = PidiDefaults.filterChipColors()`) | `FilterChip`, `InputChip` | 32 de alto, radio 6, borde `outline`; seleccionado beige con contenido `onPrimary`. Assist y Suggestion fuera del arquetipo |
| Divisores | Parcial | `HorizontalDivider`, `VerticalDivider` | `Divider`, `VerticalDivider` | 1 px `outlineVariant` |
| Insignias | Parcial | `BadgedBox` + `Badge` | `Badge` | Punto de 6 o insignia de 16; `error` |
| Listas | Parcial | `ListItem` en `LazyColumn` (`PidiDefaults.listItemSelectedColors()` en la fila seleccionada) | `ListTile` en `ListView` | 56 / 72 / 88 de alto según líneas, densidades de 48 y 40 (`PidiDimens`); texto largo cortado con «…» (`maxLines` + `overflow = Ellipsis`); seleccionado beige |
| Menús | Parcial | `DropdownMenu`, `ExposedDropdownMenuBox` | `MenuAnchor`, `DropdownMenu` | `surfaceContainer`, radio 4, elementos de 44; hover `surfaceContainerHighest`; en Flutter el desplegable mide 40. Variante Vibrant del maestro (#EEE5DC, hover #DCCBB8) sin uso en apps |
| Navegación: riel | Parcial | `NavigationRail` (`PidiDefaults.navigationRailItemColors()`) | `NavigationRail` | Riel de 56 (menú lateral PIDI); destino activo en beige con icono `onPrimary`, etiqueta en negrita |
| Navegación: barra inferior | Faltante | `NavigationBar` (`PidiDefaults.navigationBarItemColors()`) | `NavigationBar` | Destino activo en beige. Ver nota abajo |
| Tarjetas | Parcial | `OutlinedCard` (`shape = PidiShapes.card`) | `Card.outlined` | Radio 8, relleno 24, borde `outlineVariant`; sin tinte |
| Avatares | Faltante | — | — | No usar hasta aprobación |
| Barras de herramientas | Faltante | — | — | Propuesta para visores de documentos; botones de icono en cuadrado de radio 12. No usar hasta aprobación |
| FAB | Faltante | (`FloatingActionButton`) | (`FloatingActionButton`) | En escritorio usa un botón Filled en el encabezado de la sección |
| Grupos de botones, split, toggle | Faltante | — | — | Para Cancelar/Guardar usa dos botones. El split del maestro es un solo componente con estados por parte |
| Hojas inferior y lateral | Faltante | (`ModalBottomSheet`) | (`showModalBottomSheet`) | No usar hasta aprobación |
| Carrusel | Faltante | (`HorizontalMultiBrowseCarousel`) | (`CarouselView`) | No usar hasta aprobación |
| Sliders | Faltante | (`Slider`) | (`Slider`) | No usar hasta aprobación |

Los equivalentes entre paréntesis existen en Material 3, pero PIDI todavía no los aprueba.

**Nota sobre la barra de navegación inferior:** la ficha de navegación la marca como faltante en PIDI (PIDI usa el menú lateral). En apps móviles con 3 a 5 destinos es el patrón de Material; el tema ya la estiliza (`surfaceContainer`, destino activo en beige), pero su uso en producción necesita la aprobación de Diseño.

## Colores PIDI fuera de ColorScheme

Compose: `PidiTheme.colors.<token>` · Flutter: `context.pidiColors.<token>`

| Token | Claro | Uso |
|---|---|---|
| `bordeActivo` | #8A7660 | Radio seleccionado, pestaña activa, progreso, campo y buscador enfocados, borde del switch encendido |
| `foco` | #4D4A48 | Anillo de foco de teclado |
| `accionHover` / `accionPresionada` | #B1987B / #9E876E | Hover y pulsado del botón Filled |
| `estadoHover` / `estadoPresionado` | #EEE5DC / #DCCBB8 | Hover y pulsado sobre superficie |
| `beigeClaro` | #F9F6F3 | Hover del botón Outlined |
| `inactivoFondo` / `inactivoTexto` | #EBEBEB / #575453 | Controles deshabilitados |
| `accionTexto` | #453B30 | Texto del botón Text y enlaces |
| `encabezadoApp` / `sobreEncabezadoApp` | #181719 / #FFFFFF | Encabezado institucional |
| `informativoFondo` / `informativoBorde` / `informativoTexto` | #D2E7FF / #0062B8 / #004A8A | Mensaje informativo |
| `successContainer` / `success` / `onSuccessContainer` | #BAECD1 / #199A56 / #262626 | Mensaje de éxito: fondo, borde e icono, texto |
| `alertaFondo` / `alertaBorde` | #FDEEB0 / #C6A000 | Mensaje de alerta (texto en `onSurface`) |
| `errorContainer` / `error` | #E5B7B0 / #AA1700 | Mensaje de error (en `ColorScheme`) |
| `emergenciaFondo` / `sobreEmergencia` | #881200 / #FFFFFF | Mensaje de emergencia |

Los mensajes siempre llevan texto, icono y color; nunca solo color.
