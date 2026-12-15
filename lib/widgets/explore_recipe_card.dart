import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../data/dummy_explore_data.dart';

/// Kartu resep grid 2 kolom untuk Explore Page sesuai desain `Explore Page.png`
/// dengan foto penuh, gradasi overlay maroon di bawah, judul putih, dan info ringkas.
class ExploreRecipeCard extends StatelessWidget {
  const ExploreRecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
  });

  final ExploreRecipeItem recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.blush,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _RecipeCardImage(
              imageUrl: recipe.imageUrl,
              fallbackColor: recipe.fallbackColor,
              fallbackIcon: recipe.icon,
            ),

            // Gradasi maroon di bagian bawah agar teks judul terbaca tajam
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.35, 0.72, 1.0],
                  colors: [
                    Colors.transparent,
                    AppColors.accent.withValues(alpha: 0.42),
                    AppColors.primary.withValues(alpha: 0.94),
                  ],
                ),
              ),
            ),

            // Badge waktu masak & kecocokan ringkas di sudut kanan atas
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.schedule_rounded,
                      size: 11,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      '${recipe.cookTimeMinutes} mnt',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Judul resep & detail ringkas di bagian bawah kartu
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    recipe.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Cocok ${recipe.matchPercent}% • ${recipe.servings} porsi',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppColors.blush.withValues(alpha: 0.95),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecipeCardImage extends StatelessWidget {
  const _RecipeCardImage({
    required this.fallbackColor,
    required this.fallbackIcon,
    this.imageUrl,
  });

  final String? imageUrl;
  final Color fallbackColor;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    Widget fallback() {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.lerp(fallbackColor, Colors.white, 0.28) ?? fallbackColor,
              fallbackColor,
              Color.lerp(fallbackColor, Colors.black, 0.2) ?? fallbackColor,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Icon(
              fallbackIcon,
              size: 46,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ),
      );
    }

    if (imageUrl == null || imageUrl!.isEmpty) {
      return fallback();
    }

    return Image.network(
      imageUrl!,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => fallback(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return fallback();
      },
    );
  }
}
