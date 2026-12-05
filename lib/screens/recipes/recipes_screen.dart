import 'package:material_ui/material_ui.dart';

import '../../widgets/empty_state.dart';

/// Placeholder Fase 1. Daftar, detail, dan rekomendasi resep
/// dikerjakan di Fase 3.
class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resep')),
      body: const EmptyState(
        icon: Icons.menu_book_outlined,
        title: 'Resep segera hadir',
        message: 'Di sini kamu akan melihat resep yang cocok dengan bahanmu.',
      ),
    );
  }
}
