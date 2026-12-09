package mx.ine.pidi.theme

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.LocalRippleConfiguration
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.ReadOnlyComposable

/**
 * Tema PIDI Material 3 para Jetpack Compose.
 *
 * Envuelve la app con este tema y todos los componentes de Material 3
 * (Button, TextField, Card, NavigationBar…) tomarán los colores, la tipografía
 * y las formas PIDI.
 *
 * ```
 * setContent {
 *     PidiTheme {
 *         MiApp()
 *     }
 * }
 * ```
 *
 * El color dinámico de Android 12+ (Material You) está desactivado a propósito:
 * una app institucional siempre muestra los colores oficiales PIDI.
 *
 * PIDI no usa ondas (ripple): el tema las desactiva y los componentes Pidi* expresan
 * hover y pulsado con colores explícitos.
 *
 * @param darkTheme usa el tema oscuro. Por omisión sigue la configuración del sistema.
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun PidiTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    content: @Composable () -> Unit,
) {
    val colorScheme = if (darkTheme) PidiDarkColorScheme else PidiLightColorScheme
    val extended = if (darkTheme) PidiDarkExtendedColors else PidiLightExtendedColors

    CompositionLocalProvider(
        LocalPidiExtendedColors provides extended,
        // Sin ondas de clic (ripple), como en el arquetipo PIDI.
        LocalRippleConfiguration provides null,
    ) {
        MaterialTheme(
            colorScheme = colorScheme,
            typography = PidiTypography,
            shapes = PidiShapeScale,
            content = content,
        )
    }
}

/** Acceso a los valores PIDI que no están en MaterialTheme. */
object PidiTheme {
    /** Colores PIDI sin rol en M3: estados, foco, borde activo, inactivo, mensajes y roles «fixed». */
    val colors: PidiExtendedColors
        @Composable
        @ReadOnlyComposable
        get() = LocalPidiExtendedColors.current
}
