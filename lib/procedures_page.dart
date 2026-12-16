// PANTALLA: Trámites
part of 'main.dart';

class ProceduresPage extends StatelessWidget {
  final AppStore store;
  const ProceduresPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    const bold = TextStyle(
      fontWeight: FontWeight.w500,
      color: Color(0xFF111111),
    );
    return SubPage(
      store: store,
      title: 'Trámites',
      children: [
        InfoCard(
          padding: const EdgeInsets.fromLTRB(17, 28, 17, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: kFont,
                      fontSize: 16,
                      height: 1.25,
                      color: Color(0xFF444444),
                    ),
                    children: [
                      TextSpan(text: 'Consultá más trámites en '),
                      TextSpan(text: 'TramitAR', style: bold),
                      TextSpan(text: ' o sacá un turno en '),
                      TextSpan(text: 'Turnos', style: bold),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              PillButton(
                'Ir a Mis Turnos',
                onTap: () => Navigator.of(context).push(
                  instantRoute((_) => AppointmentsPage(store: store)),
                ),
              ),
            ],
          ),
        ),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconTitleRow(
                icon: SizedBox(
                  width: 44,
                  height: 48,
                  child: Stack(
                    children: const [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Icon(Icons.lightbulb_outline,
                            color: kPrimary, size: 36),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Icon(Icons.local_fire_department_outlined,
                            color: kPrimary, size: 30),
                      ),
                    ],
                  ),
                ),
                title: 'Subsidios a la luz , gas y garrafa',
              ),
              kDivider,
              const Padding(
                padding: EdgeInsets.fromLTRB(34, 24, 30, 0),
                child: Text(
                  'No existe un registro con tu DNI. Verificá si alguno de tus '
                  'convivientes realizó la inscripción y sino, completá la '
                  'solicitud.',
                  style: TextStyle(fontSize: 16, height: 1.25),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(34, 30, 34, 30),
                child: PillButton(
                  'Solicitar subsidios',
                  onTap: () => openLink(context, store.urlSubsidy),
                ),
              ),
              kDivider,
              const Padding(
                padding: EdgeInsets.fromLTRB(34, 22, 24, 22),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: kPrimary, size: 40),
                    SizedBox(width: 22),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Para más información ingresá a',
                            style: TextStyle(fontSize: 12.8),
                          ),
                          Text(
                            'www.argentina.gob.ar/subsidios',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: kPrimary,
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
      ],
    );
  }
}
