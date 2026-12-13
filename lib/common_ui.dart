// Piezas compartidas por las pantallas nuevas (barra superior, tarjetas, botones)
part of 'main.dart';

const kGreyText = Color(0xFF555555);
const kPageGrey = Color(0xFFF0F0F0);

/// Pantalla interna con flecha atrás, título y barra inferior.
class SubPage extends StatelessWidget {
  final AppStore store;
  final String title;
  final List<Widget> children;
  final bool refresh;
  final Color background;
  const SubPage({
    super.key,
    required this.store,
    required this.title,
    required this.children,
    this.refresh = false,
    this.background = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: background,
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
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: [
            if (refresh)
              const Padding(
                padding: EdgeInsets.only(right: 14),
                child: Icon(Icons.refresh, size: 30),
              ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(17, 17, 17, 24),
          children: children,
        ),
        bottomNavigationBar: MaquetaBottomBar(store: store),
      ),
    );
  }
}

/// Barra superior de marca (menú, miMaqueta, foto) para Novedades y Teléfonos.
class BrandBar extends StatelessWidget {
  final AppStore store;
  const BrandBar({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      color: kPrimary,
      padding: EdgeInsets.fromLTRB(17, top + 9, 17, 12),
      child: SizedBox(
        height: 38,
        child: Row(
          children: [
            SizedBox(
              width: 25,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 3; i++) ...[
                    if (i > 0) const SizedBox(height: 8),
                    Container(height: 1.6, color: Colors.white),
                  ],
                ],
              ),
            ),
            Expanded(
              child: Center(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: kLogoFont,
                      fontFamilyFallback: const ['Roboto'],
                      fontVariations: const [FontVariation('wght', 600)],
                      fontSize: 28.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.1,
                    ),
                    children: [
                      TextSpan(
                        text: 'mi',
                        style: TextStyle(
                          color: Color(0xFF7FAFE6),
                          fontWeight: FontWeight.w500,
                          fontVariations: [FontVariation('wght', 500)],
                        ),
                      ),
                      TextSpan(text: 'Argentina'),
                    ],
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                instantRoute((_) => ProfilePage(store: store)),
              ),
              child: _ProfileAvatar(photo: store.detailPhoto),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pantalla con la barra de marca arriba (Novedades, Teléfonos).
class BrandPage extends StatelessWidget {
  final AppStore store;
  final int tab;
  final List<Widget> children;
  const BrandPage({
    super.key,
    required this.store,
    required this.tab,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            BrandBar(store: store),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(17, 17, 17, 24),
                children: children,
              ),
            ),
          ],
        ),
        bottomNavigationBar: MaquetaBottomBar(store: store, current: tab),
      ),
    );
  }
}

/// Tarjeta blanca con sombra suave.
class InfoCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  const InfoCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.margin = const EdgeInsets.only(bottom: 20),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEAEAEA)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: child,
      ),
    );
  }
}

const kDivider = Divider(height: 1, thickness: 1.2, color: Color(0xFFDADADA));

/// Botón redondeado azul (relleno) o con borde.
class PillButton extends StatelessWidget {
  final String text;
  final bool outlined;
  final VoidCallback? onTap;
  const PillButton(this.text, {super.key, this.outlined = false, this.onTap});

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
              color: outlined ? kPrimary : Colors.white,
              fontSize: 19.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

/// "Datos suministrados por X".
class SourceRow extends StatelessWidget {
  final String source;
  const SourceRow(this.source, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Datos suministrados por',
            style: TextStyle(fontSize: 15.6, color: Color(0xFF222222)),
          ),
          const SizedBox(height: 2),
          Text(
            source,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF6FA8DC),
            ),
          ),
        ],
      ),
    );
  }
}

/// Fila de tarjeta con ícono, línea vertical y título en negrita.
class IconTitleRow extends StatelessWidget {
  final Widget icon;
  final String title;
  final Widget? trailing;
  const IconTitleRow({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(26, 16, 18, 16),
      child: IntrinsicHeight(
        child: Row(
          children: [
            SizedBox(width: 42, child: Center(child: icon)),
            const SizedBox(width: 24),
            Container(width: 1.2, color: const Color(0xFFCCCCCC)),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 19.7,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

/// Maletín dibujado a mano (pantalla Trabajo).
class _BriefcasePainter extends CustomPainter {
  const _BriefcasePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 136, size.height / 132);
    final s = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(3, 22, 130, 105),
        const Radius.circular(14),
      ),
      s,
    );
    final handle = Path()
      ..moveTo(36, 22)
      ..lineTo(36, 12)
      ..quadraticBezierTo(36, 3, 45, 3)
      ..lineTo(91, 3)
      ..quadraticBezierTo(100, 3, 100, 12)
      ..lineTo(100, 22);
    canvas.drawPath(handle, s);
    final flap = Path()
      ..moveTo(3, 62)
      ..quadraticBezierTo(68, 100, 133, 62);
    canvas.drawPath(flap, s);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(54, 72, 28, 30),
        const Radius.circular(8),
      ),
      s,
    );
    canvas.drawLine(const Offset(68, 80), const Offset(68, 90), s);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Ilustración del aviso de Vehículos: nube, cartel con auto y signo de alerta.
class _CarNoticePainter extends CustomPainter {
  const _CarNoticePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 90, size.height / 78);
    canvas.drawOval(
      const Rect.fromLTWH(2, 20, 86, 54),
      Paint()..color = const Color(0xFFBBD3EA),
    );
    final navy = Paint()
      ..color = const Color(0xFF2A2F6B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final card = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8, 22, 68, 46),
      const Radius.circular(5),
    );
    canvas.drawRRect(card, Paint()..color = Colors.white);
    canvas.drawRRect(card, navy);
    final car = Path()
      ..moveTo(20, 56)
      ..lineTo(20, 47)
      ..quadraticBezierTo(20, 42, 26, 41)
      ..lineTo(33, 34)
      ..lineTo(53, 34)
      ..quadraticBezierTo(60, 36, 62, 44)
      ..quadraticBezierTo(65, 46, 65, 52)
      ..lineTo(65, 56);
    canvas.drawPath(car, navy);
    final wheel = Paint()
      ..color = kPrimary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;
    canvas.drawCircle(const Offset(30, 57), 5, wheel);
    canvas.drawCircle(const Offset(55, 57), 5, wheel);
    final bubble = Path()
      ..addOval(const Rect.fromLTWH(10, 2, 24, 24))
      ..moveTo(18, 24)
      ..lineTo(18, 32)
      ..lineTo(25, 25);
    canvas.drawPath(bubble, Paint()..color = Colors.white);
    canvas.drawOval(const Rect.fromLTWH(10, 2, 24, 24), navy);
    canvas.drawLine(const Offset(22, 8), const Offset(22, 16), navy);
    canvas.drawCircle(const Offset(22, 20), 1.1, navy);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
