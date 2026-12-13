// PANTALLA: Vehículos
part of 'main.dart';

class VehiclesPage extends StatelessWidget {
  final AppStore store;
  const VehiclesPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Vehículos',
        refresh: true,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 22),
            padding: const EdgeInsets.fromLTRB(20, 16, 14, 16),
            decoration: BoxDecoration(
              color: const Color(0xFFA9C9E6),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Expanded(
                  child: RichText(
                    text: const TextSpan(
                      style: TextStyle(
                        fontFamily: kFont,
                        fontSize: 18.1,
                        height: 1.2,
                        color: Color(0xFF222222),
                      ),
                      children: [
                        TextSpan(
                          text: 'Si viajas al exterior y no contás con cédula '
                              'física y/o patente, comunícate con la ',
                        ),
                        TextSpan(
                          text: 'DNRPA',
                          style: TextStyle(color: kPrimary),
                        ),
                        TextSpan(text: ' para asesorarte.'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const SizedBox(
                  width: 82,
                  height: 71,
                  child: CustomPaint(painter: _CarNoticePainter()),
                ),
              ],
            ),
          ),
          InfoCard(
            padding: const EdgeInsets.fromLTRB(17, 24, 17, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Text(
                    'Agregá servicios',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.only(left: 4),
                  child: Text(
                    'Asociá servicios para ver tu licencia de conducir',
                    style: TextStyle(fontSize: 16, height: 1.25),
                  ),
                ),
                const SizedBox(height: 24),
                const PillButton('Agregar servicios'),
              ],
            ),
          ),
          InfoCard(
            padding: const EdgeInsets.fromLTRB(21, 24, 17, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Vehículos a mi nombre',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 26),
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              store.x('v_brand'),
                              style: const TextStyle(
                                fontSize: 17,
                                letterSpacing: 1,
                                color: kGreyText,
                              ),
                            ),
                            Text(
                              store.x('v_plate'),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: kPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, size: 34),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
