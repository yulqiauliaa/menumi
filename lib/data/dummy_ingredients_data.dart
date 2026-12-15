import 'package:material_ui/material_ui.dart';

/// Model bahan makanan dummy untuk halaman Bahan Saya.
class DummyIngredientItem {
  const DummyIngredientItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.category,
  });

  final String id;
  final String name;
  final double quantity;
  final String unit;
  final String category;

  String get quantityLabel {
    final qtyText = quantity == quantity.roundToDouble()
        ? quantity.toInt().toString()
        : quantity.toString();
    return '$qtyText $unit';
  }

  DummyIngredientItem copyWith({
    String? id,
    String? name,
    double? quantity,
    String? unit,
    String? category,
  }) {
    return DummyIngredientItem(
      id: id ?? this.id,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      category: category ?? this.category,
    );
  }
}

/// Model resep rekomendasi ringkas untuk section "Yang Anda Bisa Buat".
class DummyCookableRecipe {
  const DummyCookableRecipe({
    required this.id,
    required this.title,
    required this.requiredIngredients,
    required this.cookTimeMinutes,
    required this.description,
    required this.fallbackColor,
    required this.icon,
    this.imageUrl,
  });

  final String id;
  final String title;
  final List<String> requiredIngredients;
  final int cookTimeMinutes;
  final String description;
  final Color fallbackColor;
  final IconData icon;
  final String? imageUrl;
}

/// Data awal statis/dummy untuk halaman Bahan Saya (sesuai `Insert Bahan Page.png`).
class DummyIngredientsData {
  DummyIngredientsData._();

  static const categories = <String>[
    'Semua',
    'Protein',
    'Sayuran',
    'Bumbu',
    'Karbohidrat',
    'Lainnya',
  ];

  static const editableCategories = <String>[
    'Protein',
    'Sayuran',
    'Bumbu',
    'Karbohidrat',
    'Lainnya',
  ];

  static List<DummyIngredientItem> initialItems() => const [
        DummyIngredientItem(
          id: 'ing-1',
          name: 'Telur Ayam',
          quantity: 5,
          unit: 'butir',
          category: 'Protein',
        ),
        DummyIngredientItem(
          id: 'ing-2',
          name: 'Bawang Merah',
          quantity: 5,
          unit: 'siung',
          category: 'Bumbu',
        ),
        DummyIngredientItem(
          id: 'ing-3',
          name: 'Nasi Putih',
          quantity: 2,
          unit: 'piring',
          category: 'Karbohidrat',
        ),
        DummyIngredientItem(
          id: 'ing-4',
          name: 'Dada Ayam',
          quantity: 500,
          unit: 'gr',
          category: 'Protein',
        ),
        DummyIngredientItem(
          id: 'ing-5',
          name: 'Bawang Putih',
          quantity: 4,
          unit: 'siung',
          category: 'Bumbu',
        ),
        DummyIngredientItem(
          id: 'ing-6',
          name: 'Tomat',
          quantity: 3,
          unit: 'buah',
          category: 'Sayuran',
        ),
        DummyIngredientItem(
          id: 'ing-7',
          name: 'Wortel',
          quantity: 2,
          unit: 'buah',
          category: 'Sayuran',
        ),
        DummyIngredientItem(
          id: 'ing-8',
          name: 'Kecap Manis',
          quantity: 5,
          unit: 'sdm',
          category: 'Bumbu',
        ),
        DummyIngredientItem(
          id: 'ing-9',
          name: 'Tempe',
          quantity: 1,
          unit: 'potong',
          category: 'Protein',
        ),
        DummyIngredientItem(
          id: 'ing-10',
          name: 'Kentang',
          quantity: 3,
          unit: 'buah',
          category: 'Karbohidrat',
        ),
        DummyIngredientItem(
          id: 'ing-11',
          name: 'Daun Bawang',
          quantity: 2,
          unit: 'batang',
          category: 'Sayuran',
        ),
        DummyIngredientItem(
          id: 'ing-12',
          name: 'Tahu Putih',
          quantity: 4,
          unit: 'potong',
          category: 'Protein',
        ),
      ];

  static const cookableRecipes = <DummyCookableRecipe>[
    DummyCookableRecipe(
      id: 'cook-1',
      title: 'Nasi Goreng Telur',
      requiredIngredients: [
        'Telur Ayam',
        'Nasi Putih',
        'Bawang Merah',
        'Kecap Manis',
      ],
      cookTimeMinutes: 15,
      description:
          'Nasi goreng rumahan gurih dengan telur orak-arik dan aroma bawang merah tumis.',
      fallbackColor: Color(0xFFB5651D),
      icon: Icons.rice_bowl_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=300&q=75',
    ),
    DummyCookableRecipe(
      id: 'cook-2',
      title: 'Ayam Pulen Bumbu',
      requiredIngredients: ['Dada Ayam', 'Bawang Putih', 'Tomat'],
      cookTimeMinutes: 25,
      description:
          'Dada ayam lembut dimasak dengan bumbu bawang putih dan tomat segar yang gurih.',
      fallbackColor: Color(0xFFA04000),
      icon: Icons.lunch_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=300&q=75',
    ),
    DummyCookableRecipe(
      id: 'cook-3',
      title: 'Sup Kentang Wortel',
      requiredIngredients: ['Kentang', 'Wortel', 'Bawang Putih', 'Daun Bawang'],
      cookTimeMinutes: 20,
      description:
          'Sup bening hangat dengan kentang empuk, wortel manis, dan taburan daun bawang.',
      fallbackColor: Color(0xFF5D7B4D),
      icon: Icons.soup_kitchen_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=300&q=75',
    ),
    DummyCookableRecipe(
      id: 'cook-4',
      title: 'Tempe Orek Kecap',
      requiredIngredients: [
        'Tempe',
        'Bawang Merah',
        'Bawang Putih',
        'Kecap Manis',
      ],
      cookTimeMinutes: 15,
      description:
          'Potongan tempe goreng kering ditumis dengan kecap manis dan irisan bawang harum.',
      fallbackColor: Color(0xFF7B3F1D),
      icon: Icons.set_meal_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=300&q=75',
    ),
  ];
}
