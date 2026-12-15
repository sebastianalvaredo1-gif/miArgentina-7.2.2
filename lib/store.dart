// Datos guardados (AppStore)
part of 'main.dart';

class AppStore extends ChangeNotifier {
  String name = kDefaultName;
  String docLabel = kDefaultDocLabel;
  String licLabel = kDefaultLicLabel;
  String? frontPath;
  String? backPath;
  String? detailPhoto;
  String? licenseFront;
  String? licenseBack;
  bool loggedIn = false;
  String? welcomeImage;
  final Map<String, String> fields = {
    for (final f in kFields) f[0]: kDefaultValue,
  };

  final Map<String, String> extra = {
    for (final e in kExtra) e[0]: e[2],
  };

  /// Texto editable de las pantallas nuevas (vacío = valor por defecto).
  String x(String key) {
    final v = (extra[key] ?? '').trim();
    if (v.isNotEmpty) return v;
    return kExtra.firstWhere((e) => e[0] == key)[2];
  }

  String field(String key) {
    final v = (fields[key] ?? '').trim();
    return v.isEmpty ? kDefaultValue : v;
  }

  String get displayName => ensureMaqueta(name, kDefaultName);
  String get displayDocLabel => ensureMaqueta(docLabel, kDefaultDocLabel);
  String get displayLicLabel => ensureMaqueta(licLabel, kDefaultLicLabel);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    loggedIn = p.getBool('logged_in') ?? false;
    name = p.getString('name') ?? kDefaultName;
    docLabel = p.getString('doclabel') ?? kDefaultDocLabel;
    licLabel = p.getString('liclabel') ?? kDefaultLicLabel;
    frontPath = _existing(p.getString('front'));
    backPath = _existing(p.getString('back'));
    detailPhoto = _existing(p.getString('detail'));
    welcomeImage = _existing(p.getString('welcome'));
    licenseFront = _existing(p.getString('lic_front'));
    licenseBack = _existing(p.getString('lic_back'));
    for (final f in kFields) {
      fields[f[0]] = p.getString('f_${f[0]}') ?? kDefaultValue;
    }
    for (final e in kExtra) {
      extra[e[0]] = p.getString('x_${e[0]}') ?? e[2];
    }
  }

  /// Sesión simulada: queda abierta hasta que se toca "Cerrar sesión".
  Future<void> setLoggedIn(bool value) async {
    loggedIn = value;
    final p = await SharedPreferences.getInstance();
    await p.setBool('logged_in', value);
  }

  String? _existing(String? path) =>
      (path != null && File(path).existsSync()) ? path : null;

  Future<void> _putPath(SharedPreferences p, String key, String? value) async {
    if (value == null) {
      await p.remove(key);
    } else {
      await p.setString(key, value);
    }
  }

  Future<void> save({
    required String newName,
    required String newDocLabel,
    required String newLicLabel,
    String? front,
    String? back,
    required Map<String, String> newFields,
    String? detail,
    String? welcome,
    String? licFront,
    String? licBack,
    Map<String, String>? newExtra,
  }) async {
    name = newName;
    docLabel = newDocLabel;
    licLabel = newLicLabel;
    frontPath = front;
    backPath = back;
    detailPhoto = detail;
    welcomeImage = welcome;
    licenseFront = licFront;
    licenseBack = licBack;
    fields
      ..clear()
      ..addAll(newFields);
    if (newExtra != null) {
      extra
        ..clear()
        ..addAll(newExtra);
    }
    final p = await SharedPreferences.getInstance();
    await p.setString('name', name);
    await p.setString('doclabel', docLabel);
    await p.setString('liclabel', licLabel);
    await _putPath(p, 'front', front);
    await _putPath(p, 'back', back);
    await _putPath(p, 'detail', detail);
    await _putPath(p, 'welcome', welcome);
    await _putPath(p, 'lic_front', licFront);
    await _putPath(p, 'lic_back', licBack);
    for (final f in kFields) {
      await p.setString('f_${f[0]}', fields[f[0]] ?? kDefaultValue);
    }
    for (final e in kExtra) {
      await p.setString('x_${e[0]}', extra[e[0]] ?? e[2]);
    }
    notifyListeners();
  }
}
