import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pmdm_2526_1c_f_r3_01/pages/home/home_page.dart';
import 'package:pmdm_2526_1c_f_r3_01/pages/item/item_page.dart';
import 'package:pmdm_2526_1c_f_r3_01/pages/items/items_page.dart';
import 'package:pmdm_2526_1c_f_r3_01/pages/profile/profile_page.dart';

/* TODO PMDM 02: Crea la siguiente configuración de rutas para go_router:
  + => MyHomePage (ruta inicial)
      + => ProfilePage
      + => ItemsPage
          + => ItemPage
*/

final _router = GoRouter(
  initialLocation: '/home',
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      name: 'profile',
      path: '/profile',
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      name: 'items',
      path: '/items',
      builder: (context, state) => const ItemsPage(),
      routes: [
        GoRoute(
          name: 'item',
          path: ':id',
          builder: (context, state) =>
              ItemPage(id: int.parse(state.pathParameters['id'] ?? '0')),
        ),
      ],
    ),
    GoRoute(
      name: 'home',
      path: '/home',
      builder: (context, state) => const MyHomePage(),
    )
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO PMDM 03: Modifica MaterialApp para que use la configuración del TODO 02
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _router,
    );
  }
}
