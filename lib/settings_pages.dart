// PANTALLAS: Acerca de esta aplicación, Seguridad y privacidad, Cambiar contraseña,
// Suscribir servicios (se abren desde el menú ☰)
part of 'main.dart';

const Color _kInk = Color(0xFF212121);
const String kAppVersion = '7.2.2';

// Claves para señalar elementos del Inicio durante el recorrido guiado.
final GlobalKey kTourMenuKey = GlobalKey(debugLabel: 'tourMenu');
final GlobalKey kTourAvatarKey = GlobalKey(debugLabel: 'tourAvatar');
final GlobalKey kTourDocsKey = GlobalKey(debugLabel: 'tourDocs');

/// Abre un enlace en el navegador (los enlaces se editan desde el menú oculto de Tina).
Future<void> openLink(BuildContext context, String raw) async {
  final messenger = ScaffoldMessenger.of(context);
  var text = raw.trim();
  if (text.isEmpty) {
    messenger.showSnackBar(
      const SnackBar(content: Text('Todavía no hay un enlace configurado.')),
    );
    return;
  }
  if (!text.contains('://')) text = 'https://$text';
  final uri = Uri.tryParse(text);
  var ok = false;
  if (uri != null) {
    try {
      ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
  if (!ok) {
    messenger.showSnackBar(
      const SnackBar(content: Text('No se pudo abrir el enlace.')),
    );
  }
}

/// Tarjeta blanca con esquinas redondeadas y sombra suave.
Widget _whiteCard({required Widget child, EdgeInsetsGeometry? padding}) {
  return Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(color: Color(0x26000000), blurRadius: 5, offset: Offset(0, 2)),
      ],
    ),
    child: child,
  );
}

// ───────────────────────── ACERCA DE ─────────────────────────

