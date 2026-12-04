// Generado desde tokens/pidi-tokens.json v1.0.0 con tools/generar_temas.py. No editar a mano.
package mx.ine.pidi.theme

import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.graphics.Color

internal val PidiLightColorScheme = lightColorScheme(
    primary = Color(0xFFC5A989),
    onPrimary = Color(0xFF262626),
    primaryContainer = Color(0xFFEEE5DC),
    onPrimaryContainer = Color(0xFF453B30),
    inversePrimary = Color(0xFFC5A989),
    secondary = Color(0xFF454247),
    onSecondary = Color(0xFFFFFFFF),
    secondaryContainer = Color(0xFFE5E1E7),
    onSecondaryContainer = Color(0xFF181719),
    tertiary = Color(0xFFDDD4CE),
    onTertiary = Color(0xFF262626),
    tertiaryContainer = Color(0xFFF5F2F0),
    onTertiaryContainer = Color(0xFF4D4A48),
    background = Color(0xFFFAFAFA),
    onBackground = Color(0xFF262626),
    surface = Color(0xFFFAFAFA),
    onSurface = Color(0xFF262626),
    surfaceVariant = Color(0xFFDBE4EB),
    onSurfaceVariant = Color(0xFF575453),
    surfaceTint = Color(0xFFC5A989),
    inverseSurface = Color(0xFF121212),
    inverseOnSurface = Color(0xFFF4F0EF),
    error = Color(0xFFAA1700),
    onError = Color(0xFFFFFFFF),
    errorContainer = Color(0xFFFFDBD0),
    onErrorContainer = Color(0xFF351000),
    outline = Color(0xFF4E5357),
    outlineVariant = Color(0xFFC5C9CC),
    scrim = Color(0xFF000000),
    surfaceBright = Color(0xFFFAFAFA),
    surfaceContainer = Color(0xFFF1EDEC),
    surfaceContainerHigh = Color(0xFFEBE7E6),
    surfaceContainerHighest = Color(0xFFE5E2E0),
    surfaceContainerLow = Color(0xFFF6F3F2),
    surfaceContainerLowest = Color(0xFFFFFFFF),
    surfaceDim = Color(0xFFDDD9D8),
)

internal val PidiDarkColorScheme = darkColorScheme(
    primary = Color(0xFFDFC2A1),
    onPrimary = Color(0xFF402D12),
    primaryContainer = Color(0xFF584327),
    onPrimaryContainer = Color(0xFFFCDEBC),
    inversePrimary = Color(0xFF725A3D),
    secondary = Color(0xFFC9C5CB),
    onSecondary = Color(0xFF322F34),
    secondaryContainer = Color(0xFF49464B),
    onSecondaryContainer = Color(0xFFE5E1E7),
    tertiary = Color(0xFFCEC5BF),
    onTertiary = Color(0xFF362F2A),
    tertiaryContainer = Color(0xFF4D4540),
    onTertiaryContainer = Color(0xFFEAE1DB),
    background = Color(0xFF22222C),
    onBackground = Color(0xFFE5E2E0),
    surface = Color(0xFF22222C),
    onSurface = Color(0xFFE5E2E0),
    surfaceVariant = Color(0xFF40484E),
    onSurfaceVariant = Color(0xFFBFC8CF),
    surfaceTint = Color(0xFFDFC2A1),
    inverseSurface = Color(0xFFE5E2E0),
    inverseOnSurface = Color(0xFF32302F),
    error = Color(0xFFFFB59F),
    onError = Color(0xFF601300),
    errorContainer = Color(0xFF8E1400),
    onErrorContainer = Color(0xFFFFDBD0),
    outline = Color(0xFF8A9299),
    outlineVariant = Color(0xFF40484E),
    scrim = Color(0xFF000000),
    surfaceBright = Color(0xFF3B3938),
    surfaceContainer = Color(0xFF221F1E),
    surfaceContainerHigh = Color(0xFF2C2928),
    surfaceContainerHighest = Color(0xFF373433),
    surfaceContainerLow = Color(0xFF1D1B1A),
    surfaceContainerLowest = Color(0xFF110D0C),
    surfaceDim = Color(0xFF22222C),
)

