import 'package:material_ui/material_ui.dart';

/// Jenis shortcut kategori lingkaran di Explore Page.
enum ExploreShortcutType {
  readyFromPantry,
  quickUnder20,
  budgetKos,
  weeklyFavorite,
}

/// Model shortcut kategori lingkaran di Explore Page.
class ExploreShortcut {
  const ExploreShortcut({
    required this.type,
    required this.label,
    required this.fallbackColor,
    required this.icon,
    this.imageUrl,
  });

  final ExploreShortcutType type;
  final String label;
  final Color fallbackColor;
  final IconData icon;
  final String? imageUrl;
}

/// Model resep dummy untuk katalog Explore Page.
class ExploreRecipeItem {
  const ExploreRecipeItem({
    required this.id,
    required this.title,
    required this.sectionTitle,
    required this.cookTimeMinutes,
    required this.servings,
    required this.matchPercent,
    required this.description,
    required this.tags,
    required this.shortcuts,
    required this.ingredientsPreview,
    required this.fallbackColor,
    required this.icon,
    this.imageUrl,
  });

  final String id;
  final String title;
  final String sectionTitle;
  final int cookTimeMinutes;
  final int servings;
  final int matchPercent;
  final String description;
  final List<String> tags;
  final List<ExploreShortcutType> shortcuts;
  final List<String> ingredientsPreview;
  final Color fallbackColor;
  final IconData icon;
  final String? imageUrl;
}

/// Kumpulan data statis/dummy untuk halaman Explore (sesuai `Explore Page.png`).
class DummyExploreData {
  DummyExploreData._();

  static const filterTags = <String>[
    'Makanan Diet',
    'Menu Kentang',
    'Menu Wortel',
    'Snack',
    'Tinggi Protein',
  ];

  static const shortcuts = <ExploreShortcut>[
    ExploreShortcut(
      type: ExploreShortcutType.readyFromPantry,
      label: 'Siap Masak dari\nBahanmu',
      fallbackColor: Color(0xFFB5651D),
      icon: Icons.kitchen_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=260&q=75',
    ),
    ExploreShortcut(
      type: ExploreShortcutType.quickUnder20,
      label: 'Cepat & Praktis\n(< 20 Menit)',
      fallbackColor: Color(0xFF9E2A2B),
      icon: Icons.timer_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=260&q=75',
    ),
    ExploreShortcut(
      type: ExploreShortcutType.budgetKos,
      label: 'Menu Hemat\nAnak Kos',
      fallbackColor: Color(0xFF7F4F24),
      icon: Icons.savings_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=260&q=75',
    ),
    ExploreShortcut(
      type: ExploreShortcutType.weeklyFavorite,
      label: 'Favorit Minggu\nIni!',
      fallbackColor: Color(0xFFC8553D),
      icon: Icons.star_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=260&q=75',
    ),
  ];

  static const sectionOrder = <String>[
    'Cobain Bikin Snack Ini!',
    'Tanpa Daging Tapi Ada Protein!',
    'Menu Hemat & Praktis Harian',
  ];

