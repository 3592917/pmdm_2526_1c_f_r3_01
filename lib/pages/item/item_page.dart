import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ItemPage extends StatefulWidget {
  final int id;

  const ItemPage({super.key, required this.id});

  @override
  State<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends State<ItemPage> {
  //
  // Actions
  //

  void _close() {
    // TODO PMDM 08: Volver a la anterior
    context.go('/items');
  }

  //
  // Build
  //

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Item Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Item Page: ${widget.id}'),
            ElevatedButton(onPressed: _close, child: Text('Cerrar')),
          ],
        ),
      ),
    );
  }
}
