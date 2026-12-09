package mx.ine.pidi.theme

import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.FilterChipDefaults
import androidx.compose.material3.ListItemColors
import androidx.compose.material3.ListItemDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.NavigationBarItemColors
import androidx.compose.material3.NavigationBarItemDefaults
import androidx.compose.material3.NavigationRailItemColors
import androidx.compose.material3.NavigationRailItemDefaults
import androidx.compose.material3.SegmentedButtonColors
import androidx.compose.material3.SegmentedButtonDefaults
import androidx.compose.material3.SelectableChipColors
import androidx.compose.material3.TimePickerColors
import androidx.compose.material3.TimePickerDefaults
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

/**
 * Colores PIDI (maestro v14) para componentes de Material 3 que no tienen envoltorio Pidi*.
 *
 * Selección PIDI: relleno beige `primary` (#C5A989) con contenido `onPrimary` (#262626).
 * La ficha pide el contenido en #8A7660, pero sobre beige da 1.9:1; se usa onPrimary
 * (6.8:1) mientras Diseño decide.
 *
 * ```
 * SegmentedButton(…, colors = PidiDefaults.segmentedButtonColors(), shape = PidiShapes.control)
 * FilterChip(…, colors = PidiDefaults.filterChipColors(), shape = PidiShapes.chip)
 * NavigationBarItem(…, colors = PidiDefaults.navigationBarItemColors())
 * ListItem(…, colors = if (seleccionado) PidiDefaults.listItemSelectedColors() else ListItemDefaults.colors())
 * LinearProgressIndicator(color = PidiTheme.colors.bordeActivo, trackColor = MaterialTheme.colorScheme.primaryContainer)
 * ```
 *
 * Compose no expone hover ni pulsado en estos colores: la selección se ve beige en
 * reposo; los colores de hover (#B1987B) y presionado (#9E876E) están en
 * `PidiTheme.colors.accionHover` y `accionPresionada` por si se necesitan.
 */
object PidiDefaults {

    @Composable
    fun segmentedButtonColors(): SegmentedButtonColors {
        val scheme = MaterialTheme.colorScheme
        val pidi = PidiTheme.colors
        return SegmentedButtonDefaults.colors(
            activeContainerColor = scheme.primary,
            activeContentColor = scheme.onPrimary,
            activeBorderColor = scheme.outline,
            inactiveContainerColor = scheme.surfaceContainerLowest,
            inactiveContentColor = scheme.onSurface,
            inactiveBorderColor = scheme.outline,
            disabledActiveContainerColor = pidi.inactivoFondo,
            disabledActiveContentColor = pidi.inactivoTexto,
            disabledInactiveContainerColor = pidi.inactivoFondo,
            disabledInactiveContentColor = pidi.inactivoTexto,
        )
    }

    @Composable
    fun filterChipColors(): SelectableChipColors {
        val scheme = MaterialTheme.colorScheme
        val pidi = PidiTheme.colors
        return FilterChipDefaults.filterChipColors(
            containerColor = scheme.surfaceContainerLowest,
            labelColor = scheme.onSurface,
            iconColor = pidi.bordeActivo,
            selectedContainerColor = scheme.primary,
            selectedLabelColor = scheme.onPrimary,
            selectedLeadingIconColor = scheme.onPrimary,
            selectedTrailingIconColor = scheme.onPrimary,
            disabledContainerColor = pidi.inactivoFondo,
            disabledLabelColor = pidi.inactivoTexto,
        )
    }

    @Composable
    fun navigationBarItemColors(): NavigationBarItemColors {
        val scheme = MaterialTheme.colorScheme
        return NavigationBarItemDefaults.colors(
            selectedIconColor = scheme.onPrimary,
            selectedTextColor = scheme.onSurface,
            indicatorColor = scheme.primary,
            unselectedIconColor = scheme.onSurfaceVariant,
            unselectedTextColor = scheme.onSurfaceVariant,
        )
    }

    @Composable
    fun navigationRailItemColors(): NavigationRailItemColors {
        val scheme = MaterialTheme.colorScheme
        return NavigationRailItemDefaults.colors(
            selectedIconColor = scheme.onPrimary,
            selectedTextColor = scheme.onSurface,
            indicatorColor = scheme.primary,
            unselectedIconColor = scheme.onSurfaceVariant,
            unselectedTextColor = scheme.onSurfaceVariant,
        )
    }

    /** Fila de lista seleccionada: beige con contenido onPrimary. */
    @Composable
    fun listItemSelectedColors(): ListItemColors {
        val scheme = MaterialTheme.colorScheme
        return ListItemDefaults.colors(
            containerColor = scheme.primary,
            headlineColor = scheme.onPrimary,
            supportingColor = scheme.onPrimary,
            overlineColor = scheme.onPrimary,
            leadingIconColor = scheme.onPrimary,
            trailingIconColor = scheme.onPrimary,
        )
    }

    /** Selector de hora: manecilla en bordeActivo (2 dp), segmento activo primaryContainer. */
    @OptIn(ExperimentalMaterial3Api::class)
    @Composable
    fun timePickerColors(): TimePickerColors {
        val scheme = MaterialTheme.colorScheme
        val pidi = PidiTheme.colors
        return TimePickerDefaults.colors(
            clockDialColor = scheme.surfaceContainerHighest,
            selectorColor = pidi.bordeActivo,
            containerColor = scheme.surfaceContainerHigh,
            timeSelectorSelectedContainerColor = scheme.primaryContainer,
            timeSelectorUnselectedContainerColor = scheme.surfaceContainerHighest,
            timeSelectorSelectedContentColor = scheme.onPrimaryContainer,
            timeSelectorUnselectedContentColor = scheme.onSurface,
            periodSelectorSelectedContainerColor = scheme.primary,
            periodSelectorSelectedContentColor = scheme.onPrimary,
            periodSelectorUnselectedContainerColor = Color.Transparent,
        )
    }
}
