// PANTALLA: Menú lateral (☰) con "Cerrar sesión" y "Volver al inicio"
part of 'main.dart';

/// Abre el menú con una animación que entra desde la izquierda.
void openMenu(BuildContext context, AppStore store) {
  Navigator.of(context).push(
    PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 230),
      reverseTransitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (_, __, ___) => MenuPage(store: store),
      transitionsBuilder: (_, animation, __, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(-1, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
        child: child,
      ),
    ),
  );
}

/// Las tres rayas del encabezado: tocarlas abre el menú.
class _Burger extends StatelessWidget {
  final AppStore store;
  const _Burger({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => openMenu(context, store),
      child: SizedBox(
        width: 25,
        height: 38,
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
    );
  }
}

class MenuPage extends StatelessWidget {
  final AppStore store;
  const MenuPage({super.key, required this.store});

  static const Color _iconGrey = Color(0xFF6B737E);

  Widget _item(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            SizedBox(
              width: 82,
              child: Icon(icon, size: 28, color: _iconGrey),
            ),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 19.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miItem(BuildContext context, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            SizedBox(
              width: 82,
              child: Center(
                child: Text(
                  'mi',
                  style: TextStyle(
                    fontFamily: kLogoFont,
                    fontFamilyFallback: const ['Roboto'],
                    fontSize: 30,
                    color: _iconGrey,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 19.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF212121),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Container(
        height: 1,
        margin: const EdgeInsets.symmetric(horizontal: 33, vertical: 6),
        color: const Color(0xFFDADADA),
      );

  void _stub(BuildContext context, String title) {
    Navigator.of(context).push(
      instantRoute(
        (_) => SubPage(
          store: store,
          title: title,
          children: const [
            Padding(
              padding: EdgeInsets.only(top: 24),
              child: Text(
                '$kFixedTitle\n\nEsta pantalla no está incluida en la maqueta.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF616161),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _logout(BuildContext context) async {
    await store.logout();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      instantRoute((_) => WelcomePage(store: store)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = '${store.x('p_first')} ${store.x('p_last')}';
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              width: double.infinity,
              color: kPrimary,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top,
                bottom: 14,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 56,
                    child: Row(
                      children: [
                        IconButton(
                          padding: const EdgeInsets.only(left: 16),
                          icon: const Icon(Icons.arrow_back, size: 28, color: Colors.white),
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                        const SizedBox(width: 10),
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              fontFamily: kLogoFont,
                              fontFamilyFallback: ['Roboto'],
                              fontVariations: [FontVariation('wght', 600)],
                              fontSize: 28.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.1,
                            ),
                            children: [
                              TextSpan(
                                text: kLogoMi,
                                style: TextStyle(
                                  color: Color(0xFF7FAFE6),
                                  fontWeight: FontWeight.w500,
                                  fontVariations: [FontVariation('wght', 500)],
                                ),
                              ),
                              TextSpan(text: kLogoName),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 6, 16, 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 64,
                          height: 64,
                          child: FittedBox(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, bottom: 3),
                              child: _ProfileAvatar(photo: store.detailPhoto),
                            ),
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'CUIL: ${store.x('p_cuil')}',
                                style: const TextStyle(
                                  fontSize: 17.2,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                store.x('p_status'),
                                style: const TextStyle(
                                  fontSize: 16.2,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 8),
                children: [
                  _item(context, Icons.person_outline, 'Mi perfil', () {
                    Navigator.of(context).push(
                      instantRoute((_) => ProfilePage(store: store)),
                    );
                  }),
                  _item(context, Icons.people_outline, 'Hijos/as asociados', () {
                    Navigator.of(context).push(
                      instantRoute((_) => ChildrenPage(store: store)),
                    );
                  }),
                  _item(context, Icons.smartphone, 'Suscribir servicios', () {
                    Navigator.of(context).push(
                      instantRoute((_) => SubscribePage(store: store)),
                    );
                  }),
                  _divider(),
                  _item(context, Icons.lock_outline, 'Seguridad y privacidad', () {
                    Navigator.of(context).push(
                      instantRoute((_) => SecurityPage(store: store)),
                    );
                  }),
                  _miItem(context, 'Acerca de', () {
                    Navigator.of(context).push(
                      instantRoute((_) => AboutPage(store: store)),
                    );
                  }),
                  _item(context, Icons.find_in_page_outlined,
                      'Términos y condiciones',
                      () => openLink(context, store.urlTerms)),
                  _divider(),
                  _item(context, Icons.logout, 'Cerrar sesión',
                      () => _logout(context)),
                  _item(context, Icons.home_outlined, 'Volver al inicio', () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                  }),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: MaquetaBottomBar(store: store),
      ),
    );
  }
}
