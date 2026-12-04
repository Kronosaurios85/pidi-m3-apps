import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pidi_theme/pidi_theme.dart';

/// Luminancia relativa (WCAG) para comprobar el orden de las superficies.
double _luz(Color c) => c.computeLuminance();

void main() {
  group('Tema claro', () {
    test('usa los colores PIDI', () {
      final theme = PidiTheme.light;
      expect(theme.colorScheme.primary, const Color(0xFFC5A989));
      expect(theme.colorScheme.onPrimary, const Color(0xFF262626));
      expect(theme.colorScheme.surface, const Color(0xFFFAFAFA));
      expect(theme.extension<PidiColors>()!.accionTexto, const Color(0xFF453B30));
    });

    test('las superficies van de más clara a más oscura', () {
      final cs = PidiTheme.light.colorScheme;
      final escalera = [
        cs.surfaceContainerLowest,
        cs.surfaceContainerLow,
        cs.surfaceContainer,
        cs.surfaceContainerHigh,
        cs.surfaceContainerHighest,
      ];
      for (var i = 1; i < escalera.length; i++) {
        expect(_luz(escalera[i]), lessThan(_luz(escalera[i - 1])), reason: 'nivel $i');
      }
    });
  });

  group('Tema oscuro', () {
    test('usa el fondo PIDI', () {
      expect(PidiTheme.dark.colorScheme.surface, const Color(0xFF22222C));
      expect(PidiTheme.dark.extension<PidiColors>(), PidiColors.dark);
    });

    test('las superficies van de más oscura a más clara a partir del fondo', () {
      final cs = PidiTheme.dark.colorScheme;
      final escalera = [
        cs.surfaceContainerLowest,
        cs.surface,
        cs.surfaceContainerLow,
        cs.surfaceContainer,
        cs.surfaceContainerHigh,
        cs.surfaceContainerHighest,
        cs.surfaceBright,
      ];
      for (var i = 1; i < escalera.length; i++) {
        expect(_luz(escalera[i]), greaterThan(_luz(escalera[i - 1])), reason: 'nivel $i');
      }
    });
  });

  testWidgets('Los botones Text y Outlined usan accionTexto', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(
      theme: PidiTheme.light,
      home: Builder(builder: (c) {
        ctx = c;
        return const SizedBox();
      }),
    ));
    final theme = Theme.of(ctx);
    const cafe = Color(0xFF453B30);
    expect(theme.textButtonTheme.style!.foregroundColor!.resolve({}), cafe);
    expect(theme.outlinedButtonTheme.style!.foregroundColor!.resolve({}), cafe);
    // Deshabilitados no se quedan en café.
    expect(
      theme.textButtonTheme.style!.foregroundColor!.resolve({WidgetState.disabled}),
      isNot(cafe),
    );
  });

  group('PidiTextField', () {
    testWidgets('muestra la etiqueta arriba', (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: const Scaffold(body: PidiTextField(label: 'Correo electrónico')),
      ));
      expect(find.text('Correo electrónico'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
      final etiqueta = tester.getTopLeft(find.text('Correo electrónico'));
      final caja = tester.getTopLeft(find.byType(TextFormField));
      expect(etiqueta.dy, lessThan(caja.dy));
    });

    testWidgets('el lector de pantalla anuncia un solo campo con la etiqueta', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: const Scaffold(
          body: PidiTextField(label: 'Correo electrónico', helperText: 'Usa tu correo del INE'),
        ),
      ));

      final campo = tester.getSemantics(find.byType(EditableText));
      expect(campo.flagsCollection.isTextField, isTrue);
      expect(campo.label, contains('Correo electrónico'));

      // La etiqueta visible no aparece como un elemento aparte: en todo el árbol
      // de semántica solo un nodo lleva «Correo electrónico».
      final conEtiqueta = <SemanticsNode>[];
      void recorrer(SemanticsNode n) {
        if (n.label.contains('Correo electrónico')) conEtiqueta.add(n);
        n.visitChildren((h) {
          recorrer(h);
          return true;
        });
      }
      var raiz = campo;
      while (raiz.parent != null) {
        raiz = raiz.parent!;
      }
      recorrer(raiz);
      expect(conEtiqueta, hasLength(1));
      expect(conEtiqueta.single.flagsCollection.isTextField, isTrue);

      semantica.dispose();
    });

    testWidgets('la etiqueta se pone roja con el error del validator', (tester) async {
      final form = GlobalKey<FormState>();
      await tester.pumpWidget(MaterialApp(
        theme: PidiTheme.light,
        home: Scaffold(
          body: Form(
            key: form,
            child: PidiTextField(
              label: 'Correo electrónico',
              validator: (v) => (v == null || v.isEmpty) ? 'Escribe tu correo' : null,
            ),
          ),
        ),
      ));

      Color colorEtiqueta() =>
          tester.widget<Text>(find.text('Correo electrónico')).style!.color!;
      final error = PidiTheme.light.colorScheme.error;

      expect(colorEtiqueta(), isNot(error));
      expect(form.currentState!.validate(), isFalse);
      await tester.pump();
      await tester.pump();
      expect(find.text('Escribe tu correo'), findsOneWidget);
      expect(colorEtiqueta(), error);

      await tester.enterText(find.byType(EditableText), 'ana@ine.mx');
      expect(form.currentState!.validate(), isTrue);
      await tester.pump();
      await tester.pump();
      expect(colorEtiqueta(), isNot(error));
    });
  });

  testWidgets('El menú desplegable mide lo mismo que PidiTextField', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: PidiTheme.light,
      home: Scaffold(
        body: Column(children: [
          const PidiTextField(label: 'Nombre'),
          DropdownMenu<String>(
            initialSelection: 'a',
            dropdownMenuEntries: const [
              DropdownMenuEntry(value: 'a', label: 'Constancia de domicilio'),
              DropdownMenuEntry(value: 'b', label: 'Cambio de datos'),
            ],
          ),
        ]),
      ),
    ));
    final campo = tester
        .getSize(find.descendant(of: find.byType(PidiTextField), matching: find.byType(InputDecorator)))
        .height;
    final menu = tester
        .getSize(find.descendant(of: find.byType(DropdownMenu<String>), matching: find.byType(InputDecorator)))
        .height;
    expect(campo, PidiDimens.textFieldHeight);
    expect(menu, campo);
  });
}
