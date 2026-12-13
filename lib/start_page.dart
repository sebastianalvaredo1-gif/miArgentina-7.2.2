// PANTALLA: Inicio (miMaqueta)
part of 'main.dart';

/// Pantalla de inicio de la maqueta (miMaqueta).
class StartPage extends StatelessWidget {
  final AppStore store;
  const StartPage({super.key, required this.store});

  Widget _tile(Widget icon, String label, {VoidCallback? onTap}) {
    return Expanded(
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: onTap,
            child: Column(
              children: [
                const SizedBox(height: 17),
                SizedBox(height: 38, child: Center(child: icon)),
                const SizedBox(height: 11),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tilesRow(List<Widget> tiles) {
    final children = <Widget>[];
    for (var i = 0; i < tiles.length; i++) {
      if (i > 0) children.add(const SizedBox(width: 10));
      children.add(tiles[i]);
    }
    return Padding(
      padding: const EdgeInsets.only(left: 17, right: 27),
      child: Row(children: children),
    );
  }

  Widget _turnCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        height: 105,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(11),
          boxShadow: const [
            BoxShadow(
              color: Color(0x2E000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 27),
            const SizedBox(
              width: 43,
              height: 71,
              child: CustomPaint(painter: _TicketIconPainter()),
            ),
            const SizedBox(width: 29),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'No tenés turnos programados',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 19, height: 1.2),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 126,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: kPrimary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Text(
                      'Sacá turno',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }

  Widget _greenCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Container(
        height: 116,
        decoration: BoxDecoration(
          color: const Color(0xFFCBE9DB),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            const SizedBox(width: 32),
            const Expanded(
              child: Text(
                '¡Todas tus credenciales están al día!',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.25,
                  color: Color(0xFF1A1A1A),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const SizedBox(
              width: 56,
              height: 52,
              child: CustomPaint(painter: _CredCheckIconPainter()),
            ),
            const SizedBox(width: 40),
          ],
        ),
      ),
    );
  }

  Widget _holidayCard(double width) {
    return Container(
      width: width,
      height: 140,
      margin: const EdgeInsets.only(right: 17),
      decoration: BoxDecoration(
        color: const Color(0xFFAECCE8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const SizedBox(width: 18),
          const Icon(Icons.edit_calendar_outlined, size: 70, color: kPrimary),
          const SizedBox(width: 22),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Próximo feriado',
                  style: TextStyle(fontSize: 16, height: 1.35),
                ),
                Text(
                  '25 de diciembre',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                Text(
                  '25 de diciembre. Navidad.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final mq = MediaQuery.of(context);
        final top = mq.padding.top;
        final cardW = mq.size.width - 63;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Stack(
                children: [
                  Container(height: top + 124, color: kPrimary),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: top + 9),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 17),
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
                                        Container(
                                          height: 1.6,
                                          color: Colors.white,
                                        ),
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
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 26,
                          child: Center(
                            child: Text(
                              '¡Hola, ${store.displayName}!',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Roboto',
                                color: Colors.white,
                                fontSize: 17.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        _turnCard(),
                        const SizedBox(height: 22),
                        _greenCard(),
                        const SizedBox(height: 26),
                        const Padding(
                          padding: EdgeInsets.only(left: 17),
                          child: Text(
                            '¿Qué necesitás hoy?',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        _tilesRow([
                          _tile(
                            const _TileIcon('doc'),
                            'Documentos',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => DocumentsPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('car'),
                            'Vehículos',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => VehiclesPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('work'),
                            'Trabajo',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => WorkPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('heart'),
                            'Salud',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => HealthPage(store: store)),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 17),
                        _tilesRow([
                          _tile(
                            const _TileIcon('cash'),
                            'Cobros',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => PaymentsPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('file'),
                            'Trámites',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => ProceduresPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('ticket'),
                            'Turnos',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => AppointmentsPage(store: store)),
                            ),
                          ),
                          _tile(
                            const _TileIcon('people'),
                            'Hijos',
                            onTap: () => Navigator.of(context).push(
                              instantRoute((_) => ChildrenPage(store: store)),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 42),
                        SizedBox(
                          height: 140,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.only(left: 17),
                            children: [
                              _holidayCard(cardW),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: MaquetaBottomBar(store: store),
          ),
        );
      },
    );
  }
}
