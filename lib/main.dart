import 'package:flutter/widgets.dart';

import 'package:jogjasplorasi/app.dart';
import 'package:jogjasplorasi/core/bootstrap/app_init.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isLoggedIn = await AppInit.initialize();
  runApp(JogjaSplorasiApp(initialLoggedIn: isLoggedIn));
}
