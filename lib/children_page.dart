// PANTALLA: Hijos
part of 'main.dart';

class ChildrenPage extends StatelessWidget {
  final AppStore store;
  const ChildrenPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Hijos',
      children: [
        InfoCard(
          padding: const EdgeInsets.fromLTRB(17, 26, 17, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Asociá a tus hijos menores en tu perfil para acceder a sus '
                  'documentos.',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Recordá que solo vas a poder asociar a tus hijos menores de '
                  '18 años que estén registrados en Renaper.',
                  style: TextStyle(fontSize: 16, height: 1.25),
                ),
              ),
              const SizedBox(height: 26),
              PillButton(
                'Asociar un hijo/a',
                outlined: true,
                onTap: () => Navigator.of(context).push(
                  instantRoute((_) => ChildAssociatePage(store: store)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ───────────────────── ASOCIAR HIJO: formulario y resultado ─────────────────────

/// Botón redondeado con la tipografía de estas pantallas.
class _BarlowPill extends StatelessWidget {
  final String text;
  final bool outlined;
  final VoidCallback onTap;
  const _BarlowPill(this.text, {this.outlined = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: outlined ? Colors.white : kPrimary,
      shape: StadiumBorder(
        side: outlined
            ? const BorderSide(color: kPrimary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Container(
          height: 54,
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontFamily: kBarlow,
              color: outlined ? kPrimary : Colors.white,
              fontSize: 19.4,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class ChildAssociatePage extends StatefulWidget {
  final AppStore store;
  const ChildAssociatePage({super.key, required this.store});

  @override
  State<ChildAssociatePage> createState() => _ChildAssociatePageState();
}

class _ChildAssociatePageState extends State<ChildAssociatePage> {
  final _dni = TextEditingController();

  @override
  void dispose() {
    _dni.dispose();
    super.dispose();
  }

  void _save() {
    if (_dni.text.length != 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresá los 8 dígitos del DNI.')),
      );
      return;
    }
    Navigator.of(context).push(
      instantRoute((_) => ChildErrorPage(store: widget.store)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: widget.store,
      title: 'Asociar datos de mis hijos',
      children: [
        InfoCard(
          margin: const EdgeInsets.fromLTRB(5, 5, 5, 0),
          padding: const EdgeInsets.fromLTRB(25, 28, 25, 31),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ingresá los datos del menor que querés asociar',
                style: TextStyle(
                  fontFamily: kBarlow,
                  fontSize: 18.3,
                  height: 1.21,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF212121),
                ),
              ),
              const SizedBox(height: 28),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TextField(
                  controller: _dni,
                  keyboardType: TextInputType.number,
                  maxLength: 8,
                  cursorColor: kPrimary,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    fontSize: 21.2,
                    color: Color(0xFF212121),
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Número de DNI',
                    hintStyle: TextStyle(
                      fontSize: 21.2,
                      color: Color(0xFF757575),
                    ),
                    isDense: true,
                    counterText: '',
                    contentPadding: EdgeInsets.fromLTRB(0, 12, 0, 10),
                    enabledBorder: UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color(0xFF6B737E), width: 1.5),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: kPrimary, width: 2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 38),
              _BarlowPill('Guardar datos', onTap: _save),
            ],
          ),
        ),
      ],
    );
  }
}

class ChildErrorPage extends StatelessWidget {
  final AppStore store;
  const ChildErrorPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Asociar datos del menor',
      children: [
        InfoCard(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              const SizedBox(height: 36),
              const SizedBox(
                width: 94,
                height: 105,
                child: CustomPaint(painter: _ChildWarnPainter()),
              ),
              const SizedBox(height: 35),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'No pudimos comprobar tu relación en Renaper. Verificá los '
                  'datos ingresados e intentá de nuevo.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: kBarlow,
                    fontSize: 23,
                    height: 1.19,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF212121),
                  ),
                ),
              ),
              const SizedBox(height: 37),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: _BarlowPill(
                  'Intentar de nuevo',
                  onTap: () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: _BarlowPill(
                  'Volver al inicio',
                  outlined: true,
                  onTap: () =>
                      Navigator.of(context).popUntil((r) => r.isFirst),
                ),
              ),
              const SizedBox(height: 42),
            ],
          ),
        ),
      ],
    );
  }
}

/// Persona azul con círculo rojo de advertencia (dibujo propio, medido en 247x275 px).
class _ChildWarnPainter extends CustomPainter {
  const _ChildWarnPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 247, size.height / 275);
    final blue = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7.5
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(const Offset(90, 70), 66.5, blue);
    final body = Path()
      ..addArc(
        Rect.fromCircle(center: const Offset(90, 222), radius: 85),
        math.pi,
        math.pi * 0.75,
      );
    canvas.drawPath(body, blue);
    const red = Color(0xFFE0402F);
    canvas.drawCircle(const Offset(190, 218), 61, Paint()..color = Colors.white);
    canvas.drawCircle(
      const Offset(190, 218),
      53,
      Paint()
        ..color = red
        ..style = PaintingStyle.stroke
        ..strokeWidth = 8,
    );
    canvas.drawLine(
      const Offset(190, 192),
      const Offset(190, 223),
      Paint()
        ..color = red
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(190, 244), 6.5, Paint()..color = red);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
