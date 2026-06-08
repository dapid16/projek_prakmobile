import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/core/router/app_router.dart';
import 'package:jogjasplorasi/ui/controllers/app_theme_controller.dart';

class JogjaSplorasiApp extends StatefulWidget {
  const JogjaSplorasiApp({required this.initialLoggedIn, super.key});

  final bool initialLoggedIn;

  @override
  State<JogjaSplorasiApp> createState() => _JogjaSplorasiAppState();
}

class _JogjaSplorasiAppState extends State<JogjaSplorasiApp> {
  late final GoRouter _router;
  late final AppThemeController _themeController;

  @override
  void initState() {
    super.initState();
    _themeController = Get.find<AppThemeController>();
    // GoRouter owns Navigator widgets that use GlobalKeys. Keep the router
    // instance alive for the lifetime of the app so theme rebuilds and
    // bottom-tab navigation do not create duplicate Navigator GlobalKeys.
    _router = AppRouter.createRouter(
      initialLoggedIn: widget.initialLoggedIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    final platformBrightness = MediaQuery.of(context).platformBrightness;

    return Obx(
      () => CupertinoApp.router(
        debugShowCheckedModeBanner: false,
        title: 'JogjaSplorasi',
        theme: _themeController.themeForPlatform(platformBrightness),
        routerConfig: _router,
      ),
    );
  }
}
