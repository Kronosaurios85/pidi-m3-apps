package mx.ine.pidi.theme

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsFocusedAsState
import androidx.compose.foundation.interaction.collectIsHoveredAsState
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CheckboxDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.RadioButton
import androidx.compose.material3.RadioButtonDefaults
import androidx.compose.material3.Switch
import androidx.compose.material3.SwitchDefaults
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.error
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.input.VisualTransformation
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp

/*
 * Componentes PIDI (maestro XD PIDI Material 3 v14): los componentes de Material 3
 * con las decisiones en que PIDI se separa de M3.
 *   - Sin ondas (ripple): PidiTheme las desactiva; hover y pulsado usan colores PIDI.
 *   - Foco de teclado: anillo sólido de 2 dp `foco`, a 3 dp del contenedor visible.
 *   - Esquinas de 4 dp en botones y campos.
 *   - Botón Outlined: fondo blanco, borde primary, texto onSurface.
 *   - Indicadores (radio, switch encendido, campo enfocado) en `bordeActivo`.
 *   - Campo de texto con etiqueta fija arriba en label-medium y caja de 40 dp.
 */

/**
 * Anillo de foco PIDI: contorno de 2 dp `foco`, a 3 dp del contenedor visible y con
 * su radio + 3 dp. Se dibuja alrededor de la parte visible del control (40 dp de alto),
 * no del área táctil de 48 dp.
 */
fun Modifier.pidiFocusRing(
    visible: Boolean,
    color: Color,
    cornerRadius: Dp = 4.dp,
    visualHeight: Dp = PidiDimens.controlHeight,
): Modifier = drawWithContent {
    drawContent()
    if (visible) {
        val stroke = PidiDimens.focusWidth.toPx()
        val d = PidiDimens.focusOffset.toPx() + stroke / 2
        val h = minOf(size.height, visualHeight.toPx())
        val top = (size.height - h) / 2
        drawRoundRect(
            color = color,
            topLeft = Offset(-d, top - d),
            size = Size(size.width + 2 * d, h + 2 * d),
            // Radio del control + 3 dp; con radio 0 (pestañas) el anillo usa 2 dp.
            cornerRadius = CornerRadius(if (cornerRadius > 0.dp) cornerRadius.toPx() + d else 2.dp.toPx()),
            style = Stroke(width = stroke),
        )
    }
}

private val ButtonPadding = PaddingValues(horizontal = PidiSpacing.md)

/** Botón primario PIDI: la acción principal de la tarea. Uno por pantalla. */
@Composable
fun PidiFilledButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    interactionSource: MutableInteractionSource? = null,
    content: @Composable RowScope.() -> Unit,
) {
    val source = interactionSource ?: remember { MutableInteractionSource() }
    val hovered by source.collectIsHoveredAsState()
    val pressed by source.collectIsPressedAsState()
    val focused by source.collectIsFocusedAsState()
    val pidi = PidiTheme.colors
    val container = when {
        pressed -> pidi.accionPresionada
        hovered -> pidi.accionHover
        else -> MaterialTheme.colorScheme.primary
    }
    Button(
        onClick = onClick,
        modifier = modifier.pidiFocusRing(focused && enabled, pidi.foco),
        enabled = enabled,
        shape = PidiShapes.control,
        colors = ButtonDefaults.buttonColors(
            containerColor = container,
            contentColor = MaterialTheme.colorScheme.onPrimary,
            disabledContainerColor = pidi.inactivoFondo,
            disabledContentColor = pidi.inactivoTexto,
        ),
        contentPadding = ButtonPadding,
        interactionSource = source,
        content = content,
    )
}

