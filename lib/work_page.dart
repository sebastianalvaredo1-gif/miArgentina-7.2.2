// PANTALLA: Trabajo
part of 'main.dart';

class WorkPage extends StatelessWidget {
  final AppStore store;
  const WorkPage({super.key, required this.store});

  Widget _data(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 16.5, color: kGreyText)),
        const SizedBox(height: 6),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.clip,
          style: const TextStyle(fontSize: 17.8, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Trabajo',
        children: [
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(27, 26, 17, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 11,
                            child: _data('Nombre', store.x('w_first')),
                          ),
                          Expanded(
                            flex: 9,
                            child: _data('Apellido', store.x('w_last')),
                          ),
                        ],
                      ),
                      const SizedBox(height: 26),
                      _data('CUIL', store.x('w_cuil')),
                      const SizedBox(height: 26),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0),
                        child: PillButton('Descargar constancia de CUIL'),
                      ),
                    ],
                  ),
                ),
                kDivider,
                const SourceRow('ANSES'),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 8, bottom: 16),
            child: Text(
              'Mis empleos',
              style: TextStyle(fontSize: 19.5, fontWeight: FontWeight.w700),
            ),
          ),
          InfoCard(
            padding: const EdgeInsets.fromLTRB(26, 28, 26, 36),
            child: Column(
              children: const [
                SizedBox(
                  width: 104,
                  height: 101,
                  child: CustomPaint(painter: _BriefcasePainter()),
                ),
                SizedBox(height: 40),
                Text(
                  'Tu empleador no está incluido en este régimen o no estás '
                  'declarado por ningún empleador.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
