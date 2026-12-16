// Constantes y funciones auxiliares
part of 'main.dart';

const kPrimary = Color(0xFF3930C4);
const kFont = 'Roboto';

/// Tipografía del logo "miMaqueta" (se descarga en la compilación; si no está, usa Roboto).
const kLogoFont = 'EncodeSans';
const kFixedTitle = '';

/// Nombre del logo: parte celeste + parte azul. Cambiando esto se cambia en TODAS las pantallas.
const kLogoMi = 'mi';
const kLogoName = 'Argentina';
const kLogoFull = '$kLogoMi$kLogoName';

/// Página que se abre por defecto en los enlaces editables desde Tina.
const kDefaultUrl = 'https://www.anthropic.com';

/// Un título fijo distinto para cada pantalla con credencial (no son editables).
const kTitleDni = 'DNI Digital $kFixedTitle';
const kTitleDetail = 'DNI Digital $kFixedTitle';
const kTitleLicense = 'Licencia Nacional de Conducir $kFixedTitle';
const kDefaultName = 'Ejemplo maqueta';
const kDefaultValue = 'Ejemplo';
const kDefaultDocLabel = 'Maqueta';
const kDefaultLicLabel = 'Licencia Nacional de Conducir';

/// Campos de la pantalla de detalle: [clave, título].
const kFields = <List<String>>[
  ['dni', 'DNI'],
  ['tramite', 'Número de trámite'],
  ['emision', 'Fecha de emisión'],
  ['vencimiento', 'Fecha de vencimiento'],
  ['nombre', 'Nombre'],
  ['apellido', 'Apellido'],
  ['sexo', 'Sexo'],
  ['nacimiento', 'Fecha de nacimiento'],
  ['nacionalidad', 'Nacionalidad'],
  ['lugar', 'Lugar de nacimiento'],
  ['direccion', 'Dirección'],
];

/// Los textos son libres; solo se usa el valor por defecto si quedan vacíos.
String ensureMaqueta(String text, String fallback) {
  final s = text.trim();
  return s.isEmpty ? fallback : s;
}

String two(int n) => n.toString().padLeft(2, '0');

String formatNow(DateTime d) =>
    '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)} hs';

/// Navegación instantánea: abre y cierra sin animación ni demora.
Route<T> instantRoute<T>(WidgetBuilder builder) {
  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  );
}

/// Textos editables de las pantallas nuevas: [clave, etiqueta, valor por defecto, grupo].
const kExtra = <List<String>>[
  ['p_first', 'Nombre', 'Ejemplo', 'Mi perfil'],
  ['p_last', 'Apellido', 'MAQUETA', 'Mi perfil'],
  ['p_cuil', 'CUIL', '00000000000', 'Mi perfil'],
  ['p_status', 'Texto bajo el CUIL', 'Identidad de ejemplo', 'Mi perfil'],
  ['p_email', 'Correo electrónico', 'ejemplo@maqueta.com', 'Mi perfil'],
  ['p_phone', 'Teléfono celular', '+54-00-00000000', 'Mi perfil'],
  ['p_addr1', 'Domicilio (calle y número)', 'Calle Ejemplo 0000', 'Mi perfil'],
  ['p_addr2', 'Domicilio (localidad)', 'Ejemplo, Provincia (0000)', 'Mi perfil'],
  ['p_country', 'Domicilio (país)', 'Argentina', 'Mi perfil'],
  ['p_dni', 'DNI', '00000000', 'Mi perfil'],
  ['p_sex', 'Sexo', 'Ejemplo', 'Mi perfil'],
  ['p_birth', 'Fecha de nacimiento', '00/00/0000', 'Mi perfil'],
  ['p_nat', 'Nacionalidad', 'Argentina', 'Mi perfil'],
  ['v_brand', 'Marca del vehículo', 'MARCA', 'Vehículos'],
  ['v_plate', 'Patente', 'AAA000', 'Vehículos'],
  ['v_cedula', 'Número de cédula', 'AAA00000', 'Vehículos'],
  ['w_first', 'Nombre', 'Ejemplo', 'Trabajo'],
  ['w_last', 'Apellido', 'Maqueta', 'Trabajo'],
  ['w_cuil', 'CUIL', '00000000000', 'Trabajo'],
  ['s_os', 'Obra social', 'OBRA SOCIAL DE EJEMPLO', 'Salud'],
  ['n_title', 'Título', 'Prevenir incendios está en tus manos', 'Novedades'],
  ['pas_err', 'Texto técnico del formulario de actualización', 'cURL error 60: SSL certificate problem: certificate has expired (see https://curl.haxx.se/libcurl/c/libcurl-errors.html) for https://pas-api.argentina.gob.ar/api/v1/solicitudes', 'Cobros'],
  ['n_body', 'Texto', 'El 95% de los incendios forestales los causa la actividad humana. Hacé fuego solo en áreas habilitadas.\nConocé cómo prevenirlos y consultá los contactos de emergencia locales.', 'Novedades'],
];
