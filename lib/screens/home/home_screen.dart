import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app_router.dart';
import '../../core/constants.dart';
import '../../data/dummy_home_data.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/food_photo.dart';

/// Halaman Home sesuai desain `figma/Home Page.png` dengan data dummy/statis.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _initialHeroIndex = 2;

  late final PageController _heroPageController;
  int _activeHeroIndex = _initialHeroIndex;

  @override
  void initState() {
    super.initState();
    _heroPageController = PageController(
      initialPage: _initialHeroIndex,
      viewportFraction: 0.56,
    );
  }

  @override
  void dispose() {
    _heroPageController.dispose();
    super.dispose();
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 11) return 'Selamat Pagi';
    if (hour < 15) return 'Selamat Siang';
    if (hour < 18) return 'Selamat Sore';
    return 'Selamat Malam';
  }

  void _goToHeroPage(int targetIndex) {
    final total = DummyHomeData.heroRecipes.length;
    final wrapped = (targetIndex % total + total) % total;
    _heroPageController.animateToPage(
      wrapped,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  void _showComingSoon(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final displayName =
        auth.displayName.trim().isEmpty ? 'Wahyu Bubut' : auth.displayName;
    final initial = displayName[0].toUpperCase();
    final today = DateFormat('EEEE, d MMMM y', 'id_ID').format(DateTime.now());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _HomeHeader(
                greeting: _greeting(),
                todayLabel: today,
                displayName: displayName,
                avatarInitial: initial,
                onNotificationTap: () =>
                    _showComingSoon('Belum ada notifikasi pengingat hari ini.'),
                onAvatarTap: () => context.go(AppRoutes.profile),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppSizes.radiusXL),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Center(
                      child: Container(
                        width: 112,
                        height: 3.5,
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Section 1: Hero Rekomendasi
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Mau Makan Apa Hari Ini?',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _HeroRecommendationCard(
                      controller: _heroPageController,
                      activeIndex: _activeHeroIndex,
                      recipes: DummyHomeData.heroRecipes,
                      onPageChanged: (index) {
                        setState(() => _activeHeroIndex = index);
                      },
                      onPrevious: () => _goToHeroPage(_activeHeroIndex - 1),
                      onNext: () => _goToHeroPage(_activeHeroIndex + 1),
                      onCardTap: (recipe) => _showComingSoon(
                        '${recipe.title} • kecocokan bahan ${recipe.matchPercent}%',
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Section 2: Rencana Makan Hari Ini
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Lihat Rencana Makanmu Hari ini!',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 82,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: DummyHomeData.todaySchedule.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final slot = DummyHomeData.todaySchedule[index];
                          return _HourlyMealSlotCard(
                            slot: slot,
                            onTap: () => context.go(AppRoutes.mealPlan),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Section 3: Kartu Sorotan Resep
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _FeaturedRecipeCard(
                        recipe: DummyHomeData.featuredRecipe,
                        onOpenRecipe: () => context.go(AppRoutes.recipes),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Section 4 & 5: Koleksi Resep Pilihan
                    for (final collection in DummyHomeData.collections) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          collection.heading,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _RecipeCollectionBanner(
                          collection: collection,
                          onOpenAll: () => context.go(AppRoutes.recipes),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.greeting,
    required this.todayLabel,
    required this.displayName,
    required this.avatarInitial,
    required this.onNotificationTap,
    required this.onAvatarTap,
  });

  final String greeting;
  final String todayLabel;
  final String displayName;
  final String avatarInitial;
  final VoidCallback onNotificationTap;
  final VoidCallback onAvatarTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 16, 22),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              tooltip: 'Notifikasi',
              onPressed: onNotificationTap,
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Colors.white,
                size: 26,
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      greeting,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      todayLabel,
                      style: TextStyle(
                        color: AppColors.blush.withValues(alpha: 0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: onAvatarTap,
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.blush,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.85),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      avatarInitial,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroRecommendationCard extends StatelessWidget {
  const _HeroRecommendationCard({
    required this.controller,
    required this.activeIndex,
    required this.recipes,
    required this.onPageChanged,
    required this.onPrevious,
    required this.onNext,
    required this.onCardTap,
  });

  final PageController controller;
  final int activeIndex;
  final List<HomeHeroRecipe> recipes;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final ValueChanged<HomeHeroRecipe> onCardTap;

  @override
  Widget build(BuildContext context) {
    final current = recipes[activeIndex];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(26),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const SizedBox(height: 18),
          SizedBox(
            height: 196,
            child: PageView.builder(
              controller: controller,
              itemCount: recipes.length,
              onPageChanged: onPageChanged,
              itemBuilder: (context, index) {
                final item = recipes[index];
                final isSelected = index == activeIndex;

                return GestureDetector(
                  onTap: () => onCardTap(item),
                  child: Center(
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOut,
                      scale: isSelected ? 1.0 : 0.62,
                      child: FoodPhotoCircle(
                        size: 182,
                        imageUrl: item.imageUrl,
                        fallbackColor: item.accentColor,
                        fallbackIcon: item.icon,
                        ringColor: AppColors.accent,
                        ringWidth: 5,
                        showInnerWhiteRim: true,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),

          // Navigasi panah kiri - titik indikator - panah kanan
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TriangleArrowButton(
                direction: _ArrowDirection.left,
                tooltip: 'Resep sebelumnya',
                onTap: onPrevious,
              ),
              const SizedBox(width: 14),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(recipes.length, (i) {
                  final active = i == activeIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4.5),
                    width: active ? 10 : 8.5,
                    height: active ? 10 : 8.5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active ? AppColors.primary : AppColors.background,
                    ),
                  );
                }),
              ),
              const SizedBox(width: 14),
              _TriangleArrowButton(
                direction: _ArrowDirection.right,
                tooltip: 'Resep berikutnya',
                onTap: onNext,
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Judul & info singkat resep aktif
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 0, 26, 22),
            child: Column(
              children: [
                Text(
                  current.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 18.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _RecipeInfoLine(
                        label: 'Bahan Utama: ',
                        value: current.mainIngredients,
                      ),
                      const SizedBox(height: 3),
                      _RecipeInfoLine(
                        label: 'Total Kalori: ',
                        value: current.caloriesText,
                      ),
                      const SizedBox(height: 3),
                      _RecipeInfoLine(
                        label: 'Cocok Untuk: ',
                        value: current.suitableFor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeInfoLine extends StatelessWidget {
  const _RecipeInfoLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 12,
          height: 1.4,
        ),
        children: [
          TextSpan(
            text: label,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

enum _ArrowDirection { left, right }

class _TriangleArrowButton extends StatelessWidget {
  const _TriangleArrowButton({
    required this.direction,
    required this.tooltip,
    required this.onTap,
  });

  final _ArrowDirection direction;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkResponse(
        onTap: onTap,
        radius: 22,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: SizedBox(
            width: 24,
            height: 22,
            child: CustomPaint(
              painter: _ChevronArrowPainter(
                isLeft: direction == _ArrowDirection.left,
                color: AppColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChevronArrowPainter extends CustomPainter {
  const _ChevronArrowPainter({required this.isLeft, required this.color});

  final bool isLeft;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    if (isLeft) {
      path
        ..moveTo(size.width * 0.12, size.height * 0.5)
        ..lineTo(size.width * 0.88, size.height * 0.08)
        ..lineTo(size.width * 0.66, size.height * 0.5)
        ..lineTo(size.width * 0.88, size.height * 0.92)
        ..close();
    } else {
      path
        ..moveTo(size.width * 0.88, size.height * 0.5)
        ..lineTo(size.width * 0.12, size.height * 0.08)
        ..lineTo(size.width * 0.34, size.height * 0.5)
        ..lineTo(size.width * 0.12, size.height * 0.92)
        ..close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ChevronArrowPainter oldDelegate) {
    return oldDelegate.isLeft != isLeft || oldDelegate.color != color;
  }
}

class _HourlyMealSlotCard extends StatelessWidget {
  const _HourlyMealSlotCard({
    required this.slot,
    required this.onTap,
  });

  final HomeScheduleSlot slot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final filled = slot.isFilled;

    return Material(
      color: filled ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 72,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: filled
                ? null
                : Border.all(
                    color: AppColors.border.withValues(alpha: 0.45),
                  ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                slot.time,
                maxLines: 1,
                style: TextStyle(
                  color: filled ? Colors.white : AppColors.textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                filled ? slot.mealTitle! : 'Kosong',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: filled ? AppColors.blush : AppColors.textSecondary,
                  fontSize: 11.5,
                  fontWeight: filled ? FontWeight.w500 : FontWeight.w400,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturedRecipeCard extends StatelessWidget {
  const _FeaturedRecipeCard({
    required this.recipe,
    required this.onOpenRecipe,
  });

  final HomeFeaturedRecipe recipe;
  final VoidCallback onOpenRecipe;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FoodPhotoCircle(
            size: 76,
            imageUrl: recipe.imageUrl,
            fallbackColor: recipe.accentColor,
            fallbackIcon: recipe.icon,
            ringColor: AppColors.background,
            ringWidth: 2,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text.rich(
                  TextSpan(
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 11.5,
                      height: 1.35,
                    ),
                    children: [
                      TextSpan(text: '${recipe.description} '),
                      TextSpan(
                        text: recipe.highlightNote,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: _CompactMaroonButton(
                    label: 'Lihat Resep',
                    onTap: onOpenRecipe,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeCollectionBanner extends StatelessWidget {
  const _RecipeCollectionBanner({
    required this.collection,
    required this.onOpenAll,
  });

  final HomeRecipeCollection collection;
  final VoidCallback onOpenAll;

  @override
  Widget build(BuildContext context) {
    const thumbSize = 44.0;
    const overlapStep = 23.0;
    const badgeSize = 46.0;
    final thumbs = collection.thumbs;
    final stackWidth = (thumbs.length * overlapStep) + badgeSize;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: stackWidth,
                height: badgeSize,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    for (var i = 0; i < thumbs.length; i++)
                      Positioned(
                        left: i * overlapStep,
                        child: FoodPhotoCircle(
                          size: thumbSize,
                          imageUrl: thumbs[i].imageUrl,
                          fallbackColor: thumbs[i].color,
                          fallbackIcon: thumbs[i].icon,
                          ringColor: AppColors.background,
                          ringWidth: 1.5,
                        ),
                      ),
                    Positioned(
                      left: thumbs.length * overlapStep,
                      child: Container(
                        width: badgeSize,
                        height: badgeSize,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            collection.extraCountLabel,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          _CompactMaroonButton(
            label: 'Selengkapnya',
            onTap: onOpenAll,
          ),
        ],
      ),
    );
  }
}

class _CompactMaroonButton extends StatelessWidget {
  const _CompactMaroonButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(7),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