/**
 * Colores PIDI que no forman parte de ColorScheme: estado de éxito, anillo de foco,
 * color de texto de acción y roles «fixed» de Material 3.
 * Se leen con `PidiTheme.colors`.
 */
@Immutable
data class PidiExtendedColors(
    /** Éxito: confirmaciones y estados correctos. */
    val success: Color,
    /** Texto o icono sobre success. */
    val onSuccess: Color,
    /** Fondo de mensajes de éxito. */
    val successContainer: Color,
    /** Texto sobre successContainer. */
    val onSuccessContainer: Color,
    /** Indicador de foco de 2 dp (contraste >= 3:1 sobre surface). */
    val focusRing: Color,
    /** Texto e iconos de acción sobre superficie: botones Text/Outlined y enlaces. */
    val accionTexto: Color,
    val primaryFixed: Color,
    val onPrimaryFixed: Color,
    val primaryFixedDim: Color,
    val onPrimaryFixedVariant: Color,
    val secondaryFixed: Color,
    val onSecondaryFixed: Color,
    val secondaryFixedDim: Color,
    val onSecondaryFixedVariant: Color,
    val tertiaryFixed: Color,
    val onTertiaryFixed: Color,
    val tertiaryFixedDim: Color,
    val onTertiaryFixedVariant: Color,
)

internal val PidiLightExtendedColors = PidiExtendedColors(
    success = Color(0xFF199A56),
    onSuccess = Color(0xFFFFFFFF),
    successContainer = Color(0xFF87FAAE),
    onSuccessContainer = Color(0xFF00210C),
    focusRing = Color(0xFF453B30),
    accionTexto = Color(0xFF453B30),
    primaryFixed = Color(0xFFFCDEBC),
    onPrimaryFixed = Color(0xFF271900),
    primaryFixedDim = Color(0xFFDFC2A1),
    onPrimaryFixedVariant = Color(0xFF584327),
    secondaryFixed = Color(0xFFE5E1E7),
    onSecondaryFixed = Color(0xFF1D1B1F),
    secondaryFixedDim = Color(0xFFC9C5CB),
    onSecondaryFixedVariant = Color(0xFF49464B),
    tertiaryFixed = Color(0xFFEAE1DB),
    onTertiaryFixed = Color(0xFF201A16),
    tertiaryFixedDim = Color(0xFFCEC5BF),
    onTertiaryFixedVariant = Color(0xFF4D4540),
)

internal val PidiDarkExtendedColors = PidiExtendedColors(
    success = Color(0xFF6ADD93),
    onSuccess = Color(0xFF00391B),
    successContainer = Color(0xFF00522A),
    onSuccessContainer = Color(0xFF87FAAE),
    focusRing = Color(0xFFFCDEBC),
    accionTexto = Color(0xFFDFC2A1),
    primaryFixed = Color(0xFFFCDEBC),
    onPrimaryFixed = Color(0xFF271900),
    primaryFixedDim = Color(0xFFDFC2A1),
    onPrimaryFixedVariant = Color(0xFF584327),
    secondaryFixed = Color(0xFFE5E1E7),
    onSecondaryFixed = Color(0xFF1D1B1F),
    secondaryFixedDim = Color(0xFFC9C5CB),
    onSecondaryFixedVariant = Color(0xFF49464B),
    tertiaryFixed = Color(0xFFEAE1DB),
    onTertiaryFixed = Color(0xFF201A16),
    tertiaryFixedDim = Color(0xFFCEC5BF),
    onTertiaryFixedVariant = Color(0xFF4D4540),
)

internal val LocalPidiExtendedColors = staticCompositionLocalOf { PidiLightExtendedColors }
