import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import 'package:jogjasplorasi/data/services/auth_service.dart';
import 'package:jogjasplorasi/ui/screens/auth/auth_screen.dart';
import 'package:jogjasplorasi/ui/screens/converter/converter_screen.dart';
import 'package:jogjasplorasi/ui/screens/destination/destination_detail_screen.dart';
import 'package:jogjasplorasi/ui/screens/explore/explore_screen.dart';
import 'package:jogjasplorasi/ui/screens/favorites/favorites_screen.dart';
import 'package:jogjasplorasi/ui/screens/feedback/feedback_screen.dart';
import 'package:jogjasplorasi/ui/screens/guide/guide_screen.dart';
import 'package:jogjasplorasi/ui/screens/explore/global_search_screen.dart';
import 'package:jogjasplorasi/ui/screens/home/home_screen.dart';
import 'package:jogjasplorasi/ui/screens/quiz/mini_game_screen.dart';
import 'package:jogjasplorasi/ui/screens/profile/profile_screen.dart';
import 'package:jogjasplorasi/ui/screens/profile/edit_profile_screen.dart';
import 'package:jogjasplorasi/ui/screens/sensor_hub/sensor_hub_screen.dart';
import 'package:jogjasplorasi/ui/screens/about/tpm_about_screen.dart';
import 'package:jogjasplorasi/ui/widgets/floating_tab_bar.dart';
import 'package:jogjasplorasi/ui/widgets/global_sensor_layer.dart';
import 'package:jogjasplorasi/core/router/route_names.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'rootNavigator');
  static final GlobalKey<NavigatorState> _homeNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'homeBranchNavigator');
  static final GlobalKey<NavigatorState> _exploreNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'exploreBranchNavigator');
  static final GlobalKey<NavigatorState> _guideNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'guideBranchNavigator');
  static final GlobalKey<NavigatorState> _profileNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'profileBranchNavigator');

  static GoRouter createRouter({required bool initialLoggedIn}) {
    return GoRouter(
      navigatorKey: rootNavigatorKey,
      initialLocation: initialLoggedIn ? RouteNames.home : RouteNames.auth,
      redirect: (context, state) async {
        final isLoggedIn = await Get.find<AuthService>().isLoggedIn();
        final onAuth = state.uri.path == RouteNames.auth;

        if (!isLoggedIn && !onAuth) return RouteNames.auth;
        if (isLoggedIn && onAuth) return RouteNames.home;
        return null;
      },
      routes: [
        GoRoute(
          path: RouteNames.auth,
          builder: (context, state) => const AuthScreen(),
        ),
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return _MainShell(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _homeNavigatorKey,
              routes: [
                GoRoute(
                  path: RouteNames.home,
                  pageBuilder: (context, state) =>
                      _softPage(const HomeScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _exploreNavigatorKey,
              routes: [
                GoRoute(
                  path: RouteNames.explore,
                  pageBuilder: (context, state) =>
                      _softPage(const ExploreScreen()),
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _guideNavigatorKey,
              routes: [
                GoRoute(
                  path: RouteNames.guide,
                  pageBuilder: (context, state) => _softPage(
                    GuideScreen(
                      initialPrompt: state.uri.queryParameters['prompt'],
                    ),
                  ),
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _profileNavigatorKey,
              routes: [
                GoRoute(
                  path: RouteNames.profile,
                  pageBuilder: (context, state) =>
                      _softPage(const ProfileScreen()),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: RouteNames.globalSearch,
          pageBuilder: (context, state) =>
              _softPage(const GlobalSearchScreen()),
        ),
        GoRoute(
          path: RouteNames.editProfile,
          pageBuilder: (context, state) => _softPage(const EditProfileScreen()),
        ),
        GoRoute(
          path: RouteNames.feedback,
          pageBuilder: (context, state) => _softPage(const FeedbackScreen()),
        ),
        GoRoute(
          path: RouteNames.tpmAbout,
          pageBuilder: (context, state) => _softPage(const TpmAboutScreen()),
        ),
        GoRoute(
          path: RouteNames.sensor,
          pageBuilder: (context, state) => _softPage(const SensorHubScreen()),
        ),
        GoRoute(
          path: '${RouteNames.destination}/:id',
          pageBuilder: (context, state) => _softPage(
            DestinationDetailScreen(
              destinationId: state.pathParameters['id']!,
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.converter,
          pageBuilder: (context, state) => _softPage(
            ConverterScreen(
              initialMode: state.uri.queryParameters['tab'] == 'time'
                  ? 'time'
                  : 'currency',
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.game,
          pageBuilder: (context, state) => _softPage(const MiniGameScreen()),
        ),
        GoRoute(
          path: RouteNames.favorites,
          pageBuilder: (context, state) => _softPage(const FavoritesScreen()),
        ),
      ],
    );
  }
}

CustomTransitionPage<void> _softPage(Widget child) {
  return CustomTransitionPage<void>(
    child: child,
    transitionDuration: const Duration(milliseconds: 240),
    reverseTransitionDuration: const Duration(milliseconds: 180),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.025),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

class _MainShell extends StatelessWidget {
  const _MainShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: GlobalSensorLayer(
        child: Stack(
          children: [
            Positioned.fill(child: navigationShell),
            FloatingTabBar(
              currentIndex: _shellIndexToNavIndex(navigationShell.currentIndex),
              onTap: (index) {
                final branchIndex = _navIndexToShellIndex(index);
                if (branchIndex == null) {
                  if (index == 4) context.push(RouteNames.feedback);
                  return;
                }

                navigationShell.goBranch(
                  branchIndex,
                  initialLocation: branchIndex == navigationShell.currentIndex,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  int _shellIndexToNavIndex(int shellIndex) {
    switch (shellIndex) {
      case 0:
        return 0;
      case 1:
        return 1;
      case 2:
        return 2;
      case 3:
        return 3;
      default:
        return 0;
    }
  }

  int? _navIndexToShellIndex(int navIndex) {
    switch (navIndex) {
      case 0:
        return 0;
      case 1:
        return 1;
      case 2:
        return 2;
      case 3:
        return 3;
      default:
        return null;
    }
  }
}
