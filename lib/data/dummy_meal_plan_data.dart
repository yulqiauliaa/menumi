import 'package:material_ui/material_ui.dart';

/// Slot waktu makan harian.
enum MealSlotType {
  breakfast('Sarapan', '08.00'),
  lunch('Makan Siang', '12.30'),
  dinner('Makan Malam', '19.00');

  const MealSlotType(this.label, this.defaultTime);

  final String label;
  final String defaultTime;
}

/// Pilihan resep dummy yang dapat dijadwalkan ke Meal Plan.
class MealPlanRecipeOption {
  const MealPlanRecipeOption({
    required this.id,
    required this.title,
    required this.cookTimeMinutes,
    required this.fallbackColor,
    required this.icon,
    this.imageUrl,
  });

  final String id;
  final String title;
  final int cookTimeMinutes;
  final Color fallbackColor;
  final IconData icon;
  final String? imageUrl;
}

/// Item jadwal makan dummy pada tanggal & slot tertentu.
class DummyMealPlanEntry {
  const DummyMealPlanEntry({
    required this.id,
    required this.dateKey,
    required this.slot,
    required this.recipe,
    required this.scheduledTime,
  });

  final String id;
  final String dateKey; // format yyyy-MM-dd
  final MealSlotType slot;
  final MealPlanRecipeOption recipe;
  final String scheduledTime;
}

/// Kumpulan data awal statis/dummy untuk halaman Rencana Makan (`Jadwal Page.png`).
class DummyMealPlanData {
  DummyMealPlanData._();

  /// Minggu default yang sesuai dengan mockup Figma (Sen 7 - Min 13 Desember 2026).
  static final DateTime initialWeekStart = DateTime(2026, 12, 7);
  static final DateTime initialSelectedDate = DateTime(2026, 12, 12);

  static String formatDateKey(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  static const timeOptionsBySlot = <MealSlotType, List<String>>{
    MealSlotType.breakfast: ['06.30', '07.00', '07.30', '08.00', '08.30'],
    MealSlotType.lunch: ['11.30', '12.00', '12.30', '13.00', '13.30'],
    MealSlotType.dinner: ['18.00', '18.30', '19.00', '19.30', '20.00'],
  };

  static const recipeOptions = <MealPlanRecipeOption>[
    MealPlanRecipeOption(
      id: 'mp-r1',
      title: 'Nasi Goreng Telur',
      cookTimeMinutes: 15,
      fallbackColor: Color(0xFFB5651D),
      icon: Icons.rice_bowl_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=300&q=75',
    ),
    MealPlanRecipeOption(
      id: 'mp-r2',
      title: 'Ayam Pulen Chicken Bumbu',
      cookTimeMinutes: 25,
      fallbackColor: Color(0xFFA04000),
      icon: Icons.lunch_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=300&q=75',
    ),
    MealPlanRecipeOption(
      id: 'mp-r3',
      title: 'Soto Ayam Kuah Bening',
      cookTimeMinutes: 30,
      fallbackColor: Color(0xFFD4AC0D),
      icon: Icons.soup_kitchen_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=300&q=75',
    ),
    MealPlanRecipeOption(
      id: 'mp-r4',
      title: 'Tempe Orek Kecap',
      cookTimeMinutes: 15,
      fallbackColor: Color(0xFF7B3F1D),
      icon: Icons.set_meal_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=300&q=75',
    ),
    MealPlanRecipeOption(
      id: 'mp-r5',
      title: 'Omelette Sayur Keju',
      cookTimeMinutes: 10,
      fallbackColor: Color(0xFFD68C2E),
      icon: Icons.egg_alt_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=300&q=75',
    ),
    MealPlanRecipeOption(
      id: 'mp-r6',
      title: 'Sup Kentang Wortel',
      cookTimeMinutes: 20,
      fallbackColor: Color(0xFF5D7B4D),
      icon: Icons.ramen_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=300&q=75',
    ),
  ];

  static List<DummyMealPlanEntry> initialEntries() => [
        // Sab 12 Desember 2026 (persis sesuai mockup Jadwal Page.png)
        DummyMealPlanEntry(
          id: 'mp-1',
          dateKey: '2026-12-12',
          slot: MealSlotType.breakfast,
          recipe: recipeOptions[0],
          scheduledTime: '08.00',
        ),
        DummyMealPlanEntry(
          id: 'mp-2',
          dateKey: '2026-12-12',
          slot: MealSlotType.lunch,
          recipe: recipeOptions[1],
          scheduledTime: '12.30',
        ),
        // Jum 11 Desember 2026
        DummyMealPlanEntry(
          id: 'mp-3',
          dateKey: '2026-12-11',
          slot: MealSlotType.breakfast,
          recipe: recipeOptions[4],
          scheduledTime: '07.30',
        ),
        DummyMealPlanEntry(
          id: 'mp-4',
          dateKey: '2026-12-11',
          slot: MealSlotType.dinner,
          recipe: recipeOptions[2],
          scheduledTime: '19.00',
        ),
        // Min 13 Desember 2026
        DummyMealPlanEntry(
          id: 'mp-5',
          dateKey: '2026-12-13',
          slot: MealSlotType.lunch,
          recipe: recipeOptions[3],
          scheduledTime: '12.00',
        ),
      ];
}
