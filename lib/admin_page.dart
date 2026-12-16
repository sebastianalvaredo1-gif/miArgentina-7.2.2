// PANTALLA: Menu oculto (4 toques en Tina)
part of 'main.dart';

/// Menú oculto: se abre tocando 4 veces "Tina".
class AdminPage extends StatefulWidget {
  final AppStore store;
  const AdminPage({super.key, required this.store});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  late final TextEditingController _name;
  late final TextEditingController _docLabel;
  late final TextEditingController _licLabel;
  late final TextEditingController _urlTerms;
  late final TextEditingController _urlRate;
  late final TextEditingController _urlMore;
  late final TextEditingController _urlContact;
  late final TextEditingController _urlSubsidy;
  late final TextEditingController _urlTurnHome;
  late final TextEditingController _urlTurnPage;
  String? _front;
  String? _back;
  String? _detail;
  String? _welcome;
  String? _about;
  String? _licFront;
  String? _licBack;
  final Map<String, TextEditingController> _fields = {};
  final Map<String, TextEditingController> _extra = {};

  @override
  void initState() {
    super.initState();
    for (final f in kFields) {
      _fields[f[0]] = TextEditingController(text: widget.store.fields[f[0]]);
    }
    for (final e in kExtra) {
      _extra[e[0]] = TextEditingController(text: widget.store.extra[e[0]]);
    }
    _detail = widget.store.detailPhoto;
    _welcome = widget.store.welcomeImage;
    _about = widget.store.aboutImage;
    _name = TextEditingController(text: widget.store.name);
    _docLabel = TextEditingController(text: widget.store.docLabel);
    _licLabel = TextEditingController(text: widget.store.licLabel);
    _urlTerms = TextEditingController(text: widget.store.urlTerms);
    _urlRate = TextEditingController(text: widget.store.urlRate);
    _urlMore = TextEditingController(text: widget.store.urlMore);
    _urlContact = TextEditingController(text: widget.store.urlContact);
    _urlSubsidy = TextEditingController(text: widget.store.urlSubsidy);
    _urlTurnHome = TextEditingController(text: widget.store.urlTurnHome);
    _urlTurnPage = TextEditingController(text: widget.store.urlTurnPage);
    _licFront = widget.store.licenseFront;
    _licBack = widget.store.licenseBack;
    _front = widget.store.frontPath;
    _back = widget.store.backPath;
  }