/** Botón secundario PIDI: «Cancelar», «Atrás». Fondo blanco, borde primary, texto onSurface. */
@Composable
fun PidiOutlinedButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    interactionSource: MutableInteractionSource? = null,
    content: @Composable RowScope.() -> Unit,
) {
    val source = interactionSource ?: remember { MutableInteractionSource() }
    val hovered by source.collectIsHoveredAsState()
    val pressed by source.collectIsPressedAsState()
    val focused by source.collectIsFocusedAsState()
    val pidi = PidiTheme.colors
    val scheme = MaterialTheme.colorScheme
    val container = when {
        pressed -> pidi.estadoPresionado
        hovered -> pidi.beigeClaro
        else -> scheme.surfaceContainerLowest
    }
    val borderColor = when {
        !enabled -> pidi.inactivoFondo
        pressed || hovered -> pidi.bordeActivo
        else -> scheme.primary
    }
    OutlinedButton(
        onClick = onClick,
        modifier = modifier.pidiFocusRing(focused && enabled, pidi.foco),
        enabled = enabled,
        shape = PidiShapes.control,
        colors = ButtonDefaults.outlinedButtonColors(
            containerColor = container,
            contentColor = scheme.onSurface,
            disabledContainerColor = pidi.inactivoFondo,
            disabledContentColor = pidi.inactivoTexto,
        ),
        border = BorderStroke(1.dp, borderColor),
        contentPadding = ButtonPadding,
        interactionSource = source,
        content = content,
    )
}

/** Acción de bajo énfasis o enlace de acción dentro de un contenido. */
@Composable
fun PidiTextButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    interactionSource: MutableInteractionSource? = null,
    content: @Composable RowScope.() -> Unit,
) {
    val source = interactionSource ?: remember { MutableInteractionSource() }
    val hovered by source.collectIsHoveredAsState()
    val pressed by source.collectIsPressedAsState()
    val focused by source.collectIsFocusedAsState()
    val pidi = PidiTheme.colors
    val container = when {
        pressed -> pidi.estadoPresionado
        hovered -> pidi.estadoHover
        else -> Color.Transparent
    }
    TextButton(
        onClick = onClick,
        modifier = modifier.pidiFocusRing(focused && enabled, pidi.foco),
        enabled = enabled,
        shape = PidiShapes.control,
        colors = ButtonDefaults.textButtonColors(
            containerColor = container,
            contentColor = pidi.accionTexto,
            disabledContentColor = pidi.inactivoTexto,
        ),
        contentPadding = ButtonPadding,
        interactionSource = source,
        content = content,
    )
}

/** Tonal no forma parte de PIDI: se muestra como botón Outlined. */
@Deprecated(
    "Tonal no forma parte de PIDI. Usa PidiOutlinedButton.",
    ReplaceWith("PidiOutlinedButton(onClick, modifier, enabled, content = content)"),
)
@Composable
fun PidiTonalButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = PidiOutlinedButton(onClick = onClick, modifier = modifier, enabled = enabled, content = content)

/** Elevated no forma parte de PIDI: se muestra como botón Outlined. */
@Deprecated(
    "Elevated no forma parte de PIDI. Usa PidiOutlinedButton.",
    ReplaceWith("PidiOutlinedButton(onClick, modifier, enabled, content = content)"),
)
@Composable
fun PidiElevatedButton(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    content: @Composable RowScope.() -> Unit,
) = PidiOutlinedButton(onClick = onClick, modifier = modifier, enabled = enabled, content = content)

