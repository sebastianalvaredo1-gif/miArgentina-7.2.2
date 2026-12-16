// PANTALLA: Cobros
part of 'main.dart';

class PaymentsPage extends StatelessWidget {
  final AppStore store;
  const PaymentsPage({super.key, required this.store});

  Widget _block(BuildContext context, String title, String body, String button,
      {VoidCallback? onTap}) {
    return InfoCard(
      padding: const EdgeInsets.fromLTRB(17, 24, 17, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(left: 4, right: 4),
            child: Text(body, style: const TextStyle(fontSize: 16, height: 1.25)),
          ),
          const SizedBox(height: 26),
          PillButton(
            button,
            onTap: onTap,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Cobros',
      children: [
        _block(
          context,
          'Actualización de datos - PAS',
          'Si sos beneficiario del Programa de Acompañamiento social debés '
              'completar el formulario de actualización de datos.',
          'Ingresar',
          onTap: () => Navigator.of(context).push(
            instantRoute((_) => PasFormPage(store: store)),
          ),
        ),
        _block(
          context,
          '¿Necesitás ayuda?',
          'Podés realizar consultas o denunciar cualquier irregularidad en los '
              'programas del Ministerio de Capital Humano de manera segura y '
              'confidencial.',
          'Contactanos',
          onTap: () => openLink(context, store.urlContact),
        ),
      ],
    );
  }
}

// ───────────────────── Cobros → Formulario de actualización ─────────────────────

class PasFormPage extends StatelessWidget {
  final AppStore store;
  const PasFormPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    const base = TextStyle(
      fontFamily: kBarlow,
      fontSize: 18.1,
      height: 1.22,
      color: Color(0xFF212121),
    );
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Formulario de actualización',
        background: kPageGrey,
        children: [
          InfoCard(
            margin: EdgeInsets.zero,
            child: SizedBox(
              width: double.infinity,
              height: 376,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(50, 52, 50, 0),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: base,
                    children: [
                      const TextSpan(
                        text: 'Ha ocurrido un error al obtener el formulario del ',
                      ),
                      const TextSpan(
                        text: 'Programa de acompañamiento social',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const TextSpan(text: '.\n'),
                      TextSpan(text: store.x('pas_err')),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
