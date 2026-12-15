import 'package:material_ui/material_ui.dart';

import '../../core/constants.dart';
import '../../data/dummy_explore_data.dart';
import '../../widgets/explore_recipe_card.dart';
import '../../widgets/food_photo.dart';

enum _ExploreSortMode { recommended, fastest, highestMatch }

/// Halaman Explore / Daftar Resep sesuai desain `figma/Explore Page.png`
/// menggunakan data dummy/statis dengan pencarian & filter lokal.
class RecipesScreen extends StatefulWidget {
  const RecipesScreen({super.key});

  @override
  State<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends State<RecipesScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String? _selectedTag;
  ExploreShortcutType? _selectedShortcut;
  _ExploreSortMode _sortMode = _ExploreSortMode.recommended;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _hasActiveFilter =>
      _query.trim().isNotEmpty ||
      _selectedTag != null ||
      _selectedShortcut != null ||
      _sortMode != _ExploreSortMode.recommended;

  List<ExploreRecipeItem> get _filteredRecipes {
    final normalizedQuery = _query.trim().toLowerCase();

    final matches = DummyExploreData.recipes.where((recipe) {
      if (_selectedTag != null && !recipe.tags.contains(_selectedTag)) {
        return false;
      }
      if (_selectedShortcut != null &&
          !recipe.shortcuts.contains(_selectedShortcut)) {
        return false;
      }
      if (normalizedQuery.isNotEmpty) {
        final inTitle = recipe.title.toLowerCase().contains(normalizedQuery);
        final inDesc =
            recipe.description.toLowerCase().contains(normalizedQuery);
        final inTags = recipe.tags.any(
          (t) => t.toLowerCase().contains(normalizedQuery),
        );
        final inIngredients = recipe.ingredientsPreview.any(
          (i) => i.toLowerCase().contains(normalizedQuery),
        );
        if (!inTitle && !inDesc && !inTags && !inIngredients) {
          return false;
        }
      }
      return true;
    }).toList();

    switch (_sortMode) {
      case _ExploreSortMode.recommended:
        break;
      case _ExploreSortMode.fastest:
        matches.sort(
          (a, b) => a.cookTimeMinutes.compareTo(b.cookTimeMinutes),
        );
      case _ExploreSortMode.highestMatch:
        matches.sort((a, b) => b.matchPercent.compareTo(a.matchPercent));
    }

    return matches;
  }

  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _query = '';
      _selectedTag = null;
      _selectedShortcut = null;
      _sortMode = _ExploreSortMode.recommended;
    });
  }

  void _openSortSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusL),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Urutkan Resep',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                _SortOptionTile(
                  label: 'Rekomendasi Kurasi',
                  selected: _sortMode == _ExploreSortMode.recommended,
                  onTap: () {
                    setState(() => _sortMode = _ExploreSortMode.recommended);
                    Navigator.of(sheetContext).pop();
                  },
                ),
                _SortOptionTile(
                  label: 'Waktu Masak Tercepat',
                  selected: _sortMode == _ExploreSortMode.fastest,
                  onTap: () {
                    setState(() => _sortMode = _ExploreSortMode.fastest);
                    Navigator.of(sheetContext).pop();
                  },
                ),
                _SortOptionTile(
                  label: 'Kecocokan Bahan Tertinggi',
                  selected: _sortMode == _ExploreSortMode.highestMatch,
                  onTap: () {
                    setState(() => _sortMode = _ExploreSortMode.highestMatch);
                    Navigator.of(sheetContext).pop();
                  },
                ),
                if (_hasActiveFilter) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        _resetFilters();
                      },
                      child: const Text('Reset Semua Filter'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _openRecipePreview(ExploreRecipeItem recipe) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusXL),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 48,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.accent.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    FoodPhotoCircle(
                      size: 72,
                      imageUrl: recipe.imageUrl,
                      fallbackColor: recipe.fallbackColor,
                      fallbackIcon: recipe.icon,
                      ringColor: AppColors.accent,
                      ringWidth: 3,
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
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${recipe.cookTimeMinutes} mnt • ${recipe.servings} porsi • Cocok ${recipe.matchPercent}%',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  recipe.description,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.blush,
                    borderRadius: BorderRadius.circular(AppSizes.radius),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Bahan Utama (Preview)',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final ingredient in recipe.ingredientsPreview)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                size: 15,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        child: const Text('Tutup'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Halaman detail "${recipe.title}" segera tersedia.',
                                ),
                              ),
                            );
                        },
                        child: const Text('Lihat Detail'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRecipes;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            // 1. Search bar + Tag chips + 4 Circular shortcuts
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ExploreSearchBar(
                      controller: _searchController,
                      hasQuery: _query.isNotEmpty,
                      onChanged: (value) => setState(() => _query = value),
                      onClear: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    ),
                    const SizedBox(height: 12),
                    _TagFilterRow(
                      tags: DummyExploreData.filterTags,
                      selectedTag: _selectedTag,
                      hasActiveSort: _sortMode != _ExploreSortMode.recommended,
                      onSelectTag: (tag) {
                        setState(() {
                          _selectedTag = _selectedTag == tag ? null : tag;
                        });
                      },
                      onSortTap: _openSortSheet,
                    ),
                    const SizedBox(height: 18),
                    _CategoryShortcutsRow(
                      shortcuts: DummyExploreData.shortcuts,
                      selectedType: _selectedShortcut,
                      onSelect: (type) {
                        setState(() {
                          _selectedShortcut =
                              _selectedShortcut == type ? null : type;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            // 2. Katalog Grid 2 Kolom (mode kurasi default atau mode hasil filter)
            if (_hasActiveFilter) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Menampilkan ${filtered.length} resep',
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _resetFilters,
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ),
              ),
              if (filtered.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.blush,
                        borderRadius: BorderRadius.circular(AppSizes.radiusL),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.search_off_rounded,
                            size: 46,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Resep tidak ditemukan',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Coba ubah kata kunci atau reset filter kategori.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ElevatedButton(
                            onPressed: _resetFilters,
                            child: const Text('Reset Filter'),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 28),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.96,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final recipe = filtered[index];
                        return ExploreRecipeCard(
                          recipe: recipe,
                          onTap: () => _openRecipePreview(recipe),
                        );
                      },
                      childCount: filtered.length,
                    ),
                  ),
                ),
            ] else ...[
              for (final sectionTitle in DummyExploreData.sectionOrder) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
                    child: Text(
                      sectionTitle,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 8),
                  sliver: _buildSectionGrid(sectionTitle),
                ),
              ],
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
            ],
          ],
        ),
      ),
    );
  }

  SliverGrid _buildSectionGrid(String sectionTitle) {
    final sectionItems = DummyExploreData.recipes
        .where((recipe) => recipe.sectionTitle == sectionTitle)
        .toList();

    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.96,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final recipe = sectionItems[index];
          return ExploreRecipeCard(
            recipe: recipe,
            onTap: () => _openRecipePreview(recipe),
          );
        },
        childCount: sectionItems.length,
      ),
    );
  }
}

