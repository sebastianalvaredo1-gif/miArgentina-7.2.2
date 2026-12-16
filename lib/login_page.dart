// PANTALLAS: Bienvenida, Ingreso (CUIL y contraseña), "Ingresando..." y Crear cuenta
// Es una SIMULACIÓN: no verifica nada, no guarda ni envía el CUIL ni la contraseña.
part of 'main.dart';

const Color kLoginBlue = Color(0xFF372FC2);
const Color kLoginMi = Color(0xFF73A8DC);
const Color kLoginGrey = Color(0xFFF0F0F0);
const Color kLoginLine = Color(0xFF6B737E);
const String kBarlow = 'Barlow';
const String kProjectName = 'MiProyecto';

TextStyle _barlow(double size, FontWeight weight, Color color) => TextStyle(
      fontFamily: kBarlow,
      fontFamilyFallback: const ['Roboto'],
      fontSize: size,
      fontWeight: weight,
      color: color,
    );

/// Logo "miMaqueta" (misma letra y colores que el de Inicio, en otro tamaño).
Widget _loginLogo(double size, {Color rest = kLoginBlue}) {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      style: TextStyle(
        fontFamily: kLogoFont,
        fontFamilyFallback: const ['Roboto'],
        fontVariations: const [FontVariation('wght', 600)],
        fontSize: size,
        fontWeight: FontWeight.w700,
        color: rest,
        height: 1.1,
      ),
      children: const [
        TextSpan(
          text: kLogoMi,
          style: TextStyle(
            color: kLoginMi,
            fontWeight: FontWeight.w500,
            fontVariations: [FontVariation('wght', 500)],
          ),
        ),
        TextSpan(text: kLogoName),
      ],
    ),
  );
}

