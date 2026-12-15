// PANTALLA: Cobros
part of 'main.dart';

class PaymentsPage extends StatelessWidget {
  final AppStore store;
  const PaymentsPage({super.key, required this.store});

  Widget _block(BuildContext context, String title, String body, String button,
      {String? link}) {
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
            onTap: link == null ? null : () => openLink(context, link),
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
        ),
        _block(
          context,
          '¿Necesitás ayuda?',
          'Podés realizar consultas o denunciar cualquier irregularidad en los '
              'programas del Ministerio de Capital Humano de manera segura y '
              'confidencial.',
          'Contactanos',
          link: store.urlContact,
        ),
      ],
    );
  }
}