/** Radio PIDI: el seleccionado usa `bordeActivo` (#8A7660, 4.3:1), no el beige. */
@Composable
fun PidiRadioButton(
    selected: Boolean,
    onClick: (() -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
) {
    val pidi = PidiTheme.colors
    RadioButton(
        selected = selected,
        onClick = onClick,
        modifier = modifier,
        enabled = enabled,
        colors = RadioButtonDefaults.colors(
            selectedColor = pidi.bordeActivo,
            unselectedColor = MaterialTheme.colorScheme.outline,
            disabledSelectedColor = pidi.inactivoTexto,
            disabledUnselectedColor = pidi.inactivoTexto,
        ),
    )
}

/**
 * Checkbox PIDI: seleccionado con relleno primary, borde `bordeActivo` y marca onPrimary;
 * sin seleccionar con borde outline. El borde va en `bordeActivo` porque el beige sobre
 * blanco da 2.2:1 y el contorno de un control pide 3:1.
 */
@Composable
fun PidiCheckbox(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
) {
    val pidi = PidiTheme.colors
    val scheme = MaterialTheme.colorScheme
    Checkbox(
        checked = checked,
        onCheckedChange = onCheckedChange,
        modifier = modifier,
        enabled = enabled,
        colors = CheckboxDefaults.colors(
            checkedColor = scheme.primary,
            uncheckedColor = scheme.outline,
            checkmarkColor = scheme.onPrimary,
            disabledCheckedColor = pidi.inactivoFondo,
            disabledUncheckedColor = pidi.inactivoTexto,
            disabledIndeterminateColor = pidi.inactivoFondo,
        ).copy(checkedBorderColor = pidi.bordeActivo),
    )
}

/** Switch PIDI: encendido con pista primary y borde `bordeActivo`; apagado con borde outline. */
@Composable
fun PidiSwitch(
    checked: Boolean,
    onCheckedChange: ((Boolean) -> Unit)?,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
) {
    val pidi = PidiTheme.colors
    val scheme = MaterialTheme.colorScheme
    Switch(
        checked = checked,
        onCheckedChange = onCheckedChange,
        modifier = modifier,
        enabled = enabled,
        colors = SwitchDefaults.colors(
            checkedThumbColor = scheme.onPrimary,
            checkedTrackColor = scheme.primary,
            checkedBorderColor = pidi.bordeActivo,
            uncheckedThumbColor = scheme.outline,
            uncheckedTrackColor = scheme.surfaceContainerHighest,
            uncheckedBorderColor = scheme.outline,
            disabledCheckedTrackColor = pidi.inactivoFondo,
            disabledCheckedThumbColor = pidi.inactivoTexto,
            disabledUncheckedTrackColor = pidi.inactivoFondo,
            disabledUncheckedThumbColor = pidi.inactivoTexto,
            disabledUncheckedBorderColor = pidi.inactivoTexto,
        ),
    )
}

/**
 * Campo de texto PIDI: etiqueta fija arriba en label-medium, caja blanca de 40 dp con
 * esquinas de 4 dp, borde outline de 1 dp y, con el foco, borde de 2 dp `bordeActivo`.
 * Ayuda o error debajo en body-small.
 *
 * Accesibilidad: la etiqueta visible se oculta a TalkBack y se le da al campo como su
 * nombre, así se anuncia un solo elemento editable («Correo electrónico, campo de edición»).
 * Con [isError], TalkBack anuncia también el error ([supportingText]).
 *
 * @param label etiqueta visible; también es el nombre del campo para TalkBack.
 * @param required muestra un asterisco rojo y anuncia el campo como obligatorio.
 * @param supportingText ayuda o mensaje de error que aparece debajo. Con [isError] y sin
 *   texto propio, TalkBack anuncia «Ingresa un valor válido» ([PidiTextos.ERROR_PREDETERMINADO]).
 */
@Composable
fun PidiTextField(
    value: String,
    onValueChange: (String) -> Unit,
    label: String,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    readOnly: Boolean = false,
    required: Boolean = false,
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
    val pidi = PidiTheme.colors
    val fieldColors = OutlinedTextFieldDefaults.colors(
        focusedBorderColor = pidi.bordeActivo,
        unfocusedBorderColor = scheme.outline,
        disabledBorderColor = pidi.inactivoFondo,
        errorBorderColor = scheme.error,
        focusedContainerColor = scheme.surfaceContainerLowest,
        unfocusedContainerColor = scheme.surfaceContainerLowest,
        disabledContainerColor = pidi.inactivoFondo,
        errorContainerColor = scheme.surfaceContainerLowest,
        cursorColor = scheme.onSurface,
        focusedPlaceholderColor = scheme.onSurfaceVariant,
        unfocusedPlaceholderColor = scheme.onSurfaceVariant,
        disabledTextColor = pidi.inactivoTexto,
    )
    val labelColor = when {
        isError -> scheme.error
        !enabled -> pidi.inactivoTexto
        else -> scheme.onSurfaceVariant
    }
    val accessibleName = if (required) "$label, obligatorio" else label

    Column(
        modifier = modifier,
        verticalArrangement = Arrangement.spacedBy(PidiSpacing.xxs),
    ) {
        Text(
            text = buildAnnotatedString {
                append(label)
                if (required) withStyle(SpanStyle(color = scheme.error)) { append(" *") }
            },
            style = MaterialTheme.typography.labelMedium,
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
                    contentDescription = accessibleName
                    if (isError) error(supportingText ?: PidiTextos.ERROR_PREDETERMINADO)
                },
            enabled = enabled,
            readOnly = readOnly,
            textStyle = MaterialTheme.typography.bodyLarge.copy(
                color = if (enabled) scheme.onSurface else pidi.inactivoTexto,
            ),
            cursorBrush = SolidColor(if (isError) scheme.error else scheme.onSurface),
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
