import 'package:material_ui/material_ui.dart';

import '../../widgets/empty_state.dart';

/// Placeholder Fase 1. CRUD My Ingredients dikerjakan di Fase 2.
class IngredientsScreen extends StatelessWidget {
  const IngredientsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bahan Saya')),
      body: const EmptyState(
        icon: Icons.kitchen_outlined,
        title: 'Belum ada bahan',
        message: 'Fitur menambah dan mengelola bahan segera hadir.',
      ),
    );
  }
}
