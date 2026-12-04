// Genera capturas de cada pantalla en claro y oscuro, tamaño de teléfono (412 x 915).
//
//   flutter test test/capturas_test.dart --update-goldens
//
// Las imágenes quedan en test/capturas/. Usa la Roboto y los iconos que trae el SDK
// de Flutter, para que el texto se vea real y no como cuadros.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pidi_ejemplo_pantallas/pantallas.dart';
import 'package:pidi_theme/pidi_theme.dart';

Future<void> _cargarFuentes() async {
  final raiz = Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.path;
  final dir = '$raiz/bin/cache/artifacts/material_fonts';
  Future<void> cargar(String familia, List<String> archivos) async {
    final loader = FontLoader(familia);
    for (final a in archivos) {
      final bytes = File('$dir/$a').readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await cargar('Roboto', ['Roboto-Regular.ttf', 'Roboto-Medium.ttf', 'Roboto-Bold.ttf']);
  await cargar('MaterialIcons', ['MaterialIcons-Regular.otf']);
}

/// (archivo, pantalla, acción antes de capturar)
typedef _Caso = (String, Widget Function(GlobalKey<FormState>), Future<void> Function(WidgetTester, GlobalKey<FormState>)?);

final _casos = <_Caso>[
  ('01-inicio-sesion', (_) => const InicioSesionPantalla(), null),
  ('02-inicio', (_) => const InicioPantalla(), null),
  ('03-listado', (_) => const ListadoPantalla(), null),
  ('04-estado-vacio', (_) => const ListadoPantalla(solicitudes: []), null),
  ('05-detalle', (_) => const DetallePantalla(), null),
  ('06-formulario', (k) => FormularioPantalla(formKey: k), null),
  (
    '07-formulario-con-error',
    (k) => FormularioPantalla(formKey: k),
    (tester, k) async => k.currentState!.validate(),
  ),
  (
    '08-confirmar-eliminar',
    (_) => const DetallePantalla(),
    (tester, _) async {
      confirmarEliminar(tester.element(find.byType(DetallePantalla)), '2027-0142');
    },
  ),
  (
    '09-ajustes',
    (_) => const AjustesPantalla(),
    (tester, _) async => tester.tap(find.text('Guardar cambios')),
  ),
];

void main() {
  setUpAll(_cargarFuentes);

  for (final (tema, datos) in [('claro', PidiTheme.light), ('oscuro', PidiTheme.dark)]) {
    for (final (nombre, pantalla, accion) in _casos) {
      testWidgets('$nombre $tema', (tester) async {
        tester.view.physicalSize = const Size(412 * 3, 915 * 3);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);
        final form = GlobalKey<FormState>();
        await tester.pumpWidget(MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: datos,
          home: pantalla(form),
        ));
        if (accion != null) {
          await accion(tester, form);
        }
        await tester.pumpAndSettle();
        await expectLater(find.byType(MaterialApp), matchesGoldenFile('capturas/$tema/$nombre.png'));
      });
    }
  }
}
