import 'package:authy_sim/core/network/app_bootstrap_provider.dart';
import 'package:authy_sim/core/services/session_provider.dart';
import 'package:authy_sim/core/services/type_of_user_provider.dart';
import 'package:authy_sim/features/auth/presentation/login/login_page.dart';
import 'package:authy_sim/features/auth/presentation/register/register_page.dart';
import 'package:authy_sim/features/dashboard/presentation/dashboard_page.dart';
import 'package:authy_sim/shared/ui/bootstrap_error_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:authy_sim/shared/ui/splash_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(appBootstrapProvider);

  return GoRouter(
    initialLocation: '/login',

    redirect: (context, state) {
      final bool logged = authState.asData?.value.logged ?? false;

      final loc = state.matchedLocation;

      final publicRoutes = ['/login', '/register', '/', '/splash'];

      // Usuario NO logueado
      if (!logged && !publicRoutes.contains(loc)) {
        return '/login';
      }

      // Usuario logueado no debe ver login/register
      if (logged && (loc == '/login' || loc == '/register')) {
        return '/user/home';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) {
          return authState.when(
            loading: () => const SplashPage(),
            error: (_, __) => const BootstrapErrorPage(),
            data: (auth) {
              if (auth.logged) return const PlaceholderWidget("User Home Page");
              return LoginPage();
            },
          );
        },
      ),
      GoRoute(path: '/login', builder: (context, state) => LoginPage()),

      GoRoute(path: '/register', builder: (context, state) => RegisterPage()),
      ShellRoute(
        builder: (context, state, child) {
          final title = _getTitleFor(state.matchedLocation);

          return Scaffold(
            appBar: AppBar(
              title: Text(title),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),

            body: child,

            bottomNavigationBar: FutureBuilder(
              future: ref.read(sessionServiceProvider).getUserType(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox(height: 65);
                }

                final role = snapshot.data;
                final items = <_NavItem>[
                  _NavItem(
                    label: "Inicio",
                    icon: Icons.home,
                    location: "/user/home",
                  ),
                ];

                // ---- ITEMS OPCIONALES POR ROL ----
                if (role == "ADMIN") {
                  items.add(
                    _NavItem(
                      label: "Inicio",
                      icon: Icons.group_add,
                      location: "/user/home",
                    ),
                  );
                }

                if (role == "ADMIN") {
                  items.insert(
                    0,
                    _NavItem(
                      label: "Dashboard",
                      icon: Icons.dashboard,
                      location: "/admin/dashboard",
                    ),
                  );
                }

                // ---- LOGOUT SIEMPRE AL FINAL ----
                items.add(
                  _NavItem(
                    label: "Salir",
                    icon: Icons.logout,
                    location: "/logout",
                  ),
                );

                final currentIndex = items.indexWhere(
                  (i) => i.location == state.matchedLocation,
                );

                return NavigationBar(
                  height: 65,
                  selectedIndex: currentIndex >= 0 ? currentIndex : 0,
                  backgroundColor: Colors.white,
                  indicatorColor: Colors.blue.shade100,
                  elevation: 12,
                  labelBehavior:
                      NavigationDestinationLabelBehavior.onlyShowSelected,

                  onDestinationSelected: (index) async {
                    final item = items[index];

                    if (item.location == "/logout") {
                      final s = ref.read(sessionServiceProvider);
                      await s.logout();

                      ref.invalidate(userTypeProvider);
                      ref.invalidate(appBootstrapProvider);

                      if (!context.mounted) return;
                      context.go('/login');
                      return;
                    }

                    context.go(item.location);
                  },

                  destinations: [
                    for (final item in items)
                      NavigationDestination(
                        icon: Icon(item.icon),
                        label: item.label,
                      ),
                  ],
                );
              },
            ),
          );
        },
        routes: [
          GoRoute(
            path: "/user/home",
            builder: (context, state) => const DashboardPage(),
          ),
        ],
      ),
    ],
  );
});

String _getTitleFor(String location) {
  switch (location) {
    case '/login':
      return 'Iniciar Sesión';
    case '/register':
      return 'Registrar Cuenta';
    case '/user/home':
      return 'Home';
    case '/admin/dashboard':
      return 'Panel de Administración';
    default:
      return '';
  }
}

// -------- WIDGET TEMPORAL PARA RUTAS QUE AÚN NO ESTÁN IMPLEMENTADAS --------
class PlaceholderWidget extends StatelessWidget {
  final String text;
  const PlaceholderWidget(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(text, style: const TextStyle(fontSize: 22)));
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final String location;

  _NavItem({required this.label, required this.icon, required this.location});
}
