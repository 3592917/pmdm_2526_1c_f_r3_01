import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  //
  // Actions
  //

  void _goToItem() {
    // TODO PMDM 07: Ir ItemPage pasándo 13 como valor para el id
    context.go('/items/13');
  }

  //
  // Build
  //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Items Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: _goToItem,
              child: Text('Ir a item'),
            ),
          ],
        ),
      ),
    );
  }
}
