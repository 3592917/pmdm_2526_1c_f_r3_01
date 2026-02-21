import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'section_a_widget.dart';
import 'section_b_widget.dart';
import 'section_c_widget.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //
  //  NavigationBar
  //

  int _navigationBarIndex = 0;

  final _bodyWidgets = [
    SectionAWidget(),
    SectionBWidget(),
    SectionCWidget(),
  ];

  void _navigationBarDestinationSelected(int value) {
    // TODO PMDM 06: Al hacer click sobre un destino del NavigationBar cambiar la sección activa
    setState(() {
      _navigationBarIndex = value;
    });
  }

  //
  // Build
  //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('PMDM 2526 1C F R3 01'),
      ),
      drawer: _buildDrawer(),
      bottomNavigationBar: _buildBottomNavigationBar(),
      body: _bodyWidgets[_navigationBarIndex],
    );
  }

  Widget _buildDrawer() {
    // TODO PMDM 04: Añade un Drawer con 2 opciones: Ir a profile e Ir a items

    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Text('Drawer Header'),
          ),
          ListTile(
            title: Text('Profile'),
            onTap: () {
              context.go('/profile');
            }
          ),
          ListTile(
            title: Text('Items'),
            onTap: () {
              context.go('/items');
            }
          ),
        ],
      )
    );
  }


  Widget _buildBottomNavigationBar() {
    // TODO PMDM 05: Añade un NavigationBar con 3 destinos: Sección A, Sección B y Sección C

    return NavigationBar(
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home),
          label: 'Sección A',
        ),
        NavigationDestination(
          icon: Icon(Icons.business),
          label: 'Sección B',
        ),
        NavigationDestination(
          icon: Icon(Icons.school),
          label: 'Sección C',
        ),
        ],
      selectedIndex: _navigationBarIndex,
      onDestinationSelected: _navigationBarDestinationSelected,
      labelBehavior: .onlyShowSelected,
      indicatorColor: Theme.of(context).colorScheme.inversePrimary,
    );
  }
}
