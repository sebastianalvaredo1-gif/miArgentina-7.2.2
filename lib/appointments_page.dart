// PANTALLA: Turnos
part of 'main.dart';

class AppointmentsPage extends StatelessWidget {
  final AppStore store;
  const AppointmentsPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Turnos',
      children: [
        InfoCard(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.fromLTRB(25, 38, 25, 42),
          child: Column(
            children: [
              SizedBox(
                width: 80,
                height: 100,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: const [
                    Positioned(
                      left: 0,
                      top: 10,
                      width: 58,
                      height: 90,
                      child: CustomPaint(
                        painter: _TicketIconPainter(label: '01'),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Icon(
                        Icons.check_circle_outline,
                        color: Color(0xFF2FB36A),
                        size: 34,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              const Text(
                'No tenés turnos programados.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 42),
              PillButton(
                'Sacá turno',
                onTap: () => openLink(context, store.urlTurnPage),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
