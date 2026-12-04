# Mapa de componentes PIDI Material 3 → código

Relaciona cada componente de la biblioteca XD «PIDI Material 3» con su equivalente en Jetpack Compose (Material 3) y en Flutter.

**Estado en PIDI** viene de las fichas del sistema de diseño:
- **Existe en PIDI:** se usa en producción.
- **Parcial:** existe una parte o un equivalente; revisa la ficha antes de usarlo.
- **Faltante:** no se usa en producción hasta que Diseño apruebe su propuesta.

| Componente (biblioteca XD) | Estado en PIDI | Jetpack Compose | Flutter | Nota PIDI |
|---|---|---|---|---|
| Barras de aplicación | Existe | `TopAppBar`, `CenterAlignedTopAppBar` | `AppBar` | — |
| Botón Filled | Existe | `PidiFilledButton` | `FilledButton` | 4 px de radio |
| Botón Tonal | Existe | `PidiTonalButton` | `FilledButton.tonal` | 4 px de radio |
| Botón Outlined | Existe | `PidiOutlinedButton` | `OutlinedButton` | Texto en café `accionTexto` |
| Botón Text | Existe | `PidiTextButton` | `TextButton` | Texto en café `accionTexto` |
| Botón Elevated | Existe | `PidiElevatedButton` | `ElevatedButton` | Solo sobre imagen o patrón |
| Botones de icono | Existe | `IconButton`, `FilledIconButton`, `OutlinedIconButton` | `IconButton`, `IconButton.filled`, `IconButton.outlined` | Área táctil de 48 |
| Botones segmentados | Existe | `SingleChoiceSegmentedButtonRow` + `SegmentedButton(shape = PidiShapes.control)` | `SegmentedButton` | 4 px de radio |
| Campos de texto | Existe | `PidiTextField` | `PidiTextField` | Etiqueta fija arriba, caja de 40 |
| Checkbox | Existe | `Checkbox`, `TriStateCheckbox` | `Checkbox` | — |
| Radio | Existe | `RadioButton` | `Radio` / `RadioGroup` | — |
| Switch | Existe | `Switch` | `Switch` | — |
| Diálogos | Existe | `AlertDialog`, `Dialog` | `AlertDialog`, `Dialog` | — |
| Snackbar | Existe | `SnackbarHost` + `Snackbar` | `ScaffoldMessenger.showSnackBar` | — |
| Pestañas | Existe | `PrimaryTabRow`, `SecondaryTabRow`, `Tab` | `TabBar`, `Tab` | — |
| Indicadores de progreso | Existe | `CircularProgressIndicator`, `LinearProgressIndicator` | `CircularProgressIndicator`, `LinearProgressIndicator` | — |
| Selectores de fecha | Existe | `DatePicker`, `DatePickerDialog`, `DateRangePicker` | `showDatePicker`, `showDateRangePicker` | — |
| Tooltips | Existe | `TooltipBox` + `PlainTooltip` / `RichTooltip` | `Tooltip` | — |
| Selectores de hora | Parcial | `TimePicker`, `TimeInput` | `showTimePicker` | Revisar ficha |
| Búsqueda | Parcial | `SearchBar` / `DockedSearchBar` (`shape = PidiShapes.control`) | `SearchBar`, `SearchAnchor` | 4 px de radio |
| Chips | Parcial | `AssistChip`, `FilterChip`, `InputChip`, `SuggestionChip` (`shape = PidiShapes.control`) | `ActionChip`, `FilterChip`, `InputChip`, `ChoiceChip` | 4 px de radio |
| Divisores | Parcial | `HorizontalDivider`, `VerticalDivider` | `Divider`, `VerticalDivider` | — |
| Insignias | Parcial | `BadgedBox` + `Badge` | `Badge` | — |
| Listas | Parcial | `ListItem` en `LazyColumn` | `ListTile` en `ListView` | — |
| Menús | Parcial | `DropdownMenu`, `ExposedDropdownMenuBox` | `MenuAnchor`, `DropdownMenu` | En Flutter el desplegable ya mide 40 como los campos |
| Navegación: barra, riel, cajón | Parcial | `NavigationBar`, `NavigationRail`, `ModalNavigationDrawer` | `NavigationBar`, `NavigationRail`, `NavigationDrawer` | Barra en móvil, riel en tableta |
| Tarjetas | Parcial | `Card`, `ElevatedCard`, `OutlinedCard` | `Card`, `Card.filled`, `Card.outlined` | — |
| Avatares | Faltante | — | — | No usar hasta aprobación |
| Barras de herramientas | Faltante | — | — | No usar hasta aprobación |
| FAB | Faltante | (`FloatingActionButton`) | (`FloatingActionButton`) | No usar hasta aprobación |
| Grupos de botones, split, toggle | Faltante | — | — | No usar hasta aprobación |
| Hojas inferior y lateral | Faltante | (`ModalBottomSheet`) | (`showModalBottomSheet`) | No usar hasta aprobación |
| Carrusel | Faltante | (`HorizontalMultiBrowseCarousel`) | (`CarouselView`) | No usar hasta aprobación |
| Sliders | Faltante | (`Slider`) | (`Slider`) | No usar hasta aprobación |

Los equivalentes entre paréntesis existen en Material 3, pero PIDI todavía no los aprueba.

## Colores PIDI fuera de ColorScheme

| Token | Uso | Compose | Flutter |
|---|---|---|---|
| `accionTexto` | Texto e iconos de acción sobre superficie, enlaces | `PidiTheme.colors.accionTexto` | `context.pidiColors.accionTexto` |
| `focusRing` | Indicador de foco de 2 | `PidiTheme.colors.focusRing` | `context.pidiColors.focusRing` |
| `success` / `onSuccess` / `successContainer` / `onSuccessContainer` | Confirmaciones y estados correctos | `PidiTheme.colors.success`… | `context.pidiColors.success`… |

Regla de contraste: el beige `primary` (#C5A989) sirve como fondo de botón con texto `onPrimary`, pero **no** como color de texto sobre fondo claro (2.1:1). Para texto de acción usa `accionTexto`.
