// Íconos de los 8 botones del Inicio (dibujados a mano, medidos de la app original)
part of 'main.dart';

/// Ícono de un botón del Inicio. Tamaño y trazo iguales al original.
class _TileIcon extends StatelessWidget {
  final String kind;
  const _TileIcon(this.kind);

  /// Tamaño del dibujo original en píxeles de captura (1080 px de ancho).
  static const _sizes = <String, Size>{
    'doc': Size(98, 74),
    'car': Size(97, 66),
    'work': Size(101, 95),
    'heart': Size(95, 85),
    'cash': Size(102, 80),
    'file': Size(81, 98),
    'ticket': Size(64, 100),
    'people': Size(98, 81),
  };

  @override
  Widget build(BuildContext context) {
    final s = _sizes[kind]!;
    return SizedBox(
      width: s.width / 2.625,
      height: s.height / 2.625,
      child: CustomPaint(painter: _TileIconPainter(kind)),
    );
  }
}

class _TileIconPainter extends CustomPainter {
  final String kind;
  const _TileIconPainter(this.kind);

  @override
  void paint(Canvas canvas, Size size) {
    final d = _TileIcon._sizes[kind]!;
    canvas.scale(size.width / d.width, size.height / d.height);
    final p = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = kind == 'heart' ? 5.2 : 4.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    void line(double x1, double y1, double x2, double y2) =>
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), p);

    switch (kind) {
      case 'doc':
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(2.3, 2.3, 93.4, 69.4),
            const Radius.circular(9),
          ),
          p,
        );
        canvas.drawCircle(const Offset(28.5, 30), 7.6, p);
        canvas.drawPath(
          Path()
            ..moveTo(16, 51)
            ..cubicTo(16, 44, 21, 39.5, 28.5, 39.5)
            ..cubicTo(36, 39.5, 41, 44, 41, 51),
          p,
        );
        line(51, 28.5, 84, 28.5);
        line(51, 44, 70, 44);
        break;
      case 'car':
        canvas.drawPath(
          Path()
            ..moveTo(2.3, 51)
            ..lineTo(2.3, 35)
            ..cubicTo(2.3, 28, 9, 24, 19, 20)
            ..lineTo(42, 4.5)
            ..quadraticBezierTo(46, 2.3, 52, 2.3)
            ..lineTo(88, 2.3)
            ..quadraticBezierTo(95, 2.3, 95, 9)
            ..lineTo(95, 51),
          p,
        );
        line(2.3, 51, 11, 51);
        line(33, 51, 62, 51);
        line(84.5, 51, 95, 51);
        canvas.drawCircle(const Offset(21.8, 53.5), 10.4, p);
        canvas.drawCircle(const Offset(73.5, 52.5), 10.4, p);
        break;
      case 'work':
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(2.3, 19.5, 96.4, 73.2),
            const Radius.circular(7),
          ),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(25, 19.5)
            ..lineTo(25, 10)
            ..quadraticBezierTo(25, 2.3, 33, 2.3)
            ..lineTo(67, 2.3)
            ..quadraticBezierTo(75, 2.3, 75, 10)
            ..lineTo(75, 19.5),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(2.3, 40)
            ..quadraticBezierTo(50.5, 74, 98.7, 40),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(41, 48)
            ..lineTo(41, 63)
            ..quadraticBezierTo(41, 70, 50.5, 70)
            ..quadraticBezierTo(60, 70, 60, 63)
            ..lineTo(60, 48),
          p,
        );
        break;
      case 'heart':
        canvas.drawPath(
          Path()
            ..moveTo(47.5, 14)
            ..cubicTo(47.5, 14, 41, 2.6, 26, 2.6)
            ..cubicTo(11, 2.6, 2.6, 12, 2.6, 27)
            ..cubicTo(2.6, 48, 30, 68, 47.5, 82)
            ..cubicTo(65, 68, 92.4, 48, 92.4, 27)
            ..cubicTo(92.4, 12, 84, 2.6, 69, 2.6)
            ..cubicTo(54, 2.6, 47.5, 14, 47.5, 14)
            ..close(),
          p,
        );
        break;
      case 'cash':
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(2.3, 2.3, 97.4, 75.4),
            const Radius.circular(8),
          ),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(60, 30)
            ..cubicTo(60, 24, 55, 24, 51, 24)
            ..cubicTo(46, 24, 42, 27, 42, 32)
            ..cubicTo(42, 38, 47, 39, 51, 40)
            ..cubicTo(56, 41, 61, 43, 61, 49)
            ..cubicTo(61, 54, 56, 57, 51, 57)
            ..cubicTo(46, 57, 41, 55, 40, 49),
          p,
        );
        line(51, 15, 51, 66);
        break;
      case 'file':
        canvas.drawPath(
          Path()
            ..moveTo(14, 2.3)
            ..lineTo(53.5, 2.3)
            ..lineTo(78.7, 26.5)
            ..lineTo(78.7, 84)
            ..quadraticBezierTo(78.7, 95.7, 66.5, 95.7)
            ..lineTo(14, 95.7)
            ..quadraticBezierTo(2.3, 95.7, 2.3, 84)
            ..lineTo(2.3, 14)
            ..quadraticBezierTo(2.3, 2.3, 14, 2.3)
            ..close(),
          p,
        );
        canvas.drawPath(
          Path()
            ..moveTo(53.5, 2.3)
            ..lineTo(53.5, 26.5)
            ..lineTo(78.7, 26.5),
          p,
        );
        line(18.5, 38.5, 37.5, 38.5);
        line(18.5, 56, 62.5, 56);
        line(18.5, 72, 62.5, 72);
        break;
      case 'ticket':
        canvas.drawPath(
          Path()
            ..moveTo(2.3, 2.3)
            ..lineTo(8, 2.3)
            ..quadraticBezierTo(12, 2.3, 14, 8)
            ..quadraticBezierTo(20, 23, 32, 23)
            ..quadraticBezierTo(44, 23, 50, 8)
            ..quadraticBezierTo(52, 2.3, 56, 2.3)
            ..lineTo(61.7, 2.3)
            ..lineTo(61.7, 75)
            ..quadraticBezierTo(56, 76, 52, 84)
            ..quadraticBezierTo(47, 97, 32, 97)
            ..quadraticBezierTo(17, 97, 12, 84)
            ..quadraticBezierTo(8, 76, 2.3, 75)
            ..close(),
          p,
        );
        final tp = TextPainter(
          text: const TextSpan(
            text: '01',
            style: TextStyle(
              fontFamily: kFont,
              fontSize: 33,
              fontWeight: FontWeight.w500,
              color: kPrimary,
              height: 1,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(32 - tp.width / 2, 50 - tp.height / 2));
        break;
      case 'people':
        canvas.drawCircle(const Offset(22.5, 43), 14.2, p);
        canvas.drawPath(
          Path()
            ..moveTo(2.3, 78)
            ..cubicTo(2.3, 66, 11, 60, 23.5, 60)
            ..cubicTo(36, 60, 44.7, 66, 44.7, 78),
          p,
        );
        canvas.drawCircle(const Offset(75, 17), 14.2, p);
        canvas.drawPath(
          Path()
            ..moveTo(54, 53)
            ..cubicTo(57, 43, 65, 37, 75, 37)
            ..cubicTo(86, 37, 95, 44, 95.7, 58),
          p,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _TileIconPainter old) => old.kind != kind;
}
