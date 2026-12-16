// Datos guardados (AppStore): cuentas locales + ajustes de cada cuenta
part of 'main.dart';

/// Las cuentas se guardan SOLO en este celular (SharedPreferences). La contraseña
/// se guarda como hash con sal (no en texto). Nada se envía a ningún servidor.
/// Los ajustes de Tina (fotos y textos) se guardan por cuenta (clave u_<CUIL>_...).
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
  String? userId; // CUIL de la cuenta que tiene la sesión abierta
  String? aboutImage; // cuadro blanco de "Acerca de" (es de cada cuenta)
  String urlTerms = kDefaultUrl;
  String urlRate = kDefaultUrl;
  String urlMore = kDefaultUrl;
  String urlContact = kDefaultUrl;
  String urlSubsidy = kDefaultUrl;
  String urlTurnHome = kDefaultUrl;
  String urlTurnPage = kDefaultUrl;
  int tourStep = -1; // -1 = recorrido guiado apagado; 0..3 = paso actual
  String? welcomeImage; // imagen de la bienvenida: es del dispositivo, no de una cuenta
  Map<String, Map<String, String>> _accounts = {};

  final Map<String, String> fields = {
    for (final f in kFields) f[0]: kDefaultValue,
  };

  final Map<String, String> extra = {
    for (final e in kExtra) e[0]: e[2],
  };

  bool get hasAccounts => _accounts.isNotEmpty;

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

  // ───────── claves ─────────

  String _k(String key) => 'u_${userId}_$key';

  List<String> get _settingKeys => [
        'name', 'doclabel', 'liclabel', 'front', 'back', 'detail',
        'lic_front', 'lic_back', 'about', 'url_terms', 'url_rate', 'url_more', 'url_contact', 'url_subsidy', 'url_turn_home', 'url_turn_page',
        for (final f in kFields) 'f_${f[0]}',
        for (final e in kExtra) 'x_${e[0]}',
      ];

  // ───────── cargar ─────────

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    welcomeImage = _existing(p.getString('welcome'));
    _accounts = {};
    final raw = p.getString('accounts');
    if (raw != null) {
      try {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        m.forEach((k, v) => _accounts[k] = Map<String, String>.from(v as Map));
      } catch (_) {
        _accounts = {};
      }
    }
    final current = p.getString('current_user');
    if ((p.getBool('logged_in') ?? false) &&
        current != null &&
        _accounts.containsKey(current)) {
      userId = current;
      loggedIn = true;
      _loadSettings(p);
    } else {
      userId = null;
      loggedIn = false;
      _resetSettings();
    }
  }

  void _resetSettings() {
    name = kDefaultName;
    docLabel = kDefaultDocLabel;
    licLabel = kDefaultLicLabel;
    frontPath = null;
    backPath = null;
    detailPhoto = null;
    licenseFront = null;
    licenseBack = null;
    aboutImage = null;
    urlTerms = urlRate = urlMore = kDefaultUrl;
    urlContact = urlTurnHome = urlTurnPage = urlSubsidy = kDefaultUrl;
    for (final f in kFields) {
      fields[f[0]] = kDefaultValue;
    }
    for (final e in kExtra) {
      extra[e[0]] = e[2];
    }
  }

  void _loadSettings(SharedPreferences p) {
    name = p.getString(_k('name')) ?? kDefaultName;
    docLabel = p.getString(_k('doclabel')) ?? kDefaultDocLabel;
    licLabel = p.getString(_k('liclabel')) ?? kDefaultLicLabel;
    frontPath = _existing(p.getString(_k('front')));
    backPath = _existing(p.getString(_k('back')));
    detailPhoto = _existing(p.getString(_k('detail')));
    licenseFront = _existing(p.getString(_k('lic_front')));
    licenseBack = _existing(p.getString(_k('lic_back')));
    aboutImage = _existing(p.getString(_k('about')));
    urlTerms = p.getString(_k('url_terms')) ?? kDefaultUrl;
    urlRate = p.getString(_k('url_rate')) ?? kDefaultUrl;
    urlMore = p.getString(_k('url_more')) ?? kDefaultUrl;
    urlContact = p.getString(_k('url_contact')) ?? kDefaultUrl;
    urlSubsidy = p.getString(_k('url_subsidy')) ?? kDefaultUrl;
    urlTurnHome = p.getString(_k('url_turn_home')) ?? kDefaultUrl;
    urlTurnPage = p.getString(_k('url_turn_page')) ?? kDefaultUrl;
    for (final f in kFields) {
      fields[f[0]] = p.getString(_k('f_${f[0]}')) ?? kDefaultValue;
    }
    for (final e in kExtra) {
      extra[e[0]] = p.getString(_k('x_${e[0]}')) ?? e[2];
    }
  }

  // ───────── cuentas ─────────

  String _hash(String salt, String password) {
    List<int> bytes = utf8.encode('$salt:$password');
    for (var i = 0; i < 4000; i++) {
      bytes = sha256.convert(bytes).bytes;
    }
    return base64Encode(bytes);
  }

  /// Crea la cuenta. Devuelve un mensaje de error, o null si salió bien.
  Future<String?> createAccount(String cuil, String email, String password) async {
    if (_accounts.containsKey(cuil)) {
      return 'Ya existe una cuenta con ese CUIL.';
    }
    final rnd = math.Random.secure();
    final salt = base64UrlEncode(List<int>.generate(16, (_) => rnd.nextInt(256)));
    _accounts[cuil] = {
      'email': email,
      'salt': salt,
      'hash': _hash(salt, password),
    };
    final p = await SharedPreferences.getInstance();
    if (_accounts.length == 1) {
      // La primera cuenta hereda los ajustes que ya había en este celular.
      for (final key in _settingKeys) {
        final v = p.getString(key);
        if (v != null) await p.setString('u_${cuil}_$key', v);
      }
    }
    await p.setString('accounts', jsonEncode(_accounts));
    return null;
  }

  /// Cambia la contraseña de la cuenta con la sesión abierta. Devuelve un error o null.
  Future<String?> changePassword(String current, String next) async {
    final id = userId;
    if (id == null || !_accounts.containsKey(id)) return 'No hay una sesión abierta.';
    if (!verify(id, current)) return 'La contraseña actual es incorrecta.';
    final rnd = math.Random.secure();
    final salt = base64UrlEncode(List<int>.generate(16, (_) => rnd.nextInt(256)));
    _accounts[id] = {
      ..._accounts[id]!,
      'salt': salt,
      'hash': _hash(salt, next),
    };
    final p = await SharedPreferences.getInstance();
    await p.setString('accounts', jsonEncode(_accounts));
    return null;
  }

  /// ¿El CUIL y la contraseña corresponden a una cuenta creada?
  bool verify(String cuil, String password) {
    final a = _accounts[cuil];
    if (a == null) return false;
    return _hash(a['salt'] ?? '', password) == a['hash'];
  }

  /// Abre la sesión de esa cuenta y carga SUS ajustes. Queda abierta hasta "Cerrar sesión".
  Future<void> loginAs(String cuil) async {
    userId = cuil;
    loggedIn = true;
    final p = await SharedPreferences.getInstance();
    await p.setBool('logged_in', true);
    await p.setString('current_user', cuil);
    _loadSettings(p);
    notifyListeners();
  }

  Future<void> logout() async {
    loggedIn = false;
    userId = null;
    final p = await SharedPreferences.getInstance();
    await p.setBool('logged_in', false);
    await p.remove('current_user');
    _resetSettings();
  }

  // ───────── recorrido guiado ("Cómo usar esta aplicación") ─────────

  void startTour() {
    tourStep = 0;
    notifyListeners();
  }

  void nextTour() {
    tourStep = tourStep >= 3 ? -1 : tourStep + 1;
    notifyListeners();
  }

  void endTour() {
    tourStep = -1;
    notifyListeners();
  }

  // ───────── guardar ─────────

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
    String? about,
    String? termsUrl,
    String? rateUrl,
    String? moreUrl,
    String? contactUrl,
    String? subsidyUrl,
    String? turnHomeUrl,
    String? turnPageUrl,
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
    aboutImage = about;
    if (termsUrl != null) urlTerms = termsUrl;
    if (rateUrl != null) urlRate = rateUrl;
    if (moreUrl != null) urlMore = moreUrl;
    if (contactUrl != null) urlContact = contactUrl;
    if (subsidyUrl != null) urlSubsidy = subsidyUrl;
    if (turnHomeUrl != null) urlTurnHome = turnHomeUrl;
    if (turnPageUrl != null) urlTurnPage = turnPageUrl;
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
    await _putPath(p, 'welcome', welcome);
    if (userId != null) {
      await p.setString(_k('name'), name);
      await p.setString(_k('doclabel'), docLabel);
      await p.setString(_k('liclabel'), licLabel);
      await _putPath(p, _k('front'), front);
      await _putPath(p, _k('back'), back);
      await _putPath(p, _k('detail'), detail);
      await _putPath(p, _k('lic_front'), licFront);
      await _putPath(p, _k('lic_back'), licBack);
      await _putPath(p, _k('about'), about);
      await p.setString(_k('url_terms'), urlTerms);
      await p.setString(_k('url_rate'), urlRate);
      await p.setString(_k('url_more'), urlMore);
      await p.setString(_k('url_contact'), urlContact);
      await p.setString(_k('url_subsidy'), urlSubsidy);
      await p.setString(_k('url_turn_home'), urlTurnHome);
      await p.setString(_k('url_turn_page'), urlTurnPage);
      for (final f in kFields) {
        await p.setString(_k('f_${f[0]}'), fields[f[0]] ?? kDefaultValue);
      }
      for (final e in kExtra) {
        await p.setString(_k('x_${e[0]}'), extra[e[0]] ?? e[2]);
      }
    }
    notifyListeners();
  }
}
