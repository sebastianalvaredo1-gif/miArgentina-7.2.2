// PANTALLA: Salud
part of 'main.dart';

class HealthPage extends StatelessWidget {
  final AppStore store;
  const HealthPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Salud',
        children: [
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(38, 24, 17, 22),
                  child: Text(
                    'Cobertura de Salud',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ),
                kDivider,
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 22, 24, 22),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.health_and_safety_outlined,
                        color: kPrimary,
                        size: 54,
                      ),
                      const SizedBox(width: 22),
                      Expanded(
                        child: Text(
                          store.x('s_os').toUpperCase(),
                          style: const TextStyle(fontSize: 15.6, height: 1.15),
                        ),
                      ),
                    ],
                  ),
                ),
                kDivider,
                const SourceRow('Ministerio de Salud'),
              ],
            ),
          ),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconTitleRow(
                  icon: Icon(Icons.note_add_outlined, color: kPrimary, size: 42),
                  title: 'Recetas electrónicas',
                ),
                kDivider,
                const Padding(
                  padding: EdgeInsets.fromLTRB(34, 24, 30, 0),
                  child: Text(
                    'Consultá la información de las órdenes y/o recetas que te '
                    'prescribieron en los últimos 60 días.',
                    style: TextStyle(fontSize: 16, height: 1.25),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(34, 36, 34, 28),
                  child: PillButton(
                    'Ver recetas',
                    onTap: () => Navigator.of(context).push(
                      instantRoute((_) => RecipesPage(store: store)),
                    ),
                  ),
                ),
                kDivider,
                const SourceRow('Repositorios registrados en el ReNaPDiS'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────── Salud → Recetas electrónicas ─────────────────────

class RecipesPage extends StatelessWidget {
  final AppStore store;
  const RecipesPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    const base = TextStyle(
      fontFamily: kBarlow,
      fontSize: 17.1,
      height: 1.2,
      color: Color(0xFF212121),
    );
    return SubPage(
      store: store,
      title: 'Recetas electrónicas',
      children: [
        InfoCard(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              const SizedBox(height: 28.6),
              const SizedBox(
                width: 79,
                height: 84,
                child: CustomPaint(painter: _RecipePainter()),
              ),
              const SizedBox(height: 30),
              const Text(
                'No tenés recetas',
                style: TextStyle(
                  fontFamily: kBarlow,
                  fontSize: 22.9,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                ),
              ),
              const SizedBox(height: 17.5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: base,
                    children: [
                      TextSpan(
                        text: 'Se muestran las órdenes y/o recetas que te '
                            'prescribieron ',
                      ),
                      TextSpan(
                        text: 'en los últimos 60 días.',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: '!'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 21),
              kDivider,
              Padding(
                padding: const EdgeInsets.fromLTRB(25.5, 24, 16, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Datos suministrados por',
                        style: TextStyle(
                          fontFamily: kBarlow,
                          fontSize: 16.1,
                          height: 1.32,
                          color: Color(0xFF222222),
                        ),
                      ),
                      Text(
                        'Repositorios registrados en el ReNaPDiS',
                        style: TextStyle(
                          fontFamily: kBarlow,
                          fontSize: 16,
                          height: 1.32,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6FA8DC),
                        ),
                      ),
                    ],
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

/// Hoja con líneas y cruz médica (dibujo propio, medido en 207x220 px).
class _RecipePainter extends CustomPainter {
  const _RecipePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 207, size.height / 220);
    final p = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final doc = Path()
      ..moveTo(91, 215)
      ..lineTo(34, 215)
      ..quadraticBezierTo(5, 215, 5, 185)
      ..lineTo(5, 35)
      ..quadraticBezierTo(5, 5, 34, 5)
      ..lineTo(149, 5)
      ..quadraticBezierTo(176, 5, 176, 32)
      ..lineTo(176, 80);
    canvas.drawPath(doc, p);
    canvas.drawLine(const Offset(48, 58), const Offset(134, 58), p);
    canvas.drawLine(const Offset(48, 97), const Offset(134, 97), p);
    canvas.drawLine(const Offset(48, 135), const Offset(92, 135), p);
    final cross = Path()
      ..moveTo(141, 133)
      ..lineTo(181, 133)
      ..lineTo(181, 154)
      ..lineTo(202, 154)
      ..lineTo(202, 194)
      ..lineTo(181, 194)
      ..lineTo(181, 215)
      ..lineTo(141, 215)
      ..lineTo(141, 194)
      ..lineTo(120, 194)
      ..lineTo(120, 154)
      ..lineTo(141, 154)
      ..close();
    canvas.drawPath(cross, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
