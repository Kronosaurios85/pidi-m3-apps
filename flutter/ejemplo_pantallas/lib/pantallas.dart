// Pantallas de ejemplo PIDI Material 3.
//
// Siguen docs/instrucciones-ia.md: solo componentes con estado Existe o Parcial en
// docs/mapa-componentes.md, colores y medidas del tema (nada escrito a mano), una sola
// acción principal por pantalla y textos hablando de tú.
import 'package:material_ui/material_ui.dart';
import 'package:pidi_theme/pidi_theme.dart';

// ------------------------------------------------------------------ Datos de ejemplo

enum EstadoSolicitud { enRevision, aprobada, pendiente, rechazada }

class Solicitud {
  const Solicitud(this.folio, this.tramite, this.fecha, this.estado);
  final String folio;
  final String tramite;
  final String fecha;
  final EstadoSolicitud estado;
}

const solicitudesEjemplo = [
  Solicitud('2027-0142', 'Constancia de domicilio', '2 dic 2026', EstadoSolicitud.aprobada),
  Solicitud('2027-0139', 'Cambio de datos de contacto', '1 dic 2026', EstadoSolicitud.enRevision),
  Solicitud('2027-0127', 'Reposición de comprobante', '28 nov 2026', EstadoSolicitud.pendiente),
  Solicitud('2027-0118', 'Constancia de domicilio', '25 nov 2026', EstadoSolicitud.rechazada),
  Solicitud('2027-0103', 'Corrección de nombre', '20 nov 2026', EstadoSolicitud.aprobada),
  Solicitud('2027-0096', 'Cambio de datos de contacto', '18 nov 2026', EstadoSolicitud.aprobada),
];

// ------------------------------------------------------------------ Piezas comunes

/// Etiqueta de estado: texto + color del tema, nunca solo color.
class EtiquetaEstado extends StatelessWidget {
  const EtiquetaEstado(this.estado, {super.key});
  final EstadoSolicitud estado;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final pidi = context.pidiColors;
    final (texto, fondo, frente) = switch (estado) {
      EstadoSolicitud.aprobada => ('Aprobada', pidi.successContainer, pidi.onSuccessContainer),
      EstadoSolicitud.enRevision => ('En revisión', cs.primaryContainer, cs.onPrimaryContainer),
      EstadoSolicitud.pendiente => ('Pendiente', cs.secondaryContainer, cs.onSecondaryContainer),
      EstadoSolicitud.rechazada => ('Rechazada', cs.errorContainer, cs.onErrorContainer),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.xs, vertical: 2),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(PidiRadius.control),
      ),
      child: Text(texto, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: frente)),
    );
  }
}

class _TituloSeccion extends StatelessWidget {
  const _TituloSeccion(this.texto);
  final String texto;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, PidiSpacing.lg, 0, PidiSpacing.xs),
      child: Semantics(
        header: true,
        child: Text(texto, style: t.textTheme.titleMedium),
      ),
    );
  }
}

class BarraNavegacion extends StatelessWidget {
  const BarraNavegacion({super.key, required this.seleccion});
  final int seleccion;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: seleccion,
      onDestinationSelected: (_) {},
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Inicio'),
        NavigationDestination(
            icon: Icon(Icons.description_outlined), selectedIcon: Icon(Icons.description), label: 'Solicitudes'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Ajustes'),
      ],
    );
  }
}

// ------------------------------------------------------------------ 1. Inicio de sesión

class InicioSesionPantalla extends StatelessWidget {
  const InicioSesionPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar sesión')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(PidiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: PidiSpacing.lg),
              Text('Te damos la bienvenida', style: t.textTheme.headlineSmall),
              const SizedBox(height: PidiSpacing.xs),
              Text(
                'Entra con tu usuario institucional para consultar y dar seguimiento a tus solicitudes.',
                style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: PidiSpacing.xl),
              const PidiTextField(
                label: 'Usuario',
                hintText: 'nombre.apellido',
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: [AutofillHints.username],
              ),
              const SizedBox(height: PidiSpacing.md),
              const PidiTextField(
                label: 'Contraseña',
                obscureText: true,
                helperText: 'Distingue mayúsculas y minúsculas',
                textInputAction: TextInputAction.done,
                autofillHints: [AutofillHints.password],
              ),
              const SizedBox(height: PidiSpacing.lg),
              FilledButton(onPressed: () {}, child: const Text('Iniciar sesión')),
              const SizedBox(height: PidiSpacing.xs),
              TextButton(onPressed: () {}, child: const Text('¿Olvidaste tu contraseña?')),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ 2. Inicio

class InicioPantalla extends StatelessWidget {
  const InicioPantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;

