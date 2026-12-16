import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show FontVariation;

import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

part 'config.dart';
part 'store.dart';
part 'widgets.dart';
part 'tile_icons.dart';
part 'start_page.dart';
part 'documents_page.dart';
part 'home_page.dart';
part 'detail_page.dart';
part 'license_page.dart';
part 'admin_page.dart';
part 'common_ui.dart';
part 'profile_page.dart';
part 'vehicles_page.dart';
part 'work_page.dart';
part 'health_page.dart';
part 'payments_page.dart';
part 'procedures_page.dart';
part 'appointments_page.dart';
part 'children_page.dart';
part 'news_page.dart';
part 'phones_page.dart';
part 'login_page.dart';
part 'menu_page.dart';
part 'settings_pages.dart';
part 'subscribe_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = AppStore();
  await store.load();
  runApp(MaquetaApp(store: store));
}

class MaquetaApp extends StatelessWidget {
  final AppStore store;
  const MaquetaApp({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: kLogoFull,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: kFont,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
        scaffoldBackgroundColor: Colors.white,
      ),
      // Los tamaños de letra de la maqueta están medidos con la letra del
      // sistema en 100 %: así se ve igual en cualquier celular.
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
        child: child!,
      ),
      home: store.loggedIn ? StartPage(store: store) : WelcomePage(store: store),
    );
  }
}