class AboutPage extends StatelessWidget {
  final AppStore store;
  const AboutPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Acerca de esta aplicación',
        children: [
          Center(child: _loginLogo(32.5)),
          const SizedBox(height: 4),
          Center(
            child: Text(
              'Versión $kAppVersion',
              style: const TextStyle(fontSize: 18.4, color: Color(0xFF757575)),
            ),
          ),
          const SizedBox(height: 41),
          // Cuadro blanco de TODO el logotipo (escudo + nombre del organismo en la app
          // original). Se cambia desde Tina y es distinto al de la pantalla de bienvenida.
          Center(
            child: Container(
              width: 212,
              height: 245,
              color: Colors.white,
              child: store.aboutImage == null
                  ? null
                  : Image.file(File(store.aboutImage!), fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 56),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(
              children: [
                _pillButton(
                  text: 'Cómo usar esta aplicación',
                  fontSize: 19.5,
                  height: 54,
                  onTap: () {
                    store.startTour();
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  },
                ),
                const SizedBox(height: 12),
                _pillButton(
                  text: 'Calificá esta aplicación',
                  fontSize: 19.4,
                  height: 54,
                  outlined: true,
                  onTap: () => openLink(context, store.urlRate),
                ),
                const SizedBox(height: 14),
                _pillButton(
                  text: 'Descargá más aplicaciones',
                  fontSize: 19.5,
                  height: 54,
                  outlined: true,
                  onTap: () => openLink(context, store.urlMore),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── SEGURIDAD Y PRIVACIDAD ─────────────────────────

class SecurityPage extends StatelessWidget {
  final AppStore store;
  const SecurityPage({super.key, required this.store});

  Widget _row(Widget icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 70,
        child: Row(
          children: [
            const SizedBox(width: 18),
            SizedBox(width: 30, child: Center(child: icon)),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                label,
                style: _barlow(20.3, FontWeight.w600, Colors.black),
              ),
            ),
            const Icon(Icons.chevron_right, size: 30, color: Colors.black),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Seguridad y privacidad',
      children: [
        _whiteCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 12),
                child: Text(
                  '¿Qué necesitás hacer?',
                  style: _barlow(20.5, FontWeight.w600, Colors.black),
                ),
              ),
              _row(
                const SizedBox(
                  width: 30,
                  height: 22,
                  child: CustomPaint(painter: _PasswordIconPainter()),
                ),
                'Cambiar contraseña',
                () => Navigator.of(context).push(
                  instantRoute((_) => ChangePasswordPage(store: store)),
                ),
              ),
              Container(height: 1, color: const Color(0xFFDDDDDD)),
              _row(
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CustomPaint(painter: _CircleXIconPainter()),
                ),
                'Eliminar cuenta',
                () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Servicio no disponible momentáneamente.'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PasswordIconPainter extends CustomPainter {
  const _PasswordIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = kLoginBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
        const Radius.circular(4),
      ),
      p,
    );
    final dot = Paint()..color = kLoginBlue;
    for (var i = 0; i < 4; i++) {
      canvas.drawCircle(Offset(7 + i * 5.3, size.height / 2), 1.3, dot);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CircleXIconPainter extends CustomPainter {
  const _CircleXIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = kLoginBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round;
    final c = size.center(Offset.zero);
    canvas.drawCircle(c, size.width / 2 - 1, p);
    canvas.drawLine(c + const Offset(-6.5, -6.5), c + const Offset(6.5, 6.5), p);
    canvas.drawLine(c + const Offset(6.5, -6.5), c + const Offset(-6.5, 6.5), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ───────────────────────── CAMBIAR CONTRASEÑA ─────────────────────────

/// Campo de contraseña con el ojo animado (oculta = tachado, visible = sin tachar).
class _PasswordInput extends StatefulWidget {
  final String hint;
  final TextEditingController controller;
  final VoidCallback onChanged;
  const _PasswordInput({
    required this.hint,
    required this.controller,
    required this.onChanged,
  });

  @override
  State<_PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<_PasswordInput>
    with SingleTickerProviderStateMixin {
  late final AnimationController _eye;
  bool _show = false;

  @override
  void initState() {
    super.initState();
    _eye = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 1,
    );
  }

  @override
  void dispose() {
    _eye.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _show = !_show);
    if (_show) {
      _eye.reverse();
    } else {
      _eye.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: !_show,
      enableSuggestions: false,
      autocorrect: false,
      cursorColor: kLoginBlue,
      onChanged: (_) => widget.onChanged(),
      style: _barlow(21, FontWeight.w400, _kInk),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: _barlow(21, FontWeight.w400, const Color(0xFF757575)),
        isDense: true,
        contentPadding: const EdgeInsets.fromLTRB(0, 14, 0, 12),
        suffixIcon: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _toggle,
          child: Padding(
            padding: const EdgeInsets.only(left: 8, right: 6),
            child: AnimatedBuilder(
              animation: _eye,
              builder: (context, _) => CustomPaint(
                size: const Size(26, 26),
                painter: _EyePainter(Curves.easeInOut.transform(_eye.value)),
              ),
            ),
          ),
        ),
        suffixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: kLoginLine, width: 1.3),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: kLoginBlue, width: 2),
        ),
      ),
    );
  }
}

class ChangePasswordPage extends StatefulWidget {
  final AppStore store;
  const ChangePasswordPage({super.key, required this.store});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _current = TextEditingController();
  final _new = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _current.dispose();
    _new.dispose();
    _confirm.dispose();
    super.dispose();
  }

  static final _special = RegExp(r'[!@#$%^&*(),.?":{}|<>]');

  List<(String, bool)> get _rules {
    final v = _new.text;
    return [
      ('Mínimo 8 caracteres.', v.length >= 8),
      ('Al menos una minúscula.', RegExp(r'[a-z]').hasMatch(v)),
      ('Al menos una mayúscula.', RegExp(r'[A-Z]').hasMatch(v)),
      ('Al menos un número.', RegExp(r'[0-9]').hasMatch(v)),
      ('Al menos un carácter especial.', _special.hasMatch(v)),
    ];
  }

  void _msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (_current.text.isEmpty) {
      _msg('Escribí tu contraseña actual.');
      return;
    }
    if (_rules.any((r) => !r.$2)) {
      _msg('La nueva contraseña no cumple todos los requisitos.');
      return;
    }
    if (_new.text != _confirm.text) {
      _msg('Las contraseñas nuevas no coinciden.');
      return;
    }
    final error = await widget.store.changePassword(_current.text, _new.text);
    if (!mounted) return;
    if (error != null) {
      _msg(error);
      return;
    }
    _msg('Contraseña modificada.');
    Navigator.of(context).pop();
  }

  Widget _ruleRow(String text, bool ok) {
    return SizedBox(
      height: 31,
      child: Row(
        children: [
          Expanded(
            child: Text(text, style: _barlow(17.1, FontWeight.w400, _kInk)),
          ),
          Icon(
            ok ? Icons.check_circle_outline : Icons.error_outline,
            size: 22,
            color: ok ? const Color(0xFF2E7D32) : const Color(0xFFD32F2F),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: widget.store,
      title: 'Seguridad y privacidad',
      background: kLoginGrey,
      children: [
        _whiteCard(
          padding: const EdgeInsets.fromLTRB(26, 28, 26, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Escribí tu contraseña actual',
                style: _barlow(19.7, FontWeight.w600, _kInk),
              ),
              const SizedBox(height: 18),
              _PasswordInput(
                hint: 'Contraseña',
                controller: _current,
                onChanged: () => setState(() {}),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _whiteCard(
          padding: const EdgeInsets.fromLTRB(26, 28, 26, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ingresá tu nueva contraseña',
                style: _barlow(19.7, FontWeight.w600, _kInk),
              ),
              const SizedBox(height: 18),
              _PasswordInput(
                hint: 'Crea tu contraseña',
                controller: _new,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 28),
              _PasswordInput(
                hint: 'Confirmar contraseña',
                controller: _confirm,
                onChanged: () => setState(() {}),
              ),
              const SizedBox(height: 14),
              for (final r in _rules) _ruleRow(r.$1, r.$2),
              const SizedBox(height: 26),
              Text(
                '¡Lo más importante! Que la puedas recordar.',
                style: _barlow(19.6, FontWeight.w600, _kInk).copyWith(height: 1.2),
              ),
              const SizedBox(height: 22),
              RichText(
                text: TextSpan(
                  style: _barlow(19.6, FontWeight.w400, _kInk).copyWith(height: 1.2),
                  children: [
                    TextSpan(
                      text: 'Nota:',
                      style: _barlow(19.6, FontWeight.w700, _kInk),
                    ),
                    const TextSpan(text: ' Los carateres especiales aceptados son '),
                    TextSpan(
                      text: r'!@#$%^&*(),.?":{}|<>',
                      style: _barlow(19.6, FontWeight.w700, _kInk),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              _pillButton(
                text: 'Modificar contraseña',
                fontSize: 17.1,
                height: 46,
                onTap: _submit,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────────────────── SUSCRIBIR SERVICIOS ─────────────────────────

class SubscribePage extends StatefulWidget {
  final AppStore store;
  const SubscribePage({super.key, required this.store});

  @override
  State<SubscribePage> createState() => _SubscribePageState();
}

class _SubscribePageState extends State<SubscribePage> {
  final Set<int> _open = {};
  final Map<int, bool> _on = {};

  static const _items = [
    ('doc', 'Documentos'),
    ('car', 'Vehículos'),
    ('heart', 'Salud'),
    ('work', 'Trabajo'),
  ];

  Widget _card(int i) {
    final open = _open.contains(i);
    final (kind, label) = _items[i];
    return Padding(
      padding: const EdgeInsets.only(bottom: 21),
      child: _whiteCard(
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => setState(() {
                if (open) {
                  _open.remove(i);
                } else {
                  _open.add(i);
                }
              }),
              child: SizedBox(
                height: 64,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 12, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Mostrar en la aplicación',
                        style: _barlow(17.2, FontWeight.w400, _kInk),
                      ),
                    ),
                    Switch(
                      value: _on[i] ?? true,
                      activeColor: kLoginBlue,
                      onChanged: (v) => setState(() => _on[i] = v),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: widget.store,
      title: 'Suscribir servicios',
      background: kLoginGrey,
      children: [
        const SizedBox(height: 9),
        _whiteCard(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Elegí los servicios que querés ver en la aplicación',
                style: _barlow(24.5, FontWeight.w600, const Color(0xFF333333))
                    .copyWith(height: 1.2),
              ),
              const SizedBox(height: 8),
              Text(
                'Recordá que sólo verás los documentos que ya tengas emitidos para tu DNI.',
                style: _barlow(17.2, FontWeight.w400, const Color(0xFF333333))
                    .copyWith(height: 1.25),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
        for (var i = 0; i < _items.length; i++) _card(i),
      ],
    );
  }
}


// ───────────────────────── RECORRIDO GUIADO ─────────────────────────
// "Cómo usar esta aplicación": oscurece el Inicio y señala 4 elementos, uno por paso.

class _TourOverlay extends StatefulWidget {
  final AppStore store;
  const _TourOverlay({required this.store});

  @override
  State<_TourOverlay> createState() => _TourOverlayState();
}

class _TourOverlayState extends State<_TourOverlay> {
  static const _steps = [
    ('Personalizá tu App', 'Suscribí los servicios que querés ver y asociá a tus hijos menores'),
    ('Mi Argentina es tu identidad digital', 'Por eso mantené tu perfil siempre actualizado'),
    ('Tu DNI digital y el de tus hijos', 'Solicitalos en Mis Documentos y llevalos en tu teléfono'),
    ('¿Tenés consultas?', 'Chateá con Tina'),
  ];

  @override
  void initState() {
    super.initState();
    // Una vez dibujada la pantalla, se vuelve a medir dónde están los elementos.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  Rect? _rectOf(GlobalKey key) {
    final ctx = key.currentContext;
    final me = context.findRenderObject();
    if (ctx == null || me is! RenderBox || !me.hasSize) return null;
    final ro = ctx.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
    return me.globalToLocal(ro.localToGlobal(Offset.zero)) & ro.size;
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    final step = store.tourStep.clamp(0, 3);
    final mq = MediaQuery.of(context);
    final size = mq.size;
    final top = mq.padding.top;

    Rect target;
    double radius;
    switch (step) {
      case 0:
        target = (_rectOf(kTourMenuKey) ?? Rect.fromLTWH(17, top + 9, 25, 38))
            .inflate(10);
        radius = 14;
        break;
      case 1:
        target = (_rectOf(kTourAvatarKey) ??
                Rect.fromLTWH(size.width - 55, top + 9, 38, 38))
            .inflate(9);
        radius = 30;
        break;
      case 2:
        target = (_rectOf(kTourDocsKey) ?? Rect.fromLTWH(17, 330, 80, 90))
            .inflate(4);
        radius = 10;
        break;
      default:
        final w = size.width / 4;
        target = Rect.fromLTWH(w * 3, size.height - mq.padding.bottom - 61, w, 61)
            .deflate(3);
        radius = 10;
    }

    final below = target.center.dy < size.height * 0.5;
    final (title, body) = _steps[step];
    final last = step == 3;

    final card = Material(
      color: Colors.white,
      elevation: 6,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      title,
                      style: _barlow(17, FontWeight.w600, _kInk),
                    ),
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: store.endTour,
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(Icons.close, size: 22, color: _kInk),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 6, top: 4),
              child: Text(body, style: _barlow(15, FontWeight.w400, const Color(0xFF333333))),
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: Row(
                children: [
                  Text(
                    '${step + 1} de 4',
                    style: _barlow(13, FontWeight.w500, kLoginBlue),
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 34,
                    child: Material(
                      color: kLoginBlue,
                      shape: const StadiumBorder(),
                      child: InkWell(
                        customBorder: const StadiumBorder(),
                        onTap: store.nextTour,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 22),
                          child: Center(
                            child: Text(
                              last ? 'Finalizar' : 'Siguiente',
                              style: _barlow(15, FontWeight.w600, Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: CustomPaint(
              painter: _TourScrimPainter(
                RRect.fromRectAndRadius(target, Radius.circular(radius)),
              ),
            ),
          ),
        ),
        if (below)
          Positioned(
            left: 20,
            right: 20,
            top: target.bottom + 14,
            child: card,
          )
        else
          Positioned(
            left: 20,
            right: 20,
            bottom: size.height - target.top + 14,
            child: card,
          ),
      ],
    );
  }
}

/// Fondo oscuro con un agujero redondeado sobre el elemento señalado.
class _TourScrimPainter extends CustomPainter {
  final RRect hole;
  const _TourScrimPainter(this.hole);

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(hole);
    canvas.drawPath(path, Paint()..color = const Color(0x99000000));
  }

  @override
  bool shouldRepaint(covariant _TourScrimPainter old) => old.hole != hole;
}
