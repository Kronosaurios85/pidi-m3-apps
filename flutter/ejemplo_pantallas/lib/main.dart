import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

import 'pantallas.dart';

void main() => runApp(const EjemploPidiApp());

/// App de ejemplo: un índice que abre cada pantalla PIDI.
/// Sigue el tema claro u oscuro del sistema.
class EjemploPidiApp extends StatelessWidget {
  const EjemploPidiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pantallas PIDI',
      theme: PidiTheme.light,
      darkTheme: PidiTheme.dark,
      home: const _Indice(),
    );
  }
}

class _Indice extends StatelessWidget {
  const _Indice();

  @override
  Widget build(BuildContext context) {
    final pantallas = <(String, WidgetBuilder)>[
      ('Inicio de sesión', (_) => const InicioSesionPantalla()),
      ('Inicio', (_) => const InicioPantalla()),
      ('Listado', (_) => const ListadoPantalla()),
      ('Estado vacío', (_) => const ListadoPantalla(solicitudes: [])),
      ('Detalle', (_) => const DetallePantalla()),
      ('Formulario', (_) => const FormularioPantalla()),
      ('Ajustes', (_) => const AjustesPantalla()),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Pantallas PIDI')),
      body: ListView(
        children: [
          for (final (nombre, constructor) in pantallas)
            ListTile(
              title: Text(nombre),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: constructor)),
            ),
          ListTile(
            title: const Text('Confirmación para eliminar'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => confirmarEliminar(context, '2027-0142'),
          ),
        ],
      ),
    );
  }
}
