package mx.ine.pidi.theme

import androidx.compose.foundation.isSystemInDarkTheme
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
 * @param darkTheme usa el tema oscuro. Por omisión sigue la configuración del sistema.
 */
@Composable
fun PidiTheme(
    darkTheme: Boolean = isSystemInDarkTheme(),
    content: @Composable () -> Unit,
) {
    val colorScheme = if (darkTheme) PidiDarkColorScheme else PidiLightColorScheme
    val extended = if (darkTheme) PidiDarkExtendedColors else PidiLightExtendedColors

    CompositionLocalProvider(LocalPidiExtendedColors provides extended) {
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
    /** Éxito, anillo de foco, texto de acción y roles «fixed». */
    val colors: PidiExtendedColors
        @Composable
        @ReadOnlyComposable
        get() = LocalPidiExtendedColors.current
}
