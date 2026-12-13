// PANTALLA: Hijos
part of 'main.dart';

class ChildrenPage extends StatelessWidget {
  final AppStore store;
  const ChildrenPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SubPage(
      store: store,
      title: 'Hijos',
      children: [
        InfoCard(
          padding: const EdgeInsets.fromLTRB(17, 26, 17, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Asociá a tus hijos menores en tu perfil para acceder a sus '
                  'documentos.',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  'Recordá que solo vas a poder asociar a tus hijos menores de '
                  '18 años que estén registrados en Renaper.',
                  style: TextStyle(fontSize: 16, height: 1.25),
                ),
              ),
              SizedBox(height: 26),
              PillButton('Asociar un hijo/a', outlined: true),
            ],
          ),
        ),
      ],
    );
  }
}