/// Botón redondeado: relleno (principal) o con borde (secundario).
Widget _pillButton({
  required String text,
  required double fontSize,
  required double height,
  required VoidCallback onTap,
  bool outlined = false,
}) {
  return SizedBox(
    height: height,
    width: double.infinity,
    child: Material(
      color: outlined ? Colors.white : kLoginBlue,
      shape: StadiumBorder(
        side: outlined
            ? const BorderSide(color: kLoginBlue, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Center(
          child: Text(
            text,
            style: _barlow(
              fontSize,
              FontWeight.w600,
              outlined ? kLoginBlue : Colors.white,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Aviso fijo de la maqueta (no editable).
Widget _loginNotice() {
  return const Padding(
    padding: EdgeInsets.fromLTRB(24, 18, 24, 18),
    child: Text(
      '$kFixedTitle\nMaqueta educativa. Tu cuenta se guarda solo en este celular '
      '(la contraseña, cifrada) y no se envía a ningún servidor.',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 14,
        height: 1.35,
        fontWeight: FontWeight.w500,
        color: Color(0xFF616161),
      ),
    ),
  );
}

// ───────────────────────── BIENVENIDA ─────────────────────────

class WelcomePage extends StatelessWidget {
  final AppStore store;
  const WelcomePage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, c) {
            final h = c.maxHeight;
            // Posiciones medidas sobre la captura (pantalla de 2400 px).
            double y(double px) => (px - 88) / 2177 * h;
            return Stack(
              children: [
                Positioned(
                  top: y(645) - 118,
                  left: 0,
                  right: 0,
                  height: 236,
                  child: Center(child: _WelcomeArt(image: store.welcomeImage)),
                ),
                Positioned(
                  top: y(1150) - 36,
                  left: 0,
                  right: 0,
                  height: 72,
                  child: Center(child: _loginLogo(45)),
                ),
                Positioned(
                  top: y(1609),
                  left: 41,
                  right: 41,
                  child: _pillButton(
                    text: 'Ingresar con mi cuenta',
                    fontSize: 19.4,
                    height: 54,
                    onTap: () => Navigator.of(context).push(
                      instantRoute((_) => LoginPage(store: store)),
                    ),
                  ),
                ),
                Positioned(
                  top: y(1834),
                  left: 0,
                  right: 0,
                  child: Container(height: 1, color: const Color(0xFFD1D1D1)),
                ),
                Positioned(
                  top: y(1935) - 14,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      '¿No tenés cuenta en Mi Maqueta?',
                      style: _barlow(
                        16.3,
                        FontWeight.w500,
                        const Color(0xFF212121),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: y(2042),
                  left: 41,
                  right: 41,
                  child: _pillButton(
                    text: 'Crear una cuenta',
                    fontSize: 19.4,
                    height: 53,
                    outlined: true,
                    onTap: () => Navigator.of(context).push(
                      instantRoute((_) => SignUpPage(store: store)),
                    ),
                  ),
                ),
                Positioned(
                  top: y(1075),
                  left: 0,
                  right: 0,
                  child: const Center(
                    child: Text(
                      kFixedTitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF757575),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Ilustración propia (formas simples). Donde iría la mano hay un cuadro blanco
/// (120 x 170) que se puede cambiar por una imagen desde el menú oculto de Tina.
class _WelcomeArt extends StatelessWidget {
  final String? image;
  const _WelcomeArt({required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      height: 236,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          const Positioned.fill(child: CustomPaint(painter: _WelcomeArtPainter())),
          Positioned(
            left: 53,
            top: 67,
            width: 120,
            height: 170,
            child: Container(
              color: Colors.white,
              child: image == null
                  ? null
                  : Image.file(File(image!), fit: BoxFit.contain),
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomeArtPainter extends CustomPainter {
  const _WelcomeArtPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 230;
    canvas.scale(s, s);
    const navy = Color(0xFF1F2A5C);
    final line = Paint()
      ..color = navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    final white = Paint()..color = Colors.white;
    const green = Color(0xFF2EAE6B);

    // círculo de fondo + arcos decorativos
    const c = Offset(112, 94);
    canvas.drawCircle(c, 81, Paint()..color = const Color(0xFFAACCE8));
    final arc = Paint()
      ..color = const Color(0xFFAACCE8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: c, radius: 100), 2.6, 0.55, false, arc);
    canvas.drawArc(Rect.fromCircle(center: c, radius: 100), -0.5, 0.7, false, arc);

    // celular
    final phone = RRect.fromRectAndRadius(
        const Rect.fromLTWH(77, 28, 83, 149), const Radius.circular(10));
    canvas.drawRRect(phone, white);
    canvas.save();
    canvas.clipRRect(phone);
    canvas.drawRect(const Rect.fromLTWH(77, 28, 83, 12), Paint()..color = kLoginBlue);
    canvas.restore();
    canvas.drawRRect(phone, line);

    // credencial genérica (arriba a la izquierda)
    final card = RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 13, 61, 42), const Radius.circular(5));
    canvas.drawRRect(card, Paint()..color = const Color(0xFFF1F6FC));
    canvas.drawRRect(card, line);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(7, 21, 17, 19), const Radius.circular(3)),
        line);
    canvas.drawCircle(const Offset(15.5, 28), 3.5, line);
    canvas.drawArc(Rect.fromCenter(center: const Offset(15.5, 38), width: 11, height: 9),
        3.14, 3.14, false, line);
    canvas.drawLine(const Offset(31, 24), const Offset(54, 24), line);
    canvas.drawLine(const Offset(31, 31), const Offset(54, 31), line);
    canvas.drawLine(const Offset(31, 38), const Offset(48, 38), line);

    // hoja con tilde (arriba a la derecha)
    final doc = Path()
      ..moveTo(132, 5)
      ..lineTo(158, 5)
      ..lineTo(169, 16)
      ..lineTo(169, 50)
      ..lineTo(132, 50)
      ..close();
    canvas.drawPath(doc, white);
    canvas.drawPath(doc, line);
    canvas.drawLine(const Offset(139, 22), const Offset(160, 22), line);
    canvas.drawLine(const Offset(139, 30), const Offset(160, 30), line);
    canvas.drawCircle(const Offset(165, 52), 9, white);
    canvas.drawCircle(const Offset(165, 52), 9,
        Paint()
          ..color = green
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4);
    canvas.drawLine(const Offset(161, 52), const Offset(164, 55), Paint()
      ..color = green
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round);
    canvas.drawLine(const Offset(164, 55), const Offset(170, 48), Paint()
      ..color = green
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round);

    // campana (a la derecha) con insignia
    final bell = Path()
      ..moveTo(190, 100)
      ..cubicTo(190, 84, 214, 84, 214, 100)
      ..lineTo(214, 114)
      ..lineTo(220, 122)
      ..lineTo(184, 122)
      ..lineTo(190, 114)
      ..close();
    canvas.drawPath(bell, white);
    canvas.drawPath(bell, line);
    canvas.drawArc(Rect.fromCenter(center: const Offset(202, 124), width: 10, height: 8),
        0, 3.14, false, line);
    canvas.drawCircle(const Offset(218, 86), 9, white);
    canvas.drawCircle(const Offset(218, 86), 9,
        Paint()
          ..color = green
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4);
    final tp = TextPainter(
      text: const TextSpan(
        text: '1',
        style: TextStyle(fontSize: 11, color: green, fontWeight: FontWeight.w500),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(218 - tp.width / 2, 86 - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ───────────────────────── INGRESO ─────────────────────────

class LoginPage extends StatefulWidget {
  final AppStore store;
  const LoginPage({super.key, required this.store});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _cuil = TextEditingController();
  final _pass = TextEditingController();
  late final AnimationController _eye;
  bool _showPass = false;
  bool _tried = false;

  @override
  void initState() {
    super.initState();
    _eye = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 0, // contraseña oculta = ojo SIN tachar
    );
    _cuil.addListener(() => setState(() {}));
    _pass.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _cuil.dispose();
    _pass.dispose();
    _eye.dispose();
    super.dispose();
  }

  void _toggleEye() {
    setState(() => _showPass = !_showPass);
    if (_showPass) {
      _eye.forward(); // se ve la contraseña: ojo tachado
    } else {
      _eye.reverse(); // contraseña oculta: ojo sin tachar
    }
  }

  void _msg(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _enter() async {
    FocusScope.of(context).unfocus();
    setState(() => _tried = true);
    final cuil = _cuil.text.trim();
    if (cuil.isEmpty || _pass.text.isEmpty) return;
    final store = widget.store;
    if (!store.hasAccounts) {
      _msg('Primero tenés que crear una cuenta ("Crear cuenta").');
      return;
    }
    if (!store.verify(cuil, _pass.text)) {
      _msg('CUIL o contraseña incorrectos.');
      return;
    }
    Navigator.of(context).push(
      instantRoute((_) => LoggingInPage(store: store, cuil: cuil)),
    );
  }

  InputDecoration _deco(String hint, {Widget? suffix, String? error}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: _barlow(21, FontWeight.w400, const Color(0xFF757575)),
      errorText: error,
      errorStyle: const TextStyle(fontSize: 13, color: Color(0xFFC62828)),
      suffixIcon: suffix,
      suffixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 40),
      isDense: true,
      contentPadding: const EdgeInsets.fromLTRB(0, 14, 0, 12),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: kLoginLine, width: 1.3),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: kLoginBlue, width: 2),
      ),
      errorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFC62828), width: 1.3),
      ),
      focusedErrorBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFC62828), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final fieldStyle = _barlow(21, FontWeight.w400, const Color(0xFF212121));
    return Scaffold(
      backgroundColor: kLoginGrey,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
                  boxShadow: [
                    BoxShadow(color: Color(0x22000000), blurRadius: 3, offset: Offset(0, 1)),
                  ],
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 60,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          padding: const EdgeInsets.only(left: 16),
                          icon: const Icon(Icons.arrow_back, size: 28, color: kLoginLine),
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(height: 66, child: Center(child: _loginLogo(55))),
                    const SizedBox(height: 60),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: TextField(
                        controller: _cuil,
                        style: fieldStyle,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        maxLength: 11,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        cursorColor: kLoginBlue,
                        decoration: _deco(
                          'Ingrese su CUIL',
                          error: (_tried && _cuil.text.trim().isEmpty)
                              ? 'Completá este campo'
                              : null,
                        ).copyWith(counterText: ''),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: TextField(
                        controller: _pass,
                        style: fieldStyle,
                        obscureText: !_showPass,
                        enableSuggestions: false,
                        autocorrect: false,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _enter(),
                        cursorColor: kLoginBlue,
                        decoration: _deco(
                          'Contraseña',
                          error: (_tried && _pass.text.isEmpty)
                              ? 'Completá este campo'
                              : null,
                          suffix: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _toggleEye,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 12, left: 6),
                              child: AnimatedBuilder(
                                animation: _eye,
                                builder: (context, _) => CustomPaint(
                                  size: const Size(26, 26),
                                  painter: _EyePainter(
                                    Curves.easeInOut.transform(_eye.value),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 34),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: _pillButton(
                        text: 'Ingresar a mi cuenta',
                        fontSize: 17.2,
                        height: 46,
                        onTap: _enter,
                      ),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No disponible en la maqueta.'),
                        ),
                      ),
                      child: SizedBox(
                        height: 40,
                        child: Center(
                          child: Text(
                            'Recuperar mi contraseña',
                            style: _barlow(17.2, FontWeight.w400, const Color(0xFF333333)),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 17),
                    Container(height: 1, color: const Color(0xFFE6E6E6)),
                    const SizedBox(height: 52),
                    Text(
                      '¿No tenés cuenta en Mi Maqueta?',
                      style: _barlow(19.8, FontWeight.w500, const Color(0xFF212121)),
                    ),
                    const SizedBox(height: 25),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: _pillButton(
                        text: 'Crear cuenta',
                        fontSize: 17.1,
                        height: 45,
                        outlined: true,
                        onTap: () => Navigator.of(context).push(
                          instantRoute((_) => SignUpPage(store: widget.store)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
              _loginNotice(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ojo de la contraseña. t = 0: ojo normal (contraseña oculta); t = 1: ojo tachado (visible).
class _EyePainter extends CustomPainter {
  final double t;
  final bool outline;
  final Color color;
  const _EyePainter(this.t, {this.outline = false, this.color = kLoginLine});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final eye = Path()
      ..moveTo(w * 0.02, h * 0.5)
      ..quadraticBezierTo(w * 0.5, -h * 0.17, w * 0.98, h * 0.5)
      ..quadraticBezierTo(w * 0.5, h * 1.17, w * 0.02, h * 0.5)
      ..close();
    if (outline) {
      // Ojo identico al original (medido sobre captura ampliada, caja de 350 unidades).
      final s = w / 350;
      canvas.save();
      canvas.translate(w / 2, h / 2);
      canvas.scale(s);
      final st = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 17
        ..strokeJoin = StrokeJoin.miter
        ..strokeMiterLimit = 4;
      final p = Path()
        ..moveTo(-160, 0)
        ..lineTo(-100, -62)
        ..cubicTo(-75, -88, -40, -115.5, 0, -115.5)
        ..cubicTo(40, -115.5, 75, -88, 100, -62)
        ..lineTo(160, 0)
        ..lineTo(100, 62)
        ..cubicTo(75, 88, 40, 115.5, 0, 115.5)
        ..cubicTo(-40, 115.5, -75, 88, -100, 62)
        ..close();
      canvas.drawPath(p, st);
      canvas.drawCircle(Offset.zero, 69, st);
      if (t > 0) {
        const a = Offset(-120, -125);
        const b = Offset(135, 130);
        final end = Offset.lerp(a, b, t)!;
        canvas.drawLine(
          a,
          end,
          Paint()
            ..color = Colors.white
            ..strokeWidth = 41
            ..strokeCap = StrokeCap.butt,
        );
        canvas.drawLine(
          a,
          end,
          Paint()
            ..color = color
            ..strokeWidth = 17
            ..strokeCap = StrokeCap.butt,
        );
      }
      canvas.restore();
      return;
    } else {
      canvas.drawPath(eye, Paint()..color = color);
      canvas.drawCircle(Offset(w / 2, h / 2), h * 0.27, Paint()..color = Colors.white);
      canvas.drawCircle(Offset(w / 2, h / 2), h * 0.16, Paint()..color = color);
    }
    if (t > 0) {
      final a = Offset(w * 0.14, h * 0.08);
      final b = Offset(w * 0.86, h * 0.92);
      final end = Offset.lerp(a, b, t)!;
      canvas.drawLine(
        a,
        end,
        Paint()
          ..color = Colors.white
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round,
      );
      canvas.drawLine(
        a,
        end,
        Paint()
          ..color = color
          ..strokeWidth = 2.8
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EyePainter old) =>
      old.t != t || old.outline != outline || old.color != color;
}

// ───────────────────────── INGRESANDO... ─────────────────────────

class LoggingInPage extends StatefulWidget {
  final AppStore store;
  final String cuil;
  const LoggingInPage({super.key, required this.store, required this.cuil});

  @override
  State<LoggingInPage> createState() => _LoggingInPageState();
}

class _LoggingInPageState extends State<LoggingInPage>
    with SingleTickerProviderStateMixin {
  Timer? _timer;
  late final AnimationController _spin;

  @override
  void initState() {
    super.initState();
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
    _timer = Timer(const Duration(milliseconds: 2600), _finish);
  }

  Future<void> _finish() async {
    await widget.store.loginAs(widget.cuil);
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      instantRoute((_) => StartPage(store: widget.store)),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kLoginGrey,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 60,
              color: Colors.white,
              alignment: Alignment.centerLeft,
              child: IconButton(
                padding: const EdgeInsets.only(left: 16),
                icon: const Icon(Icons.arrow_back, size: 28, color: kLoginLine),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 160,
                  height: 160,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _spin,
                        builder: (context, _) => CustomPaint(
                          size: const Size(160, 160),
                          painter: _SpinnerPainter(_spin.value),
                        ),
                      ),
                      const Text(
                        'Ingresando...',
                        style: TextStyle(
                          fontSize: 17,
                          color: kLoginBlue,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Anillo gris con un arco azul que gira (el arco también se estira y se encoge).
class _SpinnerPainter extends CustomPainter {
  final double t; // 0..1, una vuelta
  const _SpinnerPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width / 2 - stroke / 2,
    );
    canvas.drawArc(
      rect,
      0,
      6.2832,
      false,
      Paint()
        ..color = const Color(0xFFF3F3F3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    final sweep = 1.4 + 1.0 * math.sin(t * 6.2832).abs(); // 80° a 137°
    canvas.drawArc(
      rect,
      -1.5708 + t * 6.2832 * 1.0,
      sweep,
      false,
      Paint()
        ..color = kLoginBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _SpinnerPainter old) => old.t != t;
}

// ───────────────────────── CREAR CUENTA ─────────────────────────
// Formulario simulado: no guarda ni envía ningún dato. Solo recuerda que "se creó
// la cuenta" para dejar entrar. Hay que aceptar los términos para poder crearla.

const Color _kForm333 = Color(0xFF333333);
const Color _kFormLabel = Color(0xFF707070);
const Color _kFormLine = Color(0xFFDDDDDD);
const Color _kFormLink = Color(0xFF2A259D);

/// Barra azul de arriba con el logo (y flecha para volver).
Widget _formHeader(BuildContext context) {
  return Container(
    width: double.infinity,
    color: kLoginBlue,
    padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
    child: SizedBox(
      height: 63,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              padding: const EdgeInsets.only(left: 12),
              icon: const Icon(Icons.arrow_back, size: 26, color: Colors.white),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
          ),
          _loginLogo(23.5, rest: Colors.white),
        ],
      ),
    ),
  );
}

class SignUpPage extends StatefulWidget {
  final AppStore store;
  const SignUpPage({super.key, required this.store});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  final _cuil = TextEditingController();
  final _nombre = TextEditingController();
  final _apellido = TextEditingController();
  final _mail = TextEditingController();
  final _mail2 = TextEditingController();
  final _pass = TextEditingController();
  late final AnimationController _eye;
  late final TapGestureRecognizer _linkTap;
  String? _sexo;
  String? _fecha;
  String? _pais;
  bool _showPass = false;
  bool _accepted = false;
  bool _tried = false;
  int _linkTaps = 0;
  Timer? _linkTimer;

  static const _paises = [
    'Argentina', 'Bolivia', 'Brasil', 'Chile', 'Paraguay', 'Perú', 'Uruguay', 'Otro',
  ];

  @override
  void initState() {
    super.initState();
    _eye = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 0, // contraseña oculta = ojo SIN tachar
    );
    _linkTap = TapGestureRecognizer()..onTap = _onLink;
    for (final c in [_cuil, _mail, _mail2, _pass]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _linkTimer?.cancel();
    _linkTap.dispose();
    _eye.dispose();
    for (final c in [_cuil, _nombre, _apellido, _mail, _mail2, _pass]) {
      c.dispose();
    }
    super.dispose();
  }

  /// 1 toque en "Términos y condiciones generales" abre los términos;
  /// 3 toques seguidos abren el apartado exclusivo de uso educativo y ético.
  void _onLink() {
    _linkTaps++;
    _linkTimer?.cancel();
    if (_linkTaps >= 3) {
      _linkTaps = 0;
      Navigator.of(context).push(instantRoute((_) => const _EducationalPage()));
      return;
    }
    _linkTimer = Timer(const Duration(milliseconds: 600), () {
      _linkTaps = 0;
      if (!mounted) return;
      Navigator.of(context).push(instantRoute((_) => const _TermsPage()));
    });
  }

  void _toggleEye() {
    setState(() => _showPass = !_showPass);
    if (_showPass) {
      _eye.forward();
    } else {
      _eye.reverse();
    }
  }

  Future<void> _pickDate() async {
    FocusScope.of(context).unfocus();
    final d = await showDatePicker(
      context: context,
      initialDate: DateTime(2000, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (d != null) {
      setState(() => _fecha = '${two(d.day)}/${two(d.month)}/${d.year}');
    }
  }

  // Solo CUIL, correo y contraseña son obligatorios: con ellos se ingresa después.
  String? get _errCuil => _tried && _cuil.text.trim().length != 11
      ? 'El CUIL tiene que tener 11 números.'
      : null;
  String? get _errMail => _tried && !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(_mail.text.trim())
      ? 'Ingresá un correo válido.'
      : null;
  String? get _errMail2 => _tried && _mail2.text.trim() != _mail.text.trim()
      ? 'Los correos no coinciden.'
      : null;
  String? get _errPass => _tried && _pass.text.length < 6
      ? 'La contraseña tiene que tener al menos 6 caracteres.'
      : null;

  Future<void> _create() async {
    FocusScope.of(context).unfocus();
    setState(() => _tried = true);
    if (_errCuil != null ||
        _errMail != null ||
        _errMail2 != null ||
        _errPass != null ||
        !_accepted) {
      return;
    }
    final error = await widget.store.createAccount(
      _cuil.text.trim(),
      _mail.text.trim(),
      _pass.text,
    );
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    if (error != null) {
      messenger.showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.of(context).popUntil((r) => r.isFirst);
    messenger.showSnackBar(
      const SnackBar(
        content: Text('Cuenta creada. Ya podés ingresar con tu CUIL y tu contraseña.'),
      ),
    );
  }

  // ----- piezas del formulario -----

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Text(text, style: _barlow(15, FontWeight.w500, _kFormLabel)),
      );

  BoxDecoration _boxDeco() => BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: _kFormLine, width: 1),
      );

  Widget _textField(
    TextEditingController c, {
    TextInputType? type,
    bool obscure = false,
    Widget? suffix,
    List<TextInputFormatter>? formatters,
    int? maxLength,
  }) {
    return SizedBox(
      height: 46.5,
      child: TextField(
        controller: c,
        keyboardType: type,
        obscureText: obscure,
        enableSuggestions: !obscure,
        autocorrect: false,
        inputFormatters: formatters,
        maxLength: maxLength,
        cursorColor: kLoginBlue,
        style: _barlow(17.2, FontWeight.w400, _kForm333),
        decoration: InputDecoration(
          counterText: '',
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 18.7, vertical: 12),
          suffixIcon: suffix,
          suffixIconConstraints: const BoxConstraints(minWidth: 52, minHeight: 40),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(color: _kFormLine),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(color: kLoginBlue, width: 1.6),
          ),
        ),
      ),
    );
  }

  Widget _field(String label, Widget input, {double after = 35, String? error}) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          input,
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                error,
                style: const TextStyle(fontSize: 13.5, color: Color(0xFFC62828)),
              ),
            ),
          SizedBox(height: after),
        ],
      );

  Widget _sexoSelector() {
    Widget seg(String t) {
      final on = _sexo == t;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _sexo = t),
          child: Container(
            color: on ? kLoginBlue : Colors.white,
            alignment: Alignment.center,
            child: Text(
              t,
              style: _barlow(
                14.9,
                FontWeight.w500,
                on ? Colors.white : _kFormLabel,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _kFormLine, width: 3),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: Row(
          children: [
            seg('Femenino'),
            Container(width: 6, color: _kFormLine),
            seg('Masculino'),
            Container(width: 6, color: _kFormLine),
            seg('X'),
          ],
        ),
      ),
    );
  }

  Widget _dateField() => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _pickDate,
        child: Container(
          height: 46.5,
          padding: const EdgeInsets.symmetric(horizontal: 18.7),
          alignment: Alignment.centerLeft,
          decoration: _boxDeco(),
          child: Text(
            _fecha ?? 'dd/mm/aaaa',
            style: _barlow(
              17.2,
              FontWeight.w400,
              _fecha == null ? const Color(0xFF555555) : _kForm333,
            ),
          ),
        ),
      );

  Widget _countryField() => Container(
        height: 46.5,
        padding: const EdgeInsets.only(left: 18.7, right: 14),
        decoration: _boxDeco(),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _pais,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down, color: _kForm333),
            style: _barlow(17.2, FontWeight.w400, _kForm333),
            dropdownColor: Colors.white,
            items: [
              for (final p in _paises) DropdownMenuItem(value: p, child: Text(p)),
            ],
            onChanged: (v) => setState(() => _pais = v),
          ),
        ),
      );

  Widget _passwordField() => _textField(
        _pass,
        obscure: !_showPass,
        suffix: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _toggleEye,
          child: Padding(
            padding: const EdgeInsets.only(right: 14, left: 8),
            child: AnimatedBuilder(
              animation: _eye,
              builder: (context, _) => CustomPaint(
                size: const Size(26, 26),
                painter: _EyePainter(
                  Curves.easeInOut.transform(_eye.value),
                  outline: true,
                  color: const Color(0xFF4A4A4A),
                ),
              ),
            ),
          ),
        ),
      );

  Widget _termsBox() {
    final bad = _tried && !_accepted;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(21, 24, 21, 28),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: bad ? const Color(0xFFC62828) : _kFormLine,
          width: bad ? 1.6 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Términos y condiciones',
            style: _barlow(17.2, FontWeight.w700, _kForm333),
          ),
          const SizedBox(height: 22),
          RichText(
            text: TextSpan(
              style: _barlow(17.2, FontWeight.w400, _kForm333).copyWith(height: 1.42),
              children: [
                const TextSpan(text: 'Para crear tu cuenta es necesario que aceptes los '),
                TextSpan(
                  text: 'Términos y condiciones generales',
                  recognizer: _linkTap,
                  style: const TextStyle(
                    color: _kFormLink,
                    decoration: TextDecoration.underline,
                    decorationColor: _kFormLink,
                  ),
                ),
                const TextSpan(text: ' de $kProjectName'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _accepted = !_accepted),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 17,
                  height: 17,
                  margin: const EdgeInsets.only(top: 3),
                  decoration: BoxDecoration(
                    color: _accepted ? kLoginBlue : Colors.white,
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(
                      color: _accepted ? kLoginBlue : const Color(0xFF767676),
                      width: 1.3,
                    ),
                  ),
                  child: _accepted
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : null,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Acepto términos y condiciones generales.',
                    style: _barlow(15.3, FontWeight.w400, _kFormLabel),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            '$kProjectName es una maqueta educativa. $kFixedTitle.',
            style: _barlow(14, FontWeight.w500, _kFormLabel),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _formHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 37, 16, 0),
              children: [
                Text(
                  'Creá tu cuenta',
                  style: _barlow(32, FontWeight.w700, _kForm333).copyWith(height: 1.2),
                ),
                const SizedBox(height: 27),
                Container(height: 1, color: _kFormLine),
                const SizedBox(height: 22),
                Text(
                  'Por favor completá estos datos para continuar.',
                  style: _barlow(17.3, FontWeight.w400, _kForm333),
                ),
                const SizedBox(height: 26),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Text(
                    'Si ya estás registrado, ingresá a tu cuenta.',
                    style: _barlow(17.3, FontWeight.w400, _kFormLink).copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: _kFormLink,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                _field(
                  'CUIL',
                  _textField(
                    _cuil,
                    type: TextInputType.number,
                    maxLength: 11,
                    formatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                  error: _errCuil,
                ),
                _field('Nombre', _textField(_nombre)),
                _field('Apellido', _textField(_apellido)),
                _field('Sexo (según tu documento)', _sexoSelector(), after: 33),
                _field('Fecha de Nacimiento', _dateField()),
                _field('País de Residencia', _countryField()),
                _field('Correo Electrónico',
                    _textField(_mail, type: TextInputType.emailAddress),
                    error: _errMail),
                _field('Confirmar Correo Electrónico',
                    _textField(_mail2, type: TextInputType.emailAddress),
                    error: _errMail2),
                _field('Creá una contraseña para $kProjectName', _passwordField(),
                    after: 54, error: _errPass),
                _termsBox(),
                if (_tried && !_accepted)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Tenés que aceptar los términos y condiciones para continuar.',
                      style: TextStyle(fontSize: 13.5, color: Color(0xFFC62828)),
                    ),
                  ),
                const SizedBox(height: 33),
                _pillButton(
                  text: 'Crear cuenta',
                  fontSize: 17.1,
                  height: 47.6,
                  onTap: _create,
                ),
                const SizedBox(height: 65),
                Container(height: 1, color: _kFormLine),
                const SizedBox(height: 30),
                Center(child: _loginLogo(27.5)),
                const SizedBox(height: 18),
                const Center(
                  child: Text(
                    'MAQUETA EDUCATIVA · $kFixedTitle',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF757575),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Página simple con la barra azul y texto (términos y apartado educativo).
class _DocPage extends StatelessWidget {
  final String title;
  final List<String> paragraphs;
  const _DocPage({required this.title, required this.paragraphs});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _formHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(21, 32, 21, 40),
              children: [
                Text(
                  title,
                  style: _barlow(26, FontWeight.w700, _kForm333).copyWith(height: 1.2),
                ),
                const SizedBox(height: 18),
                Container(height: 1, color: _kFormLine),
                const SizedBox(height: 20),
                for (final t in paragraphs) ...[
                  Text(
                    t,
                    style: _barlow(17.2, FontWeight.w400, _kForm333)
                        .copyWith(height: 1.42),
                  ),
                  const SizedBox(height: 16),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Términos y condiciones generales (1 toque en el enlace).
class _TermsPage extends StatelessWidget {
  const _TermsPage();

  @override
  Widget build(BuildContext context) {
    return const _DocPage(
      title: 'Términos y condiciones generales',
      paragraphs: [
        '$kProjectName es una maqueta educativa: una demostración de una aplicación '
            'desarrollada con ayuda de inteligencia artificial. $kFixedTitle.',
        'Al crear una cuenta aceptás que esta aplicación no es oficial, no está '
            'vinculada a ningún organismo y no reemplaza ningún documento ni trámite real.',
        'Tu CUIL, tu correo y tu contraseña se guardan solo en este celular, para que '
            'puedas ingresar después (la contraseña se guarda cifrada). No se envían a '
            'ningún servidor y no se verifican con ningún organismo. Te recomendamos usar '
            'datos de ejemplo y no datos reales.',
      ],
    );
  }
}

/// Apartado exclusivo (3 toques seguidos en el enlace de términos).
class _EducationalPage extends StatelessWidget {
  const _EducationalPage();

  @override
  Widget build(BuildContext context) {
    return const _DocPage(
      title: 'Uso exclusivamente educativo y ético',
      paragraphs: [
        'Esta aplicación es pura y exclusivamente para usos educativos y éticos.',
        'Fue creada como demostración académica del desarrollo de software asistido '
            'por inteligencia artificial, para ser presentada en ámbitos educativos.',
        'No es una aplicación oficial, no pertenece ni está vinculada a ningún organismo '
            'del Estado, no tiene validez legal y no utiliza datos personales reales.',
        'No debe usarse para identificarse, para simular documentos ante personas o '
            'entidades, ni para engañar o perjudicar a terceros. Cualquier uso distinto '
            'del educativo y ético queda fuera del propósito de esta maqueta.',
      ],
    );
  }
}
