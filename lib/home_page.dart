// PANTALLA: DNI (credencial frente/dorso)
part of 'main.dart';

class HomePage extends StatefulWidget {
  final AppStore store;
  const HomePage({super.key, required this.store});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flip;
  bool _showBack = false;
  late String _lastUpdate;
  @override
  void initState() {
    super.initState();
    _lastUpdate = formatNow(DateTime.now());
    _flip = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
  }

  @override
  void dispose() {
    _flip.dispose();
    super.dispose();
  }

  /// Gira la credencial: de frente a dorso y de dorso a frente.
  void _toggleFlip() {
    setState(() => _showBack = !_showBack);
    if (_showBack) {
      _flip.forward();
    } else {
      _flip.reverse();
    }
  }

  Widget _flipCard(AppStore store) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _toggleFlip,
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 80) return;
        // deslizar hacia la izquierda muestra el dorso; hacia la derecha, el frente
        if ((v < 0) != _showBack) _toggleFlip();
      },
      child: AnimatedBuilder(
        animation: _flip,
        builder: (context, _) {
          final t = Curves.easeInOut.transform(_flip.value);
          final angle = t * math.pi;
          final back = angle > math.pi / 2;
          final m = Matrix4.identity()
            ..setEntry(3, 2, 0.0013)
            ..rotateY(angle);
          return Transform(
            alignment: Alignment.center,
            transform: m,
            child: back
                ? Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(math.pi),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Credential(path: store.backPath, base: Colors.white),
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.all(2),
                    child: Credential(path: store.frontPath, base: Colors.black),
                  ),
          );
        },
      ),
    );
  }

  void _refresh() => setState(() => _lastUpdate = formatNow(DateTime.now()));

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final store = widget.store;
        return Scaffold(
          appBar: AppBar(
            backgroundColor: kPrimary,
            foregroundColor: Colors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).maybePop(),
            ),
            titleSpacing: 0,
            title: Text(
              kTitleDni,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: _refresh,
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Card(
              color: Colors.white,
              elevation: 3,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 14),
                    child: Text(
                      store.displayName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: AspectRatio(
                      aspectRatio: 1.6,
                      child: _flipCard(store),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 0; i < 2; i++)
                        Container(
                          width: 11,
                          height: 11,
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == (_showBack ? 1 : 0) ? kPrimary : Colors.grey,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Última actualización $_lastUpdate',
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Divider(height: 1),
                  IntrinsicHeight(
                    child: Row(
                      children: [
                        _ActionButton(
                          icon: Icons.visibility_outlined,
                          label: 'Ver detalle',
                          onTap: () => Navigator.of(context).push(
                            instantRoute((_) => DetailPage(store: store)),
                          ),
                        ),
                        const VerticalDivider(width: 1),
                        _ActionButton(
                          icon: Icons.close,
                          label: 'Desactivar DNI',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: const ExpansionTile(
                      leading: Icon(Icons.qr_code_2, color: kPrimary, size: 30),
                      title: Text(
                        'Verifica código QR',
                        style: TextStyle(
                          fontSize: 16.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      childrenPadding: EdgeInsets.fromLTRB(18, 0, 18, 16),
                      expandedAlignment: Alignment.centerLeft,
                      children: [
                        Text(
                          'Código QR no disponible en este momento, los servidores están en mantenimiento',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: MaquetaBottomBar(store: store),
        );
      },
    );
  }
}
