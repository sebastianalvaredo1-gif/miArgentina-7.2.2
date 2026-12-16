// PANTALLA: Vehículos
part of 'main.dart';

class VehiclesPage extends StatelessWidget {
  final AppStore store;
  const VehiclesPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Vehículos',
        refresh: true,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 22),
            padding: const EdgeInsets.fromLTRB(20, 16, 14, 16),
            decoration: BoxDecoration(
              color: const Color(0xFFA9C9E6),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Expanded(
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: kFont,
                        fontSize: 18.1,
                        height: 1.2,
                        color: Color(0xFF222222),
                      ),
                      children: [
                        TextSpan(
                          text: 'Si viajas al exterior y no contás con cédula '
                              'física y/o patente, comunícate con la ',
                        ),
                        TextSpan(
                          text: 'DNRPA',
                          style: TextStyle(color: kPrimary),
                        ),
                        TextSpan(text: ' para asesorarte.'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const SizedBox(
                  width: 82,
                  height: 71,
                  child: CustomPaint(painter: _CarNoticePainter()),
                ),
              ],
            ),
          ),
          InfoCard(
            padding: const EdgeInsets.fromLTRB(17, 24, 17, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Text(
                    'Agregá servicios',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Text(
                    'Asociá servicios para ver tu licencia de conducir',
                    style: TextStyle(fontSize: 16, height: 1.25),
                  ),
                ),
                const SizedBox(height: 24),
                PillButton(
                  'Agregar servicios',
                  onTap: () => Navigator.of(context).push(
                    instantRoute((_) => SubscribePage(store: store)),
                  ),
                ),
              ],
            ),
          ),
          InfoCard(
            padding: const EdgeInsets.fromLTRB(21, 24, 17, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Vehículos a mi nombre',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 26),
                InkWell(
                  onTap: () => Navigator.of(context).push(
                    instantRoute((_) => VehicleDetailPage(store: store)),
                  ),
                  child: Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              store.x('v_brand'),
                              style: const TextStyle(
                                fontSize: 17,
                                letterSpacing: 1,
                                color: kGreyText,
                              ),
                            ),
                            Text(
                              store.x('v_plate'),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: kPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, size: 34),
                    ],
                  ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────── Detalle del vehículo (Cédula verde / Seguro / Radicación) ─────────────────────

class VehicleDetailPage extends StatefulWidget {
  final AppStore store;
  const VehicleDetailPage({super.key, required this.store});

  @override
  State<VehicleDetailPage> createState() => _VehicleDetailPageState();
}

class _VehicleDetailPageState extends State<VehicleDetailPage>
    with SingleTickerProviderStateMixin {
  int _tab = 0;
  int _prev = 0;
  late final AnimationController _pulse;
  late final String _stamp;

  static const _tabs = ['Cédula verde', 'Seguro', 'Radicación'];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    final n = DateTime.now();
    String t(int v) => v.toString().padLeft(2, '0');
    _stamp = '${t(n.day)}/${t(n.month)}/${n.year} ${t(n.hour)}:${t(n.minute)}';
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _select(int i) {
    if (i == _tab) return;
    setState(() {
      _prev = _tab;
      _tab = i;
    });
  }

  static const _ink = Color(0xFF212121);

  Widget _header() {
    return SizedBox(
      height: 89,
      child: Padding(
        padding: const EdgeInsets.only(left: 22, right: 16),
        child: Row(
          children: [
            const SizedBox(
              width: 42,
              height: 26,
              child: CustomPaint(painter: _CarOutlinePainter()),
            ),
            Container(
              width: 1.2,
              height: 34,
              margin: const EdgeInsets.symmetric(horizontal: 14),
              color: const Color(0xFF999999),
            ),
            Expanded(
              child: Text(
                widget.store.x('v_brand').toUpperCase(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: kBarlow,
                  fontSize: 20.2,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabBar() {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          for (var i = 0; i < _tabs.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => _select(i),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: i == _tab ? kPrimary : Colors.transparent,
                        width: 2.5,
                      ),
                    ),
                  ),
                  child: Text(
                    _tabs[i],
                    style: TextStyle(
                      fontFamily: kBarlow,
                      fontSize: 17.7,
                      fontWeight: FontWeight.w600,
                      color: i == _tab ? _ink : kGreyText,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _skeleton() {
    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final c = Color.lerp(
          const Color(0xFFEDEDED),
          const Color(0xFFF7F7F7),
          _pulse.value,
        )!;
        Widget box(double h) => Container(
              height: h,
              decoration: BoxDecoration(
                color: c,
                borderRadius: BorderRadius.circular(9),
              ),
            );
        return Column(
          children: [
            const SizedBox(height: 10),
            box(74),
            const SizedBox(height: 11),
            box(73),
          ],
        );
      },
    );
  }

  Widget _greenCard() {
    const label = TextStyle(
      fontFamily: kBarlow,
      fontSize: 16.9,
      color: Color(0xFF707070),
    );
    const value = TextStyle(
      fontFamily: kBarlow,
      fontSize: 19.3,
      fontWeight: FontWeight.w500,
      color: _ink,
    );
    return InfoCard(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(color: kPrimary, width: 1.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        'VERDE',
                        style: TextStyle(
                          fontSize: 7,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          color: kPrimary,
                        ),
                      ),
                      SizedBox(height: 1),
                      SizedBox(
                        width: 20,
                        height: 11,
                        child: CustomPaint(painter: _CarOutlinePainter()),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1.2,
                  height: 52,
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  color: const Color(0xFFDDDDDD),
                ),
                const Expanded(
                  child: Text(
                    'Cédula de identificación del vehículo (cédula verde)',
                    style: TextStyle(
                      fontFamily: kBarlow,
                      fontSize: 20.4,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: _ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
          kDivider,
          const SizedBox(height: 16),
          const SizedBox(
            width: 199,
            height: 199,
            child: CustomPaint(painter: _FakeQrPainter()),
          ),
          const SizedBox(height: 10),
          Text(
            'Última actualización $_stamp hs.',
            style: const TextStyle(
              fontFamily: kBarlow,
              fontSize: 16.9,
              color: _ink,
            ),
          ),
          const SizedBox(height: 28),
          Padding(
            padding: const EdgeInsets.only(left: 28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 173,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Estado', style: label),
                      const SizedBox(height: 5),
                      Row(
                        children: const [
                          Icon(Icons.check_circle,
                              color: Color(0xFF2FB45A), size: 26),
                          SizedBox(width: 7),
                          Text('Vigente', style: value),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Número de cédula', style: label),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(widget.store.x('v_cedula'), style: value),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: _BarlowPill('Ver cédula', onTap: () {}),
          ),
          const SizedBox(height: 12.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: _BarlowPill('Habilitar a conducir', outlined: true, onTap: () {}),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }

  Widget _insuranceCard() {
    return InfoCard(
      margin: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Padding(
            padding: EdgeInsets.fromLTRB(22, 17, 16, 17),
            child: Text(
              'Seguro del automotor',
              style: TextStyle(
                fontFamily: kBarlow,
                fontSize: 20.4,
                fontWeight: FontWeight.w700,
                color: _ink,
              ),
            ),
          ),
          kDivider,
          Padding(
            padding: EdgeInsets.fromLTRB(22, 18, 18, 20),
            child: Text(
              'Pronto podrás tener la tarjeta de seguro obligatoria digital en '
              'esta aplicación. Aún no contamos con tu información.\n'
              'Superintendencia de Seguros de la Nación.',
              style: TextStyle(
                fontFamily: kBarlow,
                fontSize: 16.9,
                height: 1.22,
                color: Color(0xFF444444),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _content() {
    switch (_tab) {
      case 0:
        return _greenCard();
      case 1:
        return _insuranceCard();
      default:
        return _skeleton(); // Radicación: la carga nunca termina
    }
  }

  @override
  Widget build(BuildContext context) {
    final dir = _tab >= _prev ? 1.0 : -1.0;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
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
          title: Text(
            widget.store.x('v_plate'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        body: Column(
          children: [
            _header(),
            _tabBar(),
            Expanded(
              child: ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  transitionBuilder: (child, anim) => SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset(dir * 0.5, 0),
                      end: Offset.zero,
                    ).animate(anim),
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  child: ListView(
                    key: ValueKey(_tab),
                    padding: const EdgeInsets.fromLTRB(16, 17, 16, 24),
                    children: [_content()],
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

/// Auto de contorno (dibujo propio).
class _CarOutlinePainter extends CustomPainter {
  const _CarOutlinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * 0.085 + 0.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final body = Path()
      ..moveTo(w * 0.07, h * 0.78)
      ..lineTo(w * 0.04, h * 0.58)
      ..quadraticBezierTo(w * 0.04, h * 0.5, w * 0.14, h * 0.47)
      ..lineTo(w * 0.3, h * 0.22)
      ..quadraticBezierTo(w * 0.33, h * 0.12, w * 0.43, h * 0.12)
      ..lineTo(w * 0.62, h * 0.12)
      ..quadraticBezierTo(w * 0.72, h * 0.12, w * 0.78, h * 0.34)
      ..lineTo(w * 0.9, h * 0.46)
      ..quadraticBezierTo(w * 0.97, h * 0.5, w * 0.96, h * 0.62)
      ..lineTo(w * 0.93, h * 0.78);
    canvas.drawPath(body, p);
    canvas.drawLine(Offset(w * 0.3, h * 0.78), Offset(w * 0.7, h * 0.78), p);
    canvas.drawCircle(Offset(w * 0.2, h * 0.8), h * 0.17, p);
    canvas.drawCircle(Offset(w * 0.8, h * 0.8), h * 0.17, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

/// QR decorativo (no es un código real ni se puede escanear).
class _FakeQrPainter extends CustomPainter {
  const _FakeQrPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const n = 57;
    final m = size.width / n;
    final black = Paint()..color = Colors.black;
    var seed = 20260101;
    bool next() {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      return (seed >> 16) & 3 != 0 ? ((seed >> 8) & 1 == 1) : false;
    }

    bool inFinder(int x, int y) =>
        (x < 8 && y < 8) || (x >= n - 8 && y < 8) || (x < 8 && y >= n - 8);
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        final bit = next();
        if (!inFinder(x, y) && bit) {
          canvas.drawRect(Rect.fromLTWH(x * m, y * m, m + 0.3, m + 0.3), black);
        }
      }
    }
    void finder(int ox, int oy) {
      canvas.drawRect(Rect.fromLTWH(ox * m, oy * m, 7 * m, 7 * m), black);
      canvas.drawRect(
        Rect.fromLTWH((ox + 1) * m, (oy + 1) * m, 5 * m, 5 * m),
        Paint()..color = Colors.white,
      );
      canvas.drawRect(
        Rect.fromLTWH((ox + 2) * m, (oy + 2) * m, 3 * m, 3 * m),
        black,
      );
    }

    finder(0, 0);
    finder(n - 7, 0);
    finder(0, n - 7);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
