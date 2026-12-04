package mx.ine.pidi.theme

import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.ElevatedButton
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.error
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.unit.dp

/*
 * Componentes PIDI: los mismos componentes de Material 3 con las tres decisiones
 * en que PIDI se separa de M3:
 *   1. Esquinas de 4 dp en lugar de píldora.
 *   2. Texto de acción en café PIDI (#453B30) en botones Text y Outlined, porque el
 *      beige Primary no alcanza contraste AA como texto sobre fondo claro.
 *   3. Campo de texto con etiqueta fija arriba y caja de 40 dp.
 * Para el resto de componentes usa directamente los de Material 3: ya toman el tema.
 */

/** Acción principal o final de la pantalla. */
@Composable
fun PidiFilledButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = Button(
    onClick = onClick,
    modifier = modifier,
    enabled = enabled,
    shape = PidiShapes.control,
    content = content,
)

/** Acción importante que no compite con la principal. */
@Composable
fun PidiTonalButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = FilledTonalButton(
    onClick = onClick,
    modifier = modifier,
    enabled = enabled,
    shape = PidiShapes.control,
    content = content,
)

/** Acción secundaria junto a la principal (por ejemplo, «Cancelar»). */
@Composable
fun PidiOutlinedButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = OutlinedButton(
    onClick = onClick,
    modifier = modifier,
    enabled = enabled,
    shape = PidiShapes.control,
    colors = ButtonDefaults.outlinedButtonColors(contentColor = PidiTheme.colors.accionTexto),
    content = content,
)

/** Acción opcional o de bajo énfasis. */
@Composable
fun PidiTextButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = TextButton(
    onClick = onClick,
    modifier = modifier,
    enabled = enabled,
    shape = PidiShapes.control,
    colors = ButtonDefaults.textButtonColors(contentColor = PidiTheme.colors.accionTexto),
    content = content,
)

/** Botón sobre una imagen o un fondo con patrón. */
@Composable
fun PidiElevatedButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = ElevatedButton(
    onClick = onClick,
    modifier = modifier,
    enabled = enabled,
    shape = PidiShapes.control,
    colors = ButtonDefaults.elevatedButtonColors(contentColor = PidiTheme.colors.accionTexto),
    content = content,
)

/**
 * Campo de texto PIDI: etiqueta fija arriba, caja de 40 dp con esquinas de 4 dp,
 * borde de 2 dp al recibir el foco y texto de ayuda o error debajo.
 *
 * Accesibilidad: la etiqueta visible se oculta a TalkBack y se le da al campo como su
 * nombre, así se anuncia un solo elemento editable («Correo electrónico, campo de edición»).
 * Con [isError], TalkBack anuncia también el error ([supportingText]).
 *
 * @param label etiqueta visible; también es el nombre del campo para TalkBack.
 * @param supportingText ayuda o mensaje de error que aparece debajo.
 */
@Composable
fun PidiTextField(
    value: String,
    onValueChange: (String) -> Unit,
    label: String,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    readOnly: Boolean = false,
    isError: Boolean = false,
    placeholder: String? = null,
    supportingText: String? = null,
    singleLine: Boolean = true,
    visualTransformation: VisualTransformation = VisualTransformation.None,
    keyboardOptions: KeyboardOptions = KeyboardOptions.Default,
    keyboardActions: KeyboardActions = KeyboardActions.Default,
) {
    val interactionSource = remember { MutableInteractionSource() }
    val scheme = MaterialTheme.colorScheme
    val fieldColors = OutlinedTextFieldDefaults.colors(
        focusedBorderColor = PidiTheme.colors.focusRing,
        unfocusedBorderColor = scheme.outline,
        cursorColor = PidiTheme.colors.focusRing,
    )
    val labelColor = when {
        isError -> scheme.error
        !enabled -> scheme.onSurface.copy(alpha = 0.38f)
        else -> scheme.onSurfaceVariant
    }

    Column(
        modifier = modifier,
        verticalArrangement = Arrangement.spacedBy(PidiSpacing.xxs),
    ) {
        Text(
            text = label,
            style = MaterialTheme.typography.bodyMedium,
            color = labelColor,
            modifier = Modifier.clearAndSetSemantics {},
        )

        BasicTextField(
            value = value,
            onValueChange = onValueChange,
            modifier = Modifier
                .fillMaxWidth()
                .heightIn(min = PidiDimens.textFieldHeight)
                .semantics {
                    contentDescription = label
                    if (isError) error(supportingText ?: "Error en $label")
                },
            enabled = enabled,
            readOnly = readOnly,
            textStyle = MaterialTheme.typography.bodyLarge.copy(color = scheme.onSurface),
            cursorBrush = SolidColor(if (isError) scheme.error else PidiTheme.colors.focusRing),
            visualTransformation = visualTransformation,
            keyboardOptions = keyboardOptions,
            keyboardActions = keyboardActions,
            singleLine = singleLine,
            interactionSource = interactionSource,
            decorationBox = { innerTextField ->
                OutlinedTextFieldDefaults.DecorationBox(
                    value = value,
                    innerTextField = innerTextField,
                    enabled = enabled,
                    singleLine = singleLine,
                    visualTransformation = visualTransformation,
                    interactionSource = interactionSource,
                    isError = isError,
                    placeholder = placeholder?.let { { Text(it) } },
                    colors = fieldColors,
                    contentPadding = PaddingValues(horizontal = PidiSpacing.sm, vertical = PidiSpacing.xs),
                    container = {
                        OutlinedTextFieldDefaults.Container(
                            enabled = enabled,
                            isError = isError,
                            interactionSource = interactionSource,
                            colors = fieldColors,
                            shape = PidiShapes.control,
                            focusedBorderThickness = PidiDimens.focusWidth,
                            unfocusedBorderThickness = 1.dp,
                        )
                    },
                )
            },
        )

        if (supportingText != null) {
            Text(
                // Con error, TalkBack ya lo anuncia desde el campo: no se repite aquí.
                modifier = if (isError) Modifier.clearAndSetSemantics {} else Modifier,
                text = supportingText,
                style = MaterialTheme.typography.bodySmall,
                color = if (isError) scheme.error else scheme.onSurfaceVariant,
            )
        }
    }
}
