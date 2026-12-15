import 'package:material_ui/material_ui.dart';

/// Model data dummy untuk carousel rekomendasi utama di Home.
class HomeHeroRecipe {
  const HomeHeroRecipe({
    required this.title,
    required this.mainIngredients,
    required this.caloriesText,
    required this.suitableFor,
    required this.matchPercent,
    required this.accentColor,
    required this.icon,
    this.imageUrl,
  });

  final String title;
  final String mainIngredients;
  final String caloriesText;
  final String suitableFor;
  final int matchPercent;
  final Color accentColor;
  final IconData icon;
  final String? imageUrl;
}

/// Model data dummy untuk slot jadwal makan per jam di Home.
class HomeScheduleSlot {
  const HomeScheduleSlot({
    required this.time,
    this.mealTitle,
    this.fullMealTitle,
  });

  final String time;
  final String? mealTitle;
  final String? fullMealTitle;

  bool get isFilled => mealTitle != null && mealTitle!.isNotEmpty;
}

/// Model data dummy untuk kartu resep sorotan di bawah jadwal makan.
class HomeFeaturedRecipe {
  const HomeFeaturedRecipe({
    required this.title,
    required this.description,
    required this.highlightNote,
    required this.cookTime,
    required this.accentColor,
    required this.icon,
    this.imageUrl,
  });

  final String title;
  final String description;
  final String highlightNote;
  final String cookTime;
  final Color accentColor;
  final IconData icon;
  final String? imageUrl;
}

/// Item thumbnail untuk banner koleksi resep di Home.
class HomeCollectionThumb {
  const HomeCollectionThumb({
    required this.label,
    required this.color,
    required this.icon,
    this.imageUrl,
  });

  final String label;
  final Color color;
  final IconData icon;
  final String? imageUrl;
}

/// Model data dummy untuk banner koleksi resep ("Cuma Punya Nasi?", dll.).
class HomeRecipeCollection {
  const HomeRecipeCollection({
    required this.heading,
    required this.extraCountLabel,
    required this.thumbs,
  });

  final String heading;
  final String extraCountLabel;
  final List<HomeCollectionThumb> thumbs;
}

/// Kumpulan data statis/dummy untuk halaman Home (sesuai mockup `Home Page.png`).
class DummyHomeData {
  DummyHomeData._();

  static const heroRecipes = <HomeHeroRecipe>[
    HomeHeroRecipe(
      title: 'Tumis Brokoli Bawang Putih',
      mainIngredients:
          'Brokoli segar, bawang putih cincang, saus tiram, wortel, dan wijen sangrai',
      caloriesText: '165 kkal (dengan bahan yang tersedia)',
      suitableFor: 'Makan Siang',
      matchPercent: 85,
      accentColor: Color(0xFF4F7942),
      icon: Icons.eco_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=500&q=80',
    ),
    HomeHeroRecipe(
      title: 'Nasi Goreng Telur Spesial',
      mainIngredients:
          'Nasi putih, telur ayam, bawang merah, bawang putih, kecap manis, dan daun bawang',
      caloriesText: '320 kkal (dengan bahan yang tersedia)',
      suitableFor: 'Sarapan / Makan Malam',
      matchPercent: 95,
      accentColor: Color(0xFFB5651D),
      icon: Icons.rice_bowl_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=500&q=80',
    ),
    HomeHeroRecipe(
      title: 'Ayam Pulen Chicken Bumbu',
      mainIngredients:
          'Ayam panggang, selada (romaine atau iceberg), tomat ceri, timun, wortel, dan kol ungu',
      caloriesText: '200 kkal (dengan bahan yang tersedia)',
      suitableFor: 'Sarapan',
      matchPercent: 90,
      accentColor: Color(0xFFA04000),
      icon: Icons.lunch_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=500&q=80',
    ),
    HomeHeroRecipe(
      title: 'Pasta Panggang Keju Tomat',
      mainIngredients:
          'Pasta makaroni, saus tomat rumahan, dada ayam suwir, keju parut, dan oregano',
      caloriesText: '340 kkal (dengan bahan yang tersedia)',
      suitableFor: 'Makan Siang',
      matchPercent: 75,
      accentColor: Color(0xFFC0392B),
      icon: Icons.dinner_dining_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?auto=format&fit=crop&w=500&q=80',
    ),
    HomeHeroRecipe(
      title: 'Soto Ayam Kuah Bening',
      mainIngredients:
          'Dada ayam, soun, kol iris, telur rebus, kunyit, serai, dan daun jeruk',
      caloriesText: '245 kkal (dengan bahan yang tersedia)',
      suitableFor: 'Makan Malam',
      matchPercent: 80,
      accentColor: Color(0xFFD4AC0D),
      icon: Icons.soup_kitchen_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=500&q=80',
    ),
  ];

