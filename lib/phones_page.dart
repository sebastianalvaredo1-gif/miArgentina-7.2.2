// PANTALLA: Teléfonos
part of 'main.dart';

class PhonesPage extends StatelessWidget {
  final AppStore store;
  const PhonesPage({super.key, required this.store});

  static const _lines = <List<String>>[
    ['911', 'Central de emergencias nacional'],
    ['144', 'Víctimas de violencia'],
    ['107', 'Emergencias Médicas'],
    ['100', 'Bomberos'],
    ['102', 'La línea de los chicos'],
    ['103', 'Defensa Civil'],
    ['106', 'Emergencia Náutica'],
    ['134', 'Denunciá delitos'],
  ];

  @override
  Widget build(BuildContext context) {
    return BrandPage(
      store: store,
      tab: 2,
      children: [
        for (final l in _lines)
          InfoCard(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.fromLTRB(22, 16, 18, 16),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  SizedBox(
                    width: 90,
                    child: Transform.scale(
                      scaleX: 0.7,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        l[0],
                        maxLines: 1,
                        softWrap: false,
                        style: const TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.w700,
                          color: kPrimary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(width: 1.2, color: const Color(0xFFCCCCCC)),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Text(
                      l[1],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.15,
                      ),
                    ),
                  ),
                  const Icon(Icons.phone_in_talk,
                      color: Color(0xFF8A8A9A), size: 30),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
