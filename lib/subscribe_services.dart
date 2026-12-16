// PANTALLA: Suscribir servicios (lista de servicios con Agregar / Quitar).
// Es solo una maqueta: agregar o quitar no cambia nada en el resto de la aplicación.
part of 'main.dart';

/// Grupos de servicios: (icono, título, [(nombre, ¿empieza agregado?)]).
const List<(String, String, List<(String, bool)>)> kServiceGroups = [
  (
    'doc',
    'Documentos',
    [
      ('Antecedentes penales', true),
      ('Título secundario / terciario', false),
      ('Certificado de discapacidad (CUD) digital', true),
      ('Pase Libre Multimodal PBA', false),
      ('Matrícula profesional de salud', false),
      ('Credenciales Renar', false),
      ('Licencia aeronáutica', false),
      ('Certificación Médica Aeronáutica', false),
      ('Certificado náutico deportivo', false),
      ('Personal de Prefectura Naval Argentina', false),
      ('Matrículas de los Colegios de Abogados (GBA)', false),
      ('Matrículas de los Colegios de Abogados (Capital Federal)', false),
      ('Matrícula de los Colegios de Escribanos (Capital Federal)', false),
      ('Certificado de Operador de Telecomunicaciones', false),
      ('Credencial digital para radioaficionados', false),
    ],
  ),
  (
    'car',
    'Vehículos',
    [
      ('Licencia de conducir', false),
      ('Cédulas automotor', true),
      ('Símbolo automotor digital', true),
    ],
  ),
  (
    'heart',
    'Salud',
    [
      ('Certificado Vacuna COVID19', true),
      ('Credencial de cannabis medicinal', false),
      ('Credencial de trasplantado', false),
      ('Credencial donante de órganos', false),
      ('Credencial médula', false),
      ('Cobertura de salud', false),
      ('Recetas electrónicas', true),
    ],
  ),
  (
    'work',
    'Trabajo',
    [
      ('Credencial de ART', true),
      ('Aportes empleadores', true),
    ],
  ),
];