    Widget resumen(String numero, String texto, IconData icono) => Expanded(
          child: Card.filled(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(PidiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icono, color: cs.onSurfaceVariant),
                  const SizedBox(height: PidiSpacing.xs),
                  Text(numero, style: t.textTheme.headlineMedium),
                  Text(texto, style: t.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inicio'),
        actions: [
          IconButton(
            tooltip: 'Notificaciones, 2 nuevas',
            onPressed: () {},
            icon: const Badge(label: Text('2'), child: Icon(Icons.notifications_outlined)),
          ),
        ],
      ),
      bottomNavigationBar: const BarraNavegacion(seleccion: 0),
      body: ListView(
        padding: const EdgeInsets.all(PidiSpacing.md),
        children: [
          Text('Hola, Mariana', style: t.textTheme.headlineSmall),
          Text('Este es el resumen de tus solicitudes.',
              style: t.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: PidiSpacing.md),
          Row(children: [
            resumen('3', 'Aprobadas', Icons.check_circle_outline),
            const SizedBox(width: PidiSpacing.xs),
            resumen('1', 'En revisión', Icons.hourglass_empty),
            const SizedBox(width: PidiSpacing.xs),
            resumen('1', 'Pendientes', Icons.pending_actions),
          ]),
          const SizedBox(height: PidiSpacing.md),
          Card.outlined(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(PidiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Te falta un documento', style: t.textTheme.titleMedium),
                  const SizedBox(height: PidiSpacing.xxs),
                  Text(
                    'Sube tu comprobante de domicilio para continuar con la solicitud 2027-0127.',
                    style: t.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  ),
                  const SizedBox(height: PidiSpacing.sm),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(onPressed: () {}, child: const Text('Subir documento')),
                  ),
                ],
              ),
            ),
          ),
          const _TituloSeccion('Actividad reciente'),
          for (final s in solicitudesEjemplo.take(3)) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(s.tramite),
              subtitle: Text('Folio ${s.folio} · ${s.fecha}'),
              trailing: EtiquetaEstado(s.estado),
              onTap: () {},
            ),
            const Divider(height: 1),
          ],
          TextButton(onPressed: () {}, child: const Text('Ver todas las solicitudes')),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ 3. Listado

class ListadoPantalla extends StatelessWidget {
  const ListadoPantalla({super.key, this.solicitudes = solicitudesEjemplo});
  final List<Solicitud> solicitudes;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis solicitudes'),
        actions: [
          IconButton(tooltip: 'Nueva solicitud', onPressed: () {}, icon: const Icon(Icons.add)),
        ],
      ),
      bottomNavigationBar: const BarraNavegacion(seleccion: 1),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(PidiSpacing.md, PidiSpacing.xs, PidiSpacing.md, 0),
            child: SearchBar(
              hintText: 'Busca por folio o trámite',
              leading: const Icon(Icons.search),
              elevation: const WidgetStatePropertyAll(0),
              onChanged: (_) {},
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.md, vertical: PidiSpacing.xs),
              children: [
                FilterChip(label: const Text('Todas'), selected: true, onSelected: (_) {}),
                const SizedBox(width: PidiSpacing.xs),
                FilterChip(label: const Text('Aprobadas'), selected: false, onSelected: (_) {}),
                const SizedBox(width: PidiSpacing.xs),
                FilterChip(label: const Text('En revisión'), selected: false, onSelected: (_) {}),
                const SizedBox(width: PidiSpacing.xs),
                FilterChip(label: const Text('Rechazadas'), selected: false, onSelected: (_) {}),
              ],
            ),
          ),
          Expanded(
            child: solicitudes.isEmpty
                ? const _EstadoVacio()
                : ListView.separated(
                    itemCount: solicitudes.length,
                    separatorBuilder: (_, _) => const Divider(height: 1, indent: PidiSpacing.md),
                    itemBuilder: (context, i) {
                      final s = solicitudes[i];
                      return ListTile(
                        title: Text(s.tramite),
                        subtitle: Text('Folio ${s.folio}\n${s.fecha}'),
                        isThreeLine: true,
                        trailing: EtiquetaEstado(s.estado),
                        onTap: () {},
                      );
                    },
                  ),
          ),
          if (solicitudes.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(PidiSpacing.xs),
              child: Text('${solicitudes.length} solicitudes',
                  style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
            ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ 4. Estado vacío

class _EstadoVacio extends StatelessWidget {
  const _EstadoVacio();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(PidiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: cs.onSurfaceVariant),
            const SizedBox(height: PidiSpacing.md),
            Text('Aún no tienes solicitudes', style: t.textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: PidiSpacing.xs),
            Text(
              'Cuando inicies un trámite lo verás aquí con su estado y sus avisos.',
              style: t.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: PidiSpacing.lg),
            FilledButton(onPressed: () {}, child: const Text('Nueva solicitud')),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ 5. Detalle

class DetallePantalla extends StatelessWidget {
  const DetallePantalla({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final cs = t.colorScheme;
    final pidi = context.pidiColors;

    Widget dato(String nombre, String valor) => ListTile(
          dense: true,
          title: Text(nombre, style: t.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
          subtitle: Text(valor, style: t.textTheme.bodyLarge),
        );

    Widget paso(String texto, String fecha, {required bool hecho}) => ListTile(
          dense: true,
          leading: Icon(
            hecho ? Icons.check_circle : Icons.radio_button_unchecked,
            color: hecho ? pidi.success : cs.outline,
          ),
          title: Text(texto),
          subtitle: Text(fecha),
        );

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Regresar', onPressed: () {}, icon: const Icon(Icons.arrow_back)),
        title: const Text('Solicitud 2027-0142'),
        actions: [
          IconButton(tooltip: 'Eliminar solicitud', onPressed: () {}, icon: const Icon(Icons.delete_outline)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(PidiSpacing.md),
        children: [
          Container(
            padding: const EdgeInsets.all(PidiSpacing.md),
            decoration: BoxDecoration(
              color: pidi.successContainer,
              borderRadius: BorderRadius.circular(PidiRadius.medium),
            ),
            child: Row(children: [
              Icon(Icons.check_circle, color: pidi.onSuccessContainer),
              const SizedBox(width: PidiSpacing.sm),
              Expanded(
                child: Text('Tu solicitud fue aprobada. Ya puedes descargar tu comprobante.',
                    style: t.textTheme.bodyMedium?.copyWith(color: pidi.onSuccessContainer)),
              ),
            ]),
          ),
          const _TituloSeccion('Datos de la solicitud'),
          Card.outlined(
            margin: EdgeInsets.zero,
            child: Column(children: [
              dato('Trámite', 'Constancia de domicilio'),
              const Divider(height: 1),
              dato('Folio', '2027-0142'),
              const Divider(height: 1),
              dato('Fecha de solicitud', '2 de diciembre de 2026'),
              const Divider(height: 1),
              dato('Modalidad', 'En línea'),
              const Divider(height: 1),
              ListTile(
                dense: true,
                title: Text('Estado', style: t.textTheme.bodySmall?.copyWith(color: cs.onSurfaceVariant)),
                subtitle: const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(top: PidiSpacing.xxs),
                    child: EtiquetaEstado(EstadoSolicitud.aprobada),
                  ),
                ),
              ),
            ]),
          ),
          const _TituloSeccion('Seguimiento'),
          const LinearProgressIndicator(value: 1),
          const SizedBox(height: PidiSpacing.xs),
          paso('Solicitud recibida', '2 dic 2026, 10:14', hecho: true),
          paso('Documentos revisados', '2 dic 2026, 12:40', hecho: true),
          paso('Solicitud aprobada', '2 dic 2026, 16:05', hecho: true),
          const SizedBox(height: PidiSpacing.lg),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download),
            label: const Text('Descargar comprobante'),
          ),
          const SizedBox(height: PidiSpacing.xs),
          OutlinedButton(onPressed: () {}, child: const Text('Compartir')),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------ 6. Formulario

class FormularioPantalla extends StatefulWidget {
  const FormularioPantalla({super.key, this.formKey});
  final GlobalKey<FormState>? formKey;

  @override
  State<FormularioPantalla> createState() => _FormularioPantallaState();
}

class _FormularioPantallaState extends State<FormularioPantalla> {
  int _modalidad = 0;
  bool _aviso = true;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(tooltip: 'Cerrar', onPressed: () {}, icon: const Icon(Icons.close)),
        title: const Text('Nueva solicitud'),
      ),
      body: Form(
        key: widget.formKey,
        child: ListView(
          padding: const EdgeInsets.all(PidiSpacing.md),
          children: [
            const _TituloSeccion('Tus datos'),
            const PidiTextField(label: 'Nombre completo', initialValue: 'Mariana López Ruiz'),
            const SizedBox(height: PidiSpacing.md),
            PidiTextField(
              label: 'Correo electrónico',
              keyboardType: TextInputType.emailAddress,
              helperText: 'Te avisaremos aquí cuando cambie el estado',
              validator: (v) => (v == null || v.isEmpty) ? 'Escribe tu correo electrónico' : null,
            ),
            const SizedBox(height: PidiSpacing.md),
            const PidiTextField(
              label: 'Teléfono (opcional)',
              keyboardType: TextInputType.phone,
              hintText: '10 dígitos',
            ),
            const _TituloSeccion('Trámite'),
            Text('Tipo de trámite', style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
            const SizedBox(height: PidiSpacing.xxs),
            DropdownMenu<String>(
              initialSelection: 'domicilio',
              expandedInsets: EdgeInsets.zero,
              dropdownMenuEntries: const [
                DropdownMenuEntry(value: 'domicilio', label: 'Constancia de domicilio'),
                DropdownMenuEntry(value: 'contacto', label: 'Cambio de datos de contacto'),
                DropdownMenuEntry(value: 'reposicion', label: 'Reposición de comprobante'),
              ],
            ),
            const SizedBox(height: PidiSpacing.md),
            Text('Modalidad', style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant)),
            const SizedBox(height: PidiSpacing.xxs),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('En línea')),
                ButtonSegment(value: 1, label: Text('En módulo')),
              ],
              selected: {_modalidad},
              onSelectionChanged: (s) => setState(() => _modalidad = s.first),
            ),
            const SizedBox(height: PidiSpacing.md),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _aviso,
              onChanged: (v) => setState(() => _aviso = v ?? false),
              title: const Text('Leí y acepto el aviso de privacidad'),
            ),
            const SizedBox(height: PidiSpacing.lg),
            Row(children: [
              Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Cancelar'))),
              const SizedBox(width: PidiSpacing.sm),
              Expanded(child: FilledButton(onPressed: () {}, child: const Text('Enviar solicitud'))),
            ]),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------ 7. Confirmación destructiva

/// Diálogo: el título nombra la acción y el botón dice lo que hace.
Future<bool?> confirmarEliminar(BuildContext context, String folio) {
  final cs = Theme.of(context).colorScheme;
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: Icon(Icons.delete_outline, color: cs.error),
      title: Text('¿Eliminar la solicitud $folio?'),
      content: const Text(
        'Se borrarán sus datos y documentos. Si la necesitas después, tendrás que iniciarla de nuevo.',
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: cs.error, foregroundColor: cs.onError),
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Eliminar'),
        ),
      ],
    ),
  );
}

// ------------------------------------------------------------------ 8. Ajustes

class AjustesPantalla extends StatefulWidget {
  const AjustesPantalla({super.key});

  @override
  State<AjustesPantalla> createState() => _AjustesPantallaState();
}

class _AjustesPantallaState extends State<AjustesPantalla> {
  int _tema = 2;
  bool _avisosEstado = true;
  bool _avisosCorreo = false;
  String _tamano = 'normal';

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      bottomNavigationBar: const BarraNavegacion(seleccion: 2),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: PidiSpacing.md),
        children: [
          const _TituloSeccion('Apariencia'),
          SegmentedButton<int>(
            segments: const [
              ButtonSegment(value: 0, label: Text('Claro'), icon: Icon(Icons.light_mode_outlined)),
              ButtonSegment(value: 1, label: Text('Oscuro'), icon: Icon(Icons.dark_mode_outlined)),
              ButtonSegment(value: 2, label: Text('Sistema')),
            ],
            selected: {_tema},
            onSelectionChanged: (s) => setState(() => _tema = s.first),
          ),
          const _TituloSeccion('Tamaño del texto'),
          RadioGroup<String>(
            groupValue: _tamano,
            onChanged: (v) => setState(() => _tamano = v ?? _tamano),
            child: const Column(children: [
              RadioListTile<String>(contentPadding: EdgeInsets.zero, value: 'normal', title: Text('Normal')),
              RadioListTile<String>(contentPadding: EdgeInsets.zero, value: 'grande', title: Text('Grande')),
            ]),
          ),
          const _TituloSeccion('Avisos'),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _avisosEstado,
            onChanged: (v) => setState(() => _avisosEstado = v),
            title: const Text('Cambios de estado'),
            subtitle: const Text('Cuando tu solicitud avance o necesite algo'),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _avisosCorreo,
            onChanged: (v) => setState(() => _avisosCorreo = v),
            title: const Text('También por correo'),
          ),
          const _TituloSeccion('Cuenta'),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_outline),
            title: const Text('Mariana López Ruiz'),
            subtitle: const Text('mariana.lopez'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.info_outline),
            title: const Text('Aviso de privacidad'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          const SizedBox(height: PidiSpacing.md),
          FilledButton(
            onPressed: () => ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('Cambios guardados'))),
            child: const Text('Guardar cambios'),
          ),
          const SizedBox(height: PidiSpacing.xs),
          TextButton(onPressed: () {}, child: const Text('Cerrar sesión')),
          Text('Versión 1.0.0', textAlign: TextAlign.center,
              style: t.textTheme.bodySmall?.copyWith(color: t.colorScheme.onSurfaceVariant)),
          const SizedBox(height: PidiSpacing.md),
        ],
      ),
    );
  }
}
