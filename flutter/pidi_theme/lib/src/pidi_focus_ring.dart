import 'package:material_ui/material_ui.dart';

import 'pidi_colors.dart';
import 'pidi_tokens.dart';

/// Anillo de foco PIDI exacto (maestro v14): contorno sólido de 2 px `foco`, a 3 px
/// por fuera del contenedor visible y con el radio del control + 3 px (radio 0 → 2 px).
///
/// El tema ya marca el foco de teclado con un borde de 2 px en el propio control.
/// Envuelve un control con este widget cuando la pantalla deba seguir la ficha al
/// pie de la letra (por ejemplo, en web o escritorio con mucho uso de teclado).
///
/// Solo se dibuja con navegación por teclado; con puntero o toque no aparece.
/// Adaptado de `PidiFocusRing` del paquete pidi_material.
class PidiFocusRing extends StatefulWidget {
  const PidiFocusRing({
    super.key,
    required this.child,
    this.radio = PidiRadius.control,
    this.forzar = false,
  });

  final Widget child;

  /// Radio del control que envuelve.
  final double radio;

  /// Muestra el anillo siempre (útil para muestras del estado Focused).
  final bool forzar;

  @override
  State<PidiFocusRing> createState() => _PidiFocusRingState();
}

class _PidiFocusRingState extends State<PidiFocusRing> {
  bool _foco = false;
  bool _teclado = FocusManager.instance.highlightMode == FocusHighlightMode.traditional;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addHighlightModeListener(_cambioDeModo);
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(_cambioDeModo);
    super.dispose();
  }

  void _cambioDeModo(FocusHighlightMode modo) {
    final teclado = modo == FocusHighlightMode.traditional;
    if (teclado != _teclado && mounted) setState(() => _teclado = teclado);
  }

  @override
  Widget build(BuildContext context) {
    final visible = widget.forzar || (_foco && _teclado);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      includeSemantics: false,
      onFocusChange: (f) => setState(() => _foco = f),
      child: CustomPaint(
        foregroundPainter: visible
            ? _AnilloPainter(color: context.pidiColors.foco, radio: widget.radio)
            : null,
        child: widget.child,
      ),
    );
  }
}

class _AnilloPainter extends CustomPainter {
  _AnilloPainter({required this.color, required this.radio});

  final Color color;
  final double radio;

  @override
  void paint(Canvas canvas, Size size) {
    const grosor = PidiDimens.focusWidth;
    const d = PidiDimens.focusOffset + grosor / 2;
    final rect = (Offset.zero & size).inflate(d);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radio > 0 ? radio + d : 2)),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = grosor,
    );
  }

  @override
  bool shouldRepaint(_AnilloPainter old) => old.color != color || old.radio != radio;
}