class ServicesPage extends StatefulWidget {
  final AppStore store;
  const ServicesPage({super.key, required this.store});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage>
    with SingleTickerProviderStateMixin {
  /// Estado de cada servicio mientras la app está abierta (no se guarda en ningún lado).
  static final Map<String, bool> _state = {};

  int? _open;
  bool _loading = false;
  late final AnimationController _spin;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  bool _isOn(int g, int i) {
    final item = kServiceGroups[g].$3[i];
    return _state['$g-$i'] ?? item.$2;
  }

  Future<void> _tap(int g, int i) async {
    final name = kServiceGroups[g].$3[i].$1;
    final on = _isOn(g, i);
    if (on) {
      final ok = await showDialog<bool>(
        context: context,
        barrierColor: const Color(0x66000000),
        builder: (_) => _SvcDialog(title: name, confirm: true),
      );
      if (ok != true || !mounted) return;
    }
    setState(() => _loading = true);
    _spin.repeat();
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    _spin.stop();
    setState(() {
      _state['$g-$i'] = !on;
      _loading = false;
    });
    await showDialog<void>(
      context: context,
      barrierColor: const Color(0x66000000),
      builder: (_) => _SvcDialog(title: name, added: !on),
    );
  }

  Widget _button(int g, int i) {
    final on = _isOn(g, i);
    return Material(
      color: on ? Colors.white : kLoginBlue,
      shape: StadiumBorder(
        side: on
            ? const BorderSide(color: kLoginBlue, width: 2.2)
            : BorderSide.none,
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => _tap(g, i),
        child: Container(
          height: 29,
          padding: const EdgeInsets.symmetric(horizontal: 12.5),
          alignment: Alignment.center,
          child: Text(
            on ? 'Quitar' : 'Agregar',
            style: _barlow(17.1, FontWeight.w600, on ? kLoginBlue : Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _row(int g, int i) {
    return Container(
      decoration: BoxDecoration(
        border: i == 0
            ? null
            : const Border(
                top: BorderSide(color: Color(0xFFE4E4E4), width: 1.2),
              ),
      ),
      padding: const EdgeInsets.fromLTRB(26, 26.5, 26, 26.5),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Text(
                kServiceGroups[g].$3[i].$1,
                style: _barlow(17.2, FontWeight.w400, _kInk)
                    .copyWith(height: 1.285),
              ),
            ),
          ),
          _button(g, i),
        ],
      ),
    );
  }

  Widget _group(int g) {
    final open = _open == g;
    final (kind, label, items) = kServiceGroups[g];
    return Padding(
      padding: const EdgeInsets.only(bottom: 21),
      child: _whiteCard(
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() => _open = open ? null : g),
              child: SizedBox(
                height: open ? 72 : 64,
                child: Row(
                  children: [
                    const SizedBox(width: 18),
                    SizedBox(width: 40, child: Center(child: _TileIcon(kind))),
                    const SizedBox(width: 27),
                    Expanded(
                      child: Text(
                        label,
                        style: _barlow(19.6, FontWeight.w600, Colors.black),
                      ),
                    ),
                    Icon(
                      open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                      size: 28,
                      color: Colors.black,
                    ),
                    const SizedBox(width: 14),
                  ],
                ),
              ),
            ),
            if (open)
              for (var i = 0; i < items.length; i++) _row(g, i),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: kLoginGrey,
        appBar: AppBar(
          backgroundColor: kPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          toolbarHeight: 56,
          titleSpacing: 12,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, size: 28),
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: const Text(
            'Suscribir servicios',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        body: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(17, 26, 17, 24),
              children: [
                _whiteCard(
                  padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Elegí los servicios que querés ver en la aplicación',
                        style: _barlow(24.5, FontWeight.w600,
                                const Color(0xFF333333))
                            .copyWith(height: 1.2),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Recordá que sólo verás los documentos que ya tengas '
                        'emitidos para tu DNI.',
                        style: _barlow(17.2, FontWeight.w400,
                                const Color(0xFF333333))
                            .copyWith(height: 1.25),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                for (var g = 0; g < kServiceGroups.length; g++) _group(g),
              ],
            ),
            if (_loading)
              Positioned.fill(
                child: Container(
                  color: const Color(0xFFEEEEEE),
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: 162,
                    height: 162,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        AnimatedBuilder(
                          animation: _spin,
                          builder: (context, _) => CustomPaint(
                            size: const Size(162, 162),
                            painter: _SvcSpinnerPainter(_spin.value),
                          ),
                        ),
                        const Text(
                          'Actualizando servicio...',
                          style: TextStyle(
                            fontSize: 14.5,
                            color: kLoginBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
        bottomNavigationBar: MaquetaBottomBar(store: widget.store),
      ),
    );
  }
}

/// Aro de carga: pista clara + arco azul que gira.
class _SvcSpinnerPainter extends CustomPainter {
  final double t;
  const _SvcSpinnerPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 4;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = const Color(0xFFF6F6F6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7.5,
    );
    canvas.drawArc(
      rect,
      t * 2 * math.pi - math.pi / 2,
      math.pi * 0.62,
      false,
      Paint()
        ..color = kLoginBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7.5
        ..strokeCap = StrokeCap.butt,
    );
  }

  @override
  bool shouldRepaint(covariant _SvcSpinnerPainter old) => old.t != t;
}

/// Cuadro de diálogo: confirmación para quitar o aviso de "se agregó / se eliminó".
class _SvcDialog extends StatelessWidget {
  final String title;
  final bool confirm;
  final bool added;
  const _SvcDialog({required this.title, this.confirm = false, this.added = true});

  @override
  Widget build(BuildContext context) {
    final body = _barlow(17.2, FontWeight.w400, const Color(0xFF333333))
        .copyWith(height: 1.45);
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 45),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 71,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _barlow(24.6, FontWeight.w600, _kInk),
            ),
          ),
          const Divider(height: 1.1, thickness: 1.1, color: Color(0xFFE5E5E5)),
          if (confirm) ...[
            const SizedBox(height: 28),
            const Center(
              child: Icon(Icons.error_outline,
                  color: Color(0xFFF2B01E), size: 34),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Text(
                '¿Confirmás que querés quitar este servicio de tu perfil?',
                style: body,
              ),
            ),
            const SizedBox(height: 17),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Material(
                color: kLoginBlue,
                shape: const StadiumBorder(),
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  onTap: () => Navigator.of(context).pop(true),
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    child: Text(
                      'Quitar servicio',
                      style: _barlow(20.5, FontWeight.w400, Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 9),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Material(
                color: Colors.white,
                shape: const StadiumBorder(
                  side: BorderSide(color: kLoginBlue, width: 2),
                ),
                child: InkWell(
                  customBorder: const StadiumBorder(),
                  onTap: () => Navigator.of(context).pop(false),
                  child: Container(
                    height: 46,
                    alignment: Alignment.center,
                    child: Text(
                      'Cancelar y volver',
                      style: _barlow(20.5, FontWeight.w400, kLoginBlue),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 52),
          ] else ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 17, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: Color(0xFF2FB45A), size: 30),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      added
                          ? 'El servicio se agregó correctamente.'
                          : 'El servicio se eliminó correctamente.',
                      style: body,
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 17, 13.5),
                  child: Text(
                    'Cerrar',
                    style: _barlow(17.1, FontWeight.w500, kLoginBlue),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
