import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidi_theme/pidi_theme.dart';

void main() {
  test('El tema claro usa los colores PIDI', () {
    final theme = PidiTheme.light;
    expect(theme.colorScheme.primary, const Color(0xFFC5A989));
    expect(theme.colorScheme.onPrimary, const Color(0xFF262626));
    expect(theme.colorScheme.surface, const Color(0xFFFAFAFA));
    expect(theme.extension<PidiColors>()!.accionTexto, const Color(0xFF453B30));
  });

  test('El tema oscuro usa la superficie PIDI', () {
    expect(PidiTheme.dark.colorScheme.surface, const Color(0xFF22222C));
  });

  testWidgets('PidiTextField muestra la etiqueta arriba', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: PidiTheme.light,
      home: const Scaffold(body: PidiTextField(label: 'Correo electrónico')),
    ));
    expect(find.text('Correo electrónico'), findsOneWidget);
    expect(find.byType(TextFormField), findsOneWidget);
  });
}
