// Generado desde tokens/pidi-tokens.json v1.0.0 con tools/generar_temas.py. No editar a mano.
package mx.ine.pidi.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.Shapes
import androidx.compose.ui.unit.dp

/** Escala de forma para contenedores (tarjetas, diálogos, hojas, menús). */
internal val PidiShapeScale = Shapes(
    extraSmall = RoundedCornerShape(4.dp),
    small = RoundedCornerShape(8.dp),
    medium = RoundedCornerShape(12.dp),
    large = RoundedCornerShape(16.dp),
    extraLarge = RoundedCornerShape(28.dp),
)

object PidiShapes {
    /**
     * Esquinas de 4 dp para controles PIDI: botones, botones segmentados,
     * buscador, campos de texto y chips. Material 3 usa píldora; PIDI no.
     */
    val control = RoundedCornerShape(4.dp)
}