  static const todaySchedule = <HomeScheduleSlot>[
    HomeScheduleSlot(time: '10.00'),
    HomeScheduleSlot(time: '11.00'),
    HomeScheduleSlot(
      time: '12.00',
      mealTitle: 'Bakso...',
      fullMealTitle: 'Bakso Kuah Sapi Hangat',
    ),
    HomeScheduleSlot(time: '13.00'),
    HomeScheduleSlot(time: '14.00'),
    HomeScheduleSlot(
      time: '15.00',
      mealTitle: 'Ayam...',
      fullMealTitle: 'Ayam Pulen Chicken Bumbu',
    ),
    HomeScheduleSlot(time: '18.00'),
    HomeScheduleSlot(
      time: '19.00',
      mealTitle: 'Nasgor...',
      fullMealTitle: 'Nasi Goreng Telur Spesial',
    ),
  ];

  static const featuredRecipe = HomeFeaturedRecipe(
    title: 'Bakso Daging Pilihan',
    description:
        'Resep rumahan favorit yang gurih dan kenyal. Terbuat dari daging pilihan dengan kuah kaldu hangat.',
    highlightNote: 'Cocok disantap hangat untuk makan siang praktis.',
    cookTime: '25 mnt',
    accentColor: Color(0xFF7D5A50),
    icon: Icons.ramen_dining_rounded,
    imageUrl:
        'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=400&q=80',
  );

  static const collections = <HomeRecipeCollection>[
    HomeRecipeCollection(
      heading: 'Cuma Punya Nasi? Lihat 10 Resep Ini!',
      extraCountLabel: '4+',
      thumbs: [
        HomeCollectionThumb(
          label: 'Nasi Goreng',
          color: Color(0xFFD4A373),
          icon: Icons.rice_bowl_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Nasi Bola',
          color: Color(0xFFE09F3E),
          icon: Icons.bakery_dining_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Nasi Telur',
          color: Color(0xFF8D5B4C),
          icon: Icons.egg_alt_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1525351484163-7529414344d8?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Nasi Mentega',
          color: Color(0xFFE9C46A),
          icon: Icons.breakfast_dining_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1516684732162-798a0062be99?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Nasi Panggang',
          color: Color(0xFFC8553D),
          icon: Icons.local_dining_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1536304993881-ff6e9eefa2a6?auto=format&fit=crop&w=200&q=70',
        ),
      ],
    ),
    HomeRecipeCollection(
      heading: 'Top 10 Makanan Rendah Kalori!',
      extraCountLabel: '4+',
      thumbs: [
        HomeCollectionThumb(
          label: 'Salad Sayur',
          color: Color(0xFF588157),
          icon: Icons.eco_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Tempe Panggang',
          color: Color(0xFF7F4F24),
          icon: Icons.kebab_dining_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Sup Bening',
          color: Color(0xFF6B9080),
          icon: Icons.soup_kitchen_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Tahu Kukus',
          color: Color(0xFFDDA15E),
          icon: Icons.set_meal_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=200&q=70',
        ),
        HomeCollectionThumb(
          label: 'Tumis Hijau',
          color: Color(0xFF3A5A40),
          icon: Icons.grass_rounded,
          imageUrl:
              'https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=200&q=70',
        ),
      ],
    ),
  ];
}
