import 'package:flutter/material.dart';

import 'pidi_tokens.dart';

/// Campo de texto PIDI: etiqueta fija arriba, caja de 40 px con esquinas de 4 px,
/// borde de 2 px al recibir el foco y ayuda o error debajo.
///
/// La etiqueta se anuncia junto con el campo en lectores de pantalla.
class PidiTextField extends StatelessWidget {
  const PidiTextField({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.hintText,
    this.helperText,
    this.errorText,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
  });

  final String label;
  final TextEditingController? controller;
  final String? initialValue;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final labelColor = errorText != null
        ? cs.error
        : enabled
            ? cs.onSurfaceVariant
            : cs.onSurface.withValues(alpha: 0.38);

    // MergeSemantics une la etiqueta visible con el campo para TalkBack y VoiceOver.
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: labelColor)),
          const SizedBox(height: PidiSpacing.xxs),
          TextFormField(
            controller: controller,
            initialValue: initialValue,
            enabled: enabled,
            obscureText: obscureText,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onChanged: onChanged,
            onFieldSubmitted: onFieldSubmitted,
            validator: validator,
            style: theme.textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: hintText,
              helperText: helperText,
              errorText: errorText,
              constraints: const BoxConstraints(minHeight: PidiDimens.textFieldHeight),
            ),
          ),
        ],
      ),
    );
  }
}