  static const recipes = <ExploreRecipeItem>[
    // Section 1: Cobain Bikin Snack Ini!
    ExploreRecipeItem(
      id: 'exp-1',
      title: 'Puding Coklat Rumahan',
      sectionTitle: 'Cobain Bikin Snack Ini!',
      cookTimeMinutes: 15,
      servings: 4,
      matchPercent: 85,
      description:
          'Puding coklat lembut dengan rasa kakao kaya, cocok untuk camilan dingin di rumah.',
      tags: ['Snack'],
      shortcuts: [
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.weeklyFavorite,
      ],
      ingredientsPreview: [
        'Bubuk agar-agar coklat',
        'Susu cair',
        'Gula pasir',
        'Coklat bubuk',
      ],
      fallbackColor: Color(0xFF5C2C1D),
      icon: Icons.cake_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1563805042-7684c019e1cb?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-2',
      title: 'Sosis Solo Gurih',
      sectionTitle: 'Cobain Bikin Snack Ini!',
      cookTimeMinutes: 30,
      servings: 6,
      matchPercent: 80,
      description:
          'Kulit dadar lembut berisi suwiran ayam berbumbu rempah, digoreng keemasan.',
      tags: ['Snack', 'Tinggi Protein'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.weeklyFavorite,
      ],
      ingredientsPreview: [
        'Dada ayam suwir',
        'Telur ayam',
        'Tepung terigu',
        'Bawang putih & ketumbar',
      ],
      fallbackColor: Color(0xFFB5651D),
      icon: Icons.bakery_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-3',
      title: 'Arancini Keju Renyah',
      sectionTitle: 'Cobain Bikin Snack Ini!',
      cookTimeMinutes: 25,
      servings: 4,
      matchPercent: 90,
      description:
          'Bola-bola nasi gurih isi keju leleh berbalut tepung roti renyah. Cocok untuk olah nasi sisa.',
      tags: ['Snack', 'Menu Kentang'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.budgetKos,
      ],
      ingredientsPreview: [
        'Nasi putih hangat',
        'Telur ayam',
        'Keju potong dadu',
        'Tepung panir',
      ],
      fallbackColor: Color(0xFFC97B2B),
      icon: Icons.rice_bowl_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1541592106381-b31e9677c0e5?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-4',
      title: 'Pie Susu Lembut',
      sectionTitle: 'Cobain Bikin Snack Ini!',
      cookTimeMinutes: 35,
      servings: 8,
      matchPercent: 75,
      description:
          'Kulit pie tipis renyah dengan isian fla susu manis yang halus dan wangi vanila.',
      tags: ['Snack'],
      shortcuts: [ExploreShortcutType.weeklyFavorite],
      ingredientsPreview: [
        'Tepung terigu',
        'Margarin',
        'Kuning telur',
        'Susu kental manis',
      ],
      fallbackColor: Color(0xFFD98E32),
      icon: Icons.cookie_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1519915028121-7d3463d20b13?auto=format&fit=crop&w=500&q=80',
    ),

    // Section 2: Tanpa Daging Tapi Ada Protein!
    ExploreRecipeItem(
      id: 'exp-5',
      title: 'Tempe Bacem Manis',
      sectionTitle: 'Tanpa Daging Tapi Ada Protein!',
      cookTimeMinutes: 30,
      servings: 4,
      matchPercent: 95,
      description:
          'Tempe ungkep bumbu ketumbar, gula merah, dan kecap hingga meresap lalu digoreng sebentar.',
      tags: ['Tinggi Protein', 'Makanan Diet'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.budgetKos,
      ],
      ingredientsPreview: [
        'Tempe 1 papan',
        'Bawang merah & putih',
        'Kecap manis',
        'Daun salam & ketumbar',
      ],
      fallbackColor: Color(0xFF7B3F1D),
      icon: Icons.set_meal_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-6',
      title: 'Tahu Walik Crispy',
      sectionTitle: 'Tanpa Daging Tapi Ada Protein!',
      cookTimeMinutes: 15,
      servings: 3,
      matchPercent: 90,
      description:
          'Tahu pong dibalik dengan isian adonan tapioka gurih daun bawang, renyah di luar kenyal di dalam.',
      tags: ['Snack', 'Tinggi Protein'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.budgetKos,
      ],
      ingredientsPreview: [
        'Tahu pong',
        'Tepung tapioka',
        'Daun bawang',
        'Bawang putih halus',
      ],
      fallbackColor: Color(0xFFB86B35),
      icon: Icons.tapas_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-7',
      title: 'Susu Kedelai Hangat',
      sectionTitle: 'Tanpa Daging Tapi Ada Protein!',
      cookTimeMinutes: 20,
      servings: 3,
      matchPercent: 70,
      description:
          'Minuman tinggi protein nabati beraroma pandan yang segar diminum hangat atau dingin.',
      tags: ['Makanan Diet', 'Tinggi Protein'],
      shortcuts: [
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.weeklyFavorite,
      ],
      ingredientsPreview: [
        'Kacang kedelai rendam',
        'Air matang',
        'Daun pandan',
        'Sedikit gula',
      ],
      fallbackColor: Color(0xFFC29B6B),
      icon: Icons.local_cafe_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1550583724-b2692b85b150?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-8',
      title: 'Omelette Sayur Keju',
      sectionTitle: 'Tanpa Daging Tapi Ada Protein!',
      cookTimeMinutes: 10,
      servings: 2,
      matchPercent: 95,
      description:
          'Telur dadar tebal lembut berisi wortel parut, daun bawang, dan taburan keju gurih.',
      tags: ['Makanan Diet', 'Menu Wortel', 'Tinggi Protein'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.budgetKos,
        ExploreShortcutType.weeklyFavorite,
      ],
      ingredientsPreview: [
        'Telur ayam 3 butir',
        'Wortel parut',
        'Bawang merah iris',
        'Saus tomat / sambal',
      ],
      fallbackColor: Color(0xFFD68C2E),
      icon: Icons.egg_alt_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=500&q=80',
    ),

    // Section 3: Menu Hemat & Praktis Harian
    ExploreRecipeItem(
      id: 'exp-9',
      title: 'Sup Kentang Wortel Bening',
      sectionTitle: 'Menu Hemat & Praktis Harian',
      cookTimeMinutes: 18,
      servings: 3,
      matchPercent: 85,
      description:
          'Kuah bening hangat dengan potongan kentang empuk, wortel manis, dan seledri segar.',
      tags: ['Makanan Diet', 'Menu Kentang', 'Menu Wortel'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.budgetKos,
      ],
      ingredientsPreview: [
        'Kentang 2 buah',
        'Wortel 2 buah',
        'Bawang putih geprek',
        'Daun bawang & seledri',
      ],
      fallbackColor: Color(0xFF5D7B4D),
      icon: Icons.soup_kitchen_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=500&q=80',
    ),
    ExploreRecipeItem(
      id: 'exp-10',
      title: 'Perkedel Kentang Gurih',
      sectionTitle: 'Menu Hemat & Praktis Harian',
      cookTimeMinutes: 20,
      servings: 4,
      matchPercent: 88,
      description:
          'Kentang tumbuk berbumbu bawang goreng dan pala, dibalut kocokan telur lalu digoreng.',
      tags: ['Menu Kentang', 'Snack'],
      shortcuts: [
        ExploreShortcutType.readyFromPantry,
        ExploreShortcutType.quickUnder20,
        ExploreShortcutType.budgetKos,
      ],
      ingredientsPreview: [
        'Kentang 3 buah',
        'Telur ayam 1 butir',
        'Bawang merah goreng',
        'Seledri cincang',
      ],
      fallbackColor: Color(0xFFA66E38),
      icon: Icons.dinner_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1518013431117-eb1465fa5752?auto=format&fit=crop&w=500&q=80',
    ),
  ];
}
