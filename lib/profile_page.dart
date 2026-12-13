// PANTALLA: Mi perfil (se abre tocando la foto de arriba a la derecha)
part of 'main.dart';

class ProfilePage extends StatelessWidget {
  final AppStore store;
  const ProfilePage({super.key, required this.store});

  Widget _title(String t) => Padding(
        padding: const EdgeInsets.fromLTRB(21, 26, 21, 14),
        child: Text(
          t,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2A2A2A),
          ),
        ),
      );

  Widget _badge(IconData icon) => Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0x33000000), blurRadius: 3)],
        ),
        child: Icon(icon, color: icon == Icons.delete_outline ? kPrimary : kGreyText, size: 24),
      );

  Widget _editRow(String label, String value, {bool chip = false}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(27, 22, 18, 22),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      label,
                      style: const TextStyle(fontSize: 16.5, color: kGreyText),
                    ),
                    if (chip) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8D7DA),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Verificá tu número',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF9B2C3A),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18.7,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF222222),
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.edit, color: kPrimary, size: 26),
        ],
      ),
    );
  }

  Widget _pair(String l1, String v1, String l2, String v2) {
    Widget cell(String l, String v) => Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l, style: const TextStyle(fontSize: 16.5, color: kGreyText)),
              const SizedBox(height: 4),
              Text(
                v,
                style: const TextStyle(
                  fontSize: 18.7,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF222222),
                ),
              ),
            ],
          ),
        );
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [cell(l1, v1), const SizedBox(width: 10), cell(l2, v2)],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: kPageGrey,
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
              title: const Text(
                'Mi perfil',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            body: ListView(
              padding: EdgeInsets.zero,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 34, 0, 22),
                  decoration: const BoxDecoration(
                    color: kPrimary,
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(12),
                    ),
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: 168,
                        height: 168,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 4,
                                  ),
                                ),
                                child: ClipOval(
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      Container(color: Colors.black),
                                      if (store.detailPhoto != null)
                                        Image.file(
                                          File(store.detailPhoto!),
                                          fit: BoxFit.cover,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 132,
                              top: 18,
                              child: _badge(Icons.delete_outline),
                            ),
                            Positioned(
                              left: 130,
                              top: 118,
                              child: _badge(Icons.photo_camera_outlined),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 36),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        child: Row(
                          children: [
                            const SizedBox(width: 26),
                            Expanded(
                              child: Text(
                                '${store.x('p_first')} ${store.x('p_last')}',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  height: 1.1,
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 26,
                              child: Icon(Icons.verified,
                                  color: Colors.white, size: 24),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'CUIL: ${store.x('p_cuil')}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        store.x('p_status'),
                        style: const TextStyle(color: Colors.white, fontSize: 16.3),
                      ),
                    ],
                  ),
                ),
                _title('Mis datos personales'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: InfoCard(
                    margin: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _editRow('Correo electrónico', store.x('p_email')),
                        kDivider,
                        _editRow(
                          'Teléfono celular',
                          store.x('p_phone'),
                          chip: true,
                        ),
                      ],
                    ),
                  ),
                ),
                _title('Domicilio actual'),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 17),
                  child: InfoCard(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.fromLTRB(27, 22, 18, 22),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                store.x('p_addr1'),
                                style: const TextStyle(
                                  fontSize: 18.7,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF222222),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${store.x('p_addr2')}\n${store.x('p_country')}',
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  height: 1.25,
                                  color: kGreyText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.edit, color: kPrimary, size: 26),
                      ],
                    ),
                  ),
                ),
                _title('Tus datos'),
                Padding(
                  padding: const EdgeInsets.fromLTRB(17, 0, 17, 28),
                  child: InfoCard(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.fromLTRB(27, 24, 18, 6),
                    child: Column(
                      children: [
                        _pair('Nombre', store.x('p_first'), 'Apellido',
                            store.x('p_last')),
                        _pair('DNI', store.x('p_dni'), 'Sexo', store.x('p_sex')),
                        _pair('Fecha de nacimiento', store.x('p_birth'),
                            'Nacionalidad', store.x('p_nat')),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            bottomNavigationBar: MaquetaBottomBar(store: store),
          ),
        );
      },
    );
  }
}
