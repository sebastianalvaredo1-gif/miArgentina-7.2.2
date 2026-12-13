// PANTALLA: Novedades
part of 'main.dart';

class NewsPage extends StatelessWidget {
  final AppStore store;
  const NewsPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) => BrandPage(
        store: store,
        tab: 1,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.x('n_title'),
                  style: const TextStyle(
                    fontSize: 19.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF444444),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  store.x('n_body'),
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.28,
                    color: Color(0xFF444444),
                  ),
                ),
              ],
            ),
          ),
          kDivider,
        ],
      ),
    );
  }
}