class _ExploreSearchBar extends StatelessWidget {
  const _ExploreSearchBar({
    required this.controller,
    required this.hasQuery,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool hasQuery;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: const BorderSide(color: AppColors.textPrimary, width: 1.4),
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: 'Cari resep, mis. Puding, Tempe...',
        hintStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
        ),
        suffixIcon: hasQuery
            ? IconButton(
                tooltip: 'Hapus pencarian',
                onPressed: onClear,
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.primary,
                ),
              )
            : const Icon(
                Icons.search_rounded,
                color: AppColors.textPrimary,
                size: 24,
              ),
      ),
    );
  }
}

class _TagFilterRow extends StatelessWidget {
  const _TagFilterRow({
    required this.tags,
    required this.selectedTag,
    required this.hasActiveSort,
    required this.onSelectTag,
    required this.onSortTap,
  });

  final List<String> tags;
  final String? selectedTag;
  final bool hasActiveSort;
  final ValueChanged<String> onSelectTag;
  final VoidCallback onSortTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: tags.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final tag = tags[index];
                final selected = tag == selectedTag;
                return Material(
                  color: selected ? AppColors.primary : AppColors.chipDark,
                  borderRadius: BorderRadius.circular(7),
                  child: InkWell(
                    onTap: () => onSelectTag(tag),
                    borderRadius: BorderRadius.circular(7),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Center(
                        child: Text(
                          tag,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(width: 8),
        Tooltip(
          message: 'Urutkan resep',
          child: InkWell(
            onTap: onSortTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: SizedBox(
                width: 24,
                height: 22,
                child: CustomPaint(
                  painter: _FilterBarsPainter(
                    color: hasActiveSort
                        ? AppColors.primary
                        : AppColors.chipDark,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Ikon 3 garis filter bertingkat rata kiri sesuai desain `Explore Page.png`.
class _FilterBarsPainter extends CustomPainter {
  const _FilterBarsPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    const barHeight = 4.6;
    const radius = Radius.circular(1.8);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 1, size.width, barHeight),
        radius,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, size.height * 0.40, size.width * 0.68, barHeight),
        radius,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, size.height * 0.78, size.width * 0.40, barHeight),
        radius,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _FilterBarsPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _CategoryShortcutsRow extends StatelessWidget {
  const _CategoryShortcutsRow({
    required this.shortcuts,
    required this.selectedType,
    required this.onSelect,
  });

  final List<ExploreShortcut> shortcuts;
  final ExploreShortcutType? selectedType;
  final ValueChanged<ExploreShortcutType> onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < shortcuts.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: _ShortcutCircleItem(
              shortcut: shortcuts[i],
              isSelected: shortcuts[i].type == selectedType,
              onTap: () => onSelect(shortcuts[i].type),
            ),
          ),
        ],
      ],
    );
  }
}

class _ShortcutCircleItem extends StatelessWidget {
  const _ShortcutCircleItem({
    required this.shortcut,
    required this.isSelected,
    required this.onTap,
  });

  final ExploreShortcut shortcut;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 180),
              scale: isSelected ? 1.05 : 1.0,
              child: FoodPhotoCircle(
                size: 68,
                imageUrl: shortcut.imageUrl,
                fallbackColor: shortcut.fallbackColor,
                fallbackIcon: shortcut.icon,
                ringColor: isSelected ? AppColors.primary : AppColors.accent,
                ringWidth: isSelected ? 3.8 : 2.8,
                showInnerWhiteRim: isSelected,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              shortcut.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? AppColors.primary : AppColors.accent,
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortOptionTile extends StatelessWidget {
  const _SortOptionTile({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.primary : AppColors.textPrimary,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
      trailing: selected
          ? const Icon(Icons.check_circle_rounded, color: AppColors.primary)
          : const Icon(Icons.circle_outlined, color: AppColors.border),
      onTap: onTap,
    );
  }
}
