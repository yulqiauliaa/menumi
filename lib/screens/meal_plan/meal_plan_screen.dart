import 'package:material_ui/material_ui.dart';

import '../../widgets/empty_state.dart';

/// Placeholder Fase 1. Jadwal makan dikerjakan di Fase 3.
class MealPlanScreen extends StatelessWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meal Plan')),
      body: const EmptyState(
        icon: Icons.calendar_month_outlined,
        title: 'Belum ada jadwal makan',
        message: 'Jadwalkan resep untuk sarapan, makan siang, dan makan malam.',
      ),
    );
  }
}
