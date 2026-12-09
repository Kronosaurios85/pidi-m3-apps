import 'package:material_ui/material_ui.dart';

import 'pidi_tokens.dart';

/// Campo de texto PIDI: etiqueta fija arriba, caja de 40 px con esquinas de 4 px,
/// borde de 2 px al recibir el foco y ayuda o error debajo.
///
/// Accesibilidad: la etiqueta visible se oculta al lector de pantalla y se le da
/// al campo como su nombre, así TalkBack y VoiceOver anuncian un solo elemento:
/// «Correo electrónico, campo de texto», con su ayuda o su error.
///
/// La etiqueta se pinta de rojo tanto con [errorText] como cuando el [validator]
/// de un [Form] devuelve un error.
///
/// Error sin texto propio: con [error] en `true` y sin [errorText], o cuando el
/// [validator] devuelve una cadena vacía, se muestra y se anuncia
/// [PidiTextos.errorPredeterminado] («Ingresa un valor válido»), igual que en Compose.
class PidiTextField extends StatefulWidget {
  const PidiTextField({
    super.key,
    required this.label,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.hintText,
    this.helperText,
    this.errorText,
    this.error = false,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.obligatorio = false,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue;
  final String? hintText;
  final String? helperText;
  final String? errorText;

  /// Marca el campo con error aunque no traiga [errorText].
  final bool error;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  /// Muestra un asterisco rojo junto a la etiqueta y anuncia el campo como obligatorio.
  final bool obligatorio;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;

  @override
  State<PidiTextField> createState() => _PidiTextFieldState();
}

class _PidiTextFieldState extends State<PidiTextField> {
  /// Último error que devolvió [PidiTextField.validator].
  String? _errorDeValidacion;

  String? _validar(String? valor) {
    var error = widget.validator?.call(valor);
    if (error != null && error.isEmpty) error = PidiTextos.errorPredeterminado;
    if (error != _errorDeValidacion) {
      // El validator corre durante la construcción del Form: se repinta la etiqueta
      // en el siguiente cuadro.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _errorDeValidacion = error);
      });
    }
    return error;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final textoError = widget.errorText != null && widget.errorText!.isNotEmpty
        ? widget.errorText
        : (widget.error || widget.errorText != null ? PidiTextos.errorPredeterminado : null);
    final hayError = textoError != null || _errorDeValidacion != null;
    final labelColor = hayError
        ? cs.error
        : widget.enabled
            ? cs.onSurfaceVariant
            : cs.onSurface.withValues(alpha: 0.38);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        ExcludeSemantics(
          child: Text.rich(
            TextSpan(
              text: widget.label,
              children: [
                if (widget.obligatorio)
                  TextSpan(text: ' *', style: TextStyle(color: cs.error)),
              ],
            ),
            // Etiqueta PIDI: label-medium, fija arriba de la caja.
            style: theme.textTheme.labelMedium?.copyWith(color: labelColor),
          ),
        ),
        const SizedBox(height: PidiSpacing.xxs),
        Semantics(
          label: widget.obligatorio ? '${widget.label}, obligatorio' : widget.label,
          child: TextFormField(
            controller: widget.controller,
            focusNode: widget.focusNode,
            initialValue: widget.initialValue,
            enabled: widget.enabled,
            obscureText: widget.obscureText,
            keyboardType: widget.keyboardType,
            textInputAction: widget.textInputAction,
            autofillHints: widget.autofillHints,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            validator: widget.validator == null ? null : _validar,
            style: theme.textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: widget.hintText,
              helperText: widget.helperText,
              errorText: textoError,
              constraints: const BoxConstraints(minHeight: PidiDimens.textFieldHeight),
            ),
          ),
        ),
      ],
    );
  }
}
