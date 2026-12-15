// PANTALLAS: Bienvenida, Ingreso (CUIL y contraseña), "Ingresando..." y Crear cuenta
// Es una SIMULACIÓN: no verifica nada, no guarda ni envía el CUIL ni la contraseña.
part of 'main.dart';

const Color kLoginBlue = Color(0xFF372FC2);
const Color kLoginMi = Color(0xFF73A8DC);
const Color kLoginGrey = Color(0xFFF0F0F0);
const Color kLoginLine = Color(0xFF6B737E);
const String kBarlow = 'Barlow';

TextStyle _barlow(double size, FontWeight weight, Color color) => TextStyle(
      fontFamily: kBarlow,
      fontFamilyFallback: const ['Roboto'],
      fontSize: size,
      fontWeight: weight,
      color: color,
    );

/// Logo "miMaqueta" (misma letra y colores que el de Inicio, en otro tamaño).
Widget _loginLogo(double size) {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      style: TextStyle(
        fontFamily: kLogoFont,
        fontFamilyFallback: const ['Roboto'],
        fontVariations: const [FontVariation('wght', 600)],
        fontSize: size,
        fontWeight: FontWeight.w700,
        color: kLoginBlue,
        height: 1.1,
      ),
      children: const [
        TextSpan(
          text: 'mi',
          style: TextStyle(
            color: kLoginMi,
            fontWeight: FontWeight.w500,
            fontVariations: [FontVariation('wght', 500)],
          ),
        ),
        TextSpan(text: 'Maqueta'),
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
      '$kFixedTitle\nMaqueta educativa: no ingreses datos reales. '
      'Cualquier dato sirve y no se guarda ni se envía.',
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
      value: 1, // contraseña oculta = ojo tachado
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
      _eye.reverse(); // se ve la contraseña: ojo sin tachar
    } else {
      _eye.forward(); // contraseña oculta: ojo tachado
    }
  }

  void _enter() {
    FocusScope.of(context).unfocus();
    setState(() => _tried = true);
    if (_cuil.text.trim().isEmpty || _pass.text.isEmpty) return;
    Navigator.of(context).push(
      instantRoute((_) => LoggingInPage(store: widget.store)),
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

/// Ojo de la contraseña. t = 0: ojo normal (contraseña visible); t = 1: ojo tachado (oculta).
class _EyePainter extends CustomPainter {
  final double t;
  const _EyePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final eye = Path()
      ..moveTo(w * 0.02, h * 0.5)
      ..quadraticBezierTo(w * 0.5, -h * 0.17, w * 0.98, h * 0.5)
      ..quadraticBezierTo(w * 0.5, h * 1.17, w * 0.02, h * 0.5)
      ..close();
    canvas.drawPath(eye, Paint()..color = kLoginLine);
    canvas.drawCircle(Offset(w / 2, h / 2), h * 0.27, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(w / 2, h / 2), h * 0.16, Paint()..color = kLoginLine);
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
          ..color = kLoginLine
          ..strokeWidth = 2.8
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _EyePainter old) => old.t != t;
}

// ───────────────────────── INGRESANDO... ─────────────────────────

class LoggingInPage extends StatefulWidget {
  final AppStore store;
  const LoggingInPage({super.key, required this.store});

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
    await widget.store.setLoggedIn(true);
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

// ───────────────────────── CREAR CUENTA (simulado) ─────────────────────────

class SignUpPage extends StatefulWidget {
  final AppStore store;
  const SignUpPage({super.key, required this.store});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bar;

  @override
  void initState() {
    super.initState();
    _bar = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _bar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 60,
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: const EdgeInsets.only(left: 16),
                  icon: const Icon(Icons.arrow_back, size: 28, color: Color(0xFF8E8E8E)),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
            // Barra de carga: un tramo oscuro que se desliza sobre el fondo lila.
            SizedBox(
              height: 4,
              child: LayoutBuilder(
                builder: (context, c) => AnimatedBuilder(
                  animation: _bar,
                  builder: (context, _) {
                    final seg = c.maxWidth * 0.215;
                    final x = -seg + (c.maxWidth + seg) * _bar.value;
                    return ClipRect(
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Container(color: const Color(0xFFCBC9F0)),
                          ),
                          Positioned(
                            left: x,
                            width: seg,
                            top: 0,
                            bottom: 0,
                            child: Container(color: kLoginBlue),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    '$kFixedTitle\n\nEl registro no está disponible en la maqueta.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF616161),
                    ),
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
