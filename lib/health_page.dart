// PANTALLA: Salud
part of 'main.dart';

class HealthPage extends StatelessWidget {
  final AppStore store;
  const HealthPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => SubPage(
        store: store,
        title: 'Salud',
        children: [
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(38, 24, 17, 22),
                  child: Text(
                    'Cobertura de Salud',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                ),
                kDivider,
                Padding(
                  padding: const EdgeInsets.fromLTRB(40, 22, 24, 22),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.health_and_safety_outlined,
                        color: kPrimary,
                        size: 54,
                      ),
                      const SizedBox(width: 22),
                      Expanded(
                        child: Text(
                          store.x('s_os').toUpperCase(),
                          style: const TextStyle(fontSize: 15.6, height: 1.15),
                        ),
                      ),
                    ],
                  ),
                ),
                kDivider,
                const SourceRow('Ministerio de Salud'),
              ],
            ),
          ),
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const IconTitleRow(
                  icon: Icon(Icons.note_add_outlined, color: kPrimary, size: 42),
                  title: 'Recetas electrónicas',
                ),
                kDivider,
                const Padding(
                  padding: EdgeInsets.fromLTRB(34, 24, 30, 0),
                  child: Text(
                    'Consultá la información de las órdenes y/o recetas que te '
                    'prescribieron en los últimos 60 días.',
                    style: TextStyle(fontSize: 16, height: 1.25),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(34, 36, 34, 28),
                  child: PillButton('Ver recetas'),
                ),
                kDivider,
                const SourceRow('Repositorios registrados en el ReNaPDiS'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