  @override
  void dispose() {
    _name.dispose();
    _docLabel.dispose();
    _licLabel.dispose();
    _urlTerms.dispose();
    _urlRate.dispose();
    _urlMore.dispose();
    _urlContact.dispose();
    _urlSubsidy.dispose();
    _urlTurnHome.dispose();
    _urlTurnPage.dispose();
    for (final c in _fields.values) {
      c.dispose();
    }
    for (final c in _extra.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<String?> _pick() async {
    final x = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (x == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final dest = '${dir.path}/img_${DateTime.now().millisecondsSinceEpoch}.jpg';
    await File(x.path).copy(dest);
    return dest;
  }

  Future<void> _save() async {
    await widget.store.save(
      newName: _name.text,
      newDocLabel: _docLabel.text,
      newLicLabel: _licLabel.text,
      termsUrl: _urlTerms.text,
      rateUrl: _urlRate.text,
      moreUrl: _urlMore.text,
      contactUrl: _urlContact.text,
      subsidyUrl: _urlSubsidy.text,
      turnHomeUrl: _urlTurnHome.text,
      turnPageUrl: _urlTurnPage.text,
      licFront: _licFront,
      licBack: _licBack,
      front: _front,
      back: _back,
      detail: _detail,
      welcome: _welcome,
      about: _about,
      newFields: {for (final e in _fields.entries) e.key: e.value.text},
      newExtra: {for (final e in _extra.entries) e.key: e.value.text},
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cambios guardados')),
    );
    Navigator.of(context).pop();
  }

  Widget _photoBlock(String label, String? path, Color base,
      VoidCallback onPick, VoidCallback onReset) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        SizedBox(
          width: 240,
          child: AspectRatio(
            aspectRatio: 1.6,
            child: Credential(path: path, base: base),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: onPick,
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Elegir foto'),
            ),
            const SizedBox(width: 8),
            TextButton(onPressed: onReset, child: const Text('Restablecer')),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        title: const Text('Ajustes de la maqueta'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Foto de perfil',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Es la foto del círculo de arriba a la derecha del Inicio. '
            'También se ve en "Mi perfil" y en "Ver detalle".',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              SizedBox(
                width: 90,
                height: 90,
                child: ClipOval(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(color: Colors.black),
                      if (_detail != null)
                        Image.file(File(_detail!), fit: BoxFit.cover),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final p = await _pick();
                        if (p != null) setState(() => _detail = p);
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Elegir foto'),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _detail = null),
                      child: const Text('Restablecer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Imagen de la pantalla de bienvenida',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Es el cuadro blanco de la pantalla que se ve al abrir la app '
            '(donde en la app original está la mano). Proporción 120 x 170.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 84,
                height: 119,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black26),
                ),
                child: _welcome == null
                    ? null
                    : Image.file(File(_welcome!), fit: BoxFit.contain),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final p = await _pick();
                        if (p != null) setState(() => _welcome = p);
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Elegir imagen'),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _welcome = null),
                      child: const Text('Restablecer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Imagen de "Acerca de esta aplicación"',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Es el cuadro blanco del logotipo de la pantalla "Acerca de" (menú ☰), '
            'distinto al de la bienvenida. Se guarda en tu cuenta. Proporción 212 x 245.',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 84,
                height: 97,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.black26),
                ),
                child: _about == null
                    ? null
                    : Image.file(File(_about!), fit: BoxFit.contain),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Wrap(
                  spacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final p = await _pick();
                        if (p != null) setState(() => _about = p);
                      },
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Elegir imagen'),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _about = null),
                      child: const Text('Restablecer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text(
            'Enlaces del menú ☰ y de "Acerca de"',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text(
            'Páginas web que se abren al tocar cada botón. '
            'Por defecto: https://www.anthropic.com',
            style: TextStyle(fontSize: 13, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlTerms,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Términos y condiciones (menú ☰)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlRate,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Botón "Calificá esta aplicación"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlMore,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Botón "Descargá más aplicaciones"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlContact,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Cobros: botón "Contactanos"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlSubsidy,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Trámites: botón "Solicitar subsidios"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlTurnHome,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Inicio: botón "Sacá turno"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _urlTurnPage,
            keyboardType: TextInputType.url,
            decoration: const InputDecoration(
              labelText: 'Pantalla Turnos: botón "Sacá turno"',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _docLabel,
            decoration: const InputDecoration(
              labelText: 'Texto de la pantalla Documentos',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _licLabel,
            decoration: const InputDecoration(
              labelText: 'Texto del botón de la licencia',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _name,
            decoration: const InputDecoration(
              labelText: 'Nombre (tarjeta y saludo de inicio)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          _photoBlock('Foto frontal', _front, Colors.black, () async {
            final p = await _pick();
            if (p != null) setState(() => _front = p);
          }, () => setState(() => _front = null)),
          const SizedBox(height: 20),
          _photoBlock('Foto posterior', _back, Colors.white, () async {
            final p = await _pick();
            if (p != null) setState(() => _back = p);
          }, () => setState(() => _back = null)),
          const SizedBox(height: 20),
          _photoBlock('Licencia de conducir - frente', _licFront, Colors.black,
              () async {
            final p = await _pick();
            if (p != null) setState(() => _licFront = p);
          }, () => setState(() => _licFront = null)),
          const SizedBox(height: 20),
          _photoBlock('Licencia de conducir - dorso', _licBack, Colors.black,
              () async {
            final p = await _pick();
            if (p != null) setState(() => _licBack = p);
          }, () => setState(() => _licBack = null)),
          const SizedBox(height: 28),
          const Divider(),
          const SizedBox(height: 12),
          const Text(
            'Pantalla "Ver detalle"',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          for (final f in kFields) ...[
            TextField(
              controller: _fields[f[0]],
              decoration: InputDecoration(
                labelText: f[1],
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
          ],
          const Divider(),
          const SizedBox(height: 12),
          const Text(
            'Otras pantallas (se usa la foto de perfil de arriba en "Mi perfil")',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < kExtra.length; i++) ...[
            if (i == 0 || kExtra[i][3] != kExtra[i - 1][3]) ...[
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 10),
                child: Text(
                  kExtra[i][3],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: kPrimary,
                  ),
                ),
              ),
            ],
            TextField(
              controller: _extra[kExtra[i][0]],
              minLines: 1,
              maxLines: (kExtra[i][0] == 'n_body' || kExtra[i][0] == 'pas_err') ? 6 : 1,
              decoration: InputDecoration(
                labelText: kExtra[i][1],
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          const Text(
            'El título "SIN VALIDEZ LEGAL" es fijo y no se puede cambiar.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(
              backgroundColor: kPrimary,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
