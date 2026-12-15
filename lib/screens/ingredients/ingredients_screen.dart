import 'package:material_ui/material_ui.dart';

import '../../core/constants.dart';
import '../../data/dummy_ingredients_data.dart';
import '../../widgets/food_photo.dart';
import '../../widgets/ingredient_form_sheet.dart';

/// Halaman Bahan Saya / Insert Bahan sesuai desain `figma/Insert Bahan Page.png`
/// menggunakan state lokal/dummy (CRUD lokal + rekomendasi ringkas).
class IngredientsScreen extends StatefulWidget {
  const IngredientsScreen({super.key});

  @override
  State<IngredientsScreen> createState() => _IngredientsScreenState();
}

class _IngredientsScreenState extends State<IngredientsScreen> {
  static const _collapsedLimit = 5;

  final _searchController = TextEditingController();
  late List<DummyIngredientItem> _items;
  String _query = '';
  String _selectedCategory = 'Semua';
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _items = List<DummyIngredientItem>.from(
      DummyIngredientsData.initialItems(),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DummyIngredientItem> get _filteredItems {
    final normalized = _query.trim().toLowerCase();
    return _items.where((item) {
      if (_selectedCategory != 'Semua' && item.category != _selectedCategory) {
        return false;
      }
      if (normalized.isNotEmpty) {
        final inName = item.name.toLowerCase().contains(normalized);
        final inUnit = item.unit.toLowerCase().contains(normalized);
        final inCat = item.category.toLowerCase().contains(normalized);
        if (!inName && !inUnit && !inCat) return false;
      }
      return true;
    }).toList();
  }

  Set<String> get _ownedIngredientNames =>
      _items.map((e) => e.name.trim().toLowerCase()).toSet();

  List<_CookableMatch> get _cookableMatches {
    final owned = _ownedIngredientNames;
    final matches = DummyIngredientsData.cookableRecipes.map((recipe) {
      final missing = recipe.requiredIngredients
          .where((req) => !owned.contains(req.trim().toLowerCase()))
          .toList();
      final total = recipe.requiredIngredients.length;
      final score = total == 0
          ? 0
          : (((total - missing.length) / total) * 100).round();
      return _CookableMatch(recipe: recipe, matchPercent: score, missing: missing);
    }).toList();

    matches.sort((a, b) {
      final byScore = b.matchPercent.compareTo(a.matchPercent);
      if (byScore != 0) return byScore;
      return a.missing.length.compareTo(b.missing.length);
    });
    return matches;
  }

  Future<void> _openIngredientForm({DummyIngredientItem? editingItem}) async {
    final result = await showModalBottomSheet<DummyIngredientItem>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusXL),
        ),
      ),
      builder: (_) => IngredientFormSheet(initialItem: editingItem),
    );

    if (result == null || !mounted) return;

    setState(() {
      if (editingItem == null) {
        _items.insert(0, result);
      } else {
        final idx = _items.indexWhere((i) => i.id == editingItem.id);
        if (idx != -1) {
          _items[idx] = result;
        }
      }
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            editingItem == null
                ? '${result.name} (${result.quantityLabel}) ditambahkan.'
                : '${result.name} (${result.quantityLabel}) diperbarui.',
          ),
        ),
      );
  }

  void _deleteItem(DummyIngredientItem item) {
    final removedIndex = _items.indexWhere((i) => i.id == item.id);
    if (removedIndex == -1) return;

    setState(() {
      _items.removeAt(removedIndex);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${item.name} dihapus dari daftar bahan.'),
          action: SnackBarAction(
            label: 'Urungkan',
            textColor: AppColors.blush,
            onPressed: () {
              if (!mounted) return;
              setState(() {
                final targetIdx = removedIndex.clamp(0, _items.length);
                _items.insert(targetIdx, item);
              });
            },
          ),
        ),
      );
  }

  void _openRecipePreview(_CookableMatch match) {
    final owned = _ownedIngredientNames;
    showModalBottomSheet<void>(
      context: context,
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
                      size: 64,
                      imageUrl: match.recipe.imageUrl,
                      fallbackColor: match.recipe.fallbackColor,
                      fallbackIcon: match.recipe.icon,
                      ringColor: AppColors.primary,
                      ringWidth: 2,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            match.recipe.title,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Cocok ${match.matchPercent}% • ${match.recipe.cookTimeMinutes} mnt',
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  match.recipe.description,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    height: 1.4,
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
                        'Status Bahan Resep',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final ing in match.recipe.requiredIngredients)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            children: [
                              Icon(
                                owned.contains(ing.trim().toLowerCase())
                                    ? Icons.check_circle_rounded
                                    : Icons.radio_button_unchecked_rounded,
                                size: 16,
                                color: owned.contains(ing.trim().toLowerCase())
                                    ? AppColors.primary
                                    : AppColors.textSecondary,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ing,
                                  style: TextStyle(
                                    color:
                                        owned.contains(ing.trim().toLowerCase())
                                            ? AppColors.textPrimary
                                            : AppColors.textSecondary,
                                    fontSize: 13,
                                    fontWeight:
                                        owned.contains(ing.trim().toLowerCase())
                                            ? FontWeight.w600
                                            : FontWeight.w400,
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
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    child: const Text('Tutup'),
                  ),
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
    final filtered = _filteredItems;
    final hasMore = filtered.length > _collapsedLimit;
    final visibleItems = (!_isExpanded && hasMore)
        ? filtered.take(_collapsedLimit).toList()
        : filtered;
    final remainingCount = filtered.length - _collapsedLimit;
    final recommendations = _cookableMatches;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2.2),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.28),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          tooltip: 'Tambah bahan',
          elevation: 0,
          onPressed: () => _openIngredientForm(),
          child: const Icon(Icons.add_rounded, size: 32),
        ),
      ),
      body: Column(
        children: [
          // Header Maroon melengkung sesuai Insert Bahan Page.png
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bahan Saya',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Total ${_items.length} bahan tersedia',
                      style: TextStyle(
                        color: AppColors.blush.withValues(alpha: 0.95),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Konten scrollable
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 96),
              children: [
                // Search Bar
                _IngredientsSearchBar(
                  controller: _searchController,
                  hasQuery: _query.isNotEmpty,
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                ),
                const SizedBox(height: 12),

                // Chip Filter Kategori
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: DummyIngredientsData.categories.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = DummyIngredientsData.categories[index];
                      final isSelected = category == _selectedCategory;
                      return Material(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.chipDark,
                        borderRadius: BorderRadius.circular(7),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _selectedCategory = category;
                              _isExpanded = false;
                            });
                          },
                          borderRadius: BorderRadius.circular(7),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12.5,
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
                const SizedBox(height: 16),

                // Daftar Bahan atau Empty State Filter
                if (visibleItems.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.blush,
                      borderRadius: BorderRadius.circular(AppSizes.radiusL),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.kitchen_outlined,
                          size: 40,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Bahan tidak ditemukan',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Coba ubah pencarian/kategori atau tambahkan bahan baru.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _query = '';
                              _selectedCategory = 'Semua';
                            });
                          },
                          child: const Text('Reset Filter'),
                        ),
                      ],
                    ),
                  )
                else ...[
                  for (var i = 0; i < visibleItems.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    _IngredientItemCard(
                      item: visibleItems[i],
                      onEdit: () =>
                          _openIngredientForm(editingItem: visibleItems[i]),
                      onDelete: () => _deleteItem(visibleItems[i]),
                    ),
                  ],

                  // Tombol Expand / Collapse "Selengkapnya (X bahan lainnya)"
                  if (hasMore) ...[
                    const SizedBox(height: 12),
                    _ExpandIngredientsButton(
                      isExpanded: _isExpanded,
                      remainingCount: remainingCount,
                      onTap: () => setState(() => _isExpanded = !_isExpanded),
                    ),
                  ],
                ],

                const SizedBox(height: 24),

                // Section: Yang Anda Bisa Buat
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    const Expanded(
                      child: Text(
                        'Yang Anda Bisa Buat',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      'Dari bahan di kulkas',
                      style: TextStyle(
                        color: AppColors.textSecondary.withValues(alpha: 0.9),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < recommendations.length; i++) ...[
                  if (i > 0) const SizedBox(height: 10),
                  _CookableRecipeCard(
                    match: recommendations[i],
                    onOpenRecipe: () => _openRecipePreview(recommendations[i]),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CookableMatch {
  const _CookableMatch({
    required this.recipe,
    required this.matchPercent,
    required this.missing,
  });

  final DummyCookableRecipe recipe;
  final int matchPercent;
  final List<String> missing;
}

class _IngredientsSearchBar extends StatelessWidget {
  const _IngredientsSearchBar({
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
      borderSide: const BorderSide(color: AppColors.textPrimary, width: 1.2),
    );

    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: 'Cari bahan di kulkas...',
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
                icon: const Icon(Icons.close_rounded, color: AppColors.primary),
              )
            : const Icon(
                Icons.search_rounded,
                color: AppColors.textPrimary,
                size: 22,
              ),
      ),
    );
  }
}

class _IngredientItemCard extends StatelessWidget {
  const _IngredientItemCard({
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  final DummyIngredientItem item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 8, 12),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.quantityLabel,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit ${item.name}',
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit_outlined,
              color: AppColors.primary,
              size: 20,
            ),
            visualDensity: VisualDensity.compact,
          ),
          IconButton(
            tooltip: 'Hapus ${item.name}',
            onPressed: onDelete,
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: AppColors.primary,
              size: 20,
            ),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}

class _ExpandIngredientsButton extends StatelessWidget {
  const _ExpandIngredientsButton({
    required this.isExpanded,
    required this.remainingCount,
    required this.onTap,
  });

  final bool isExpanded;
  final int remainingCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = isExpanded
        ? 'Tampilkan lebih sedikit'
        : 'Selengkapnya ($remainingCount bahan lainnya)';

    return Material(
      color: AppColors.blush.withValues(alpha: 0.72),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.45),
              width: 1.1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                color: AppColors.primary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CookableRecipeCard extends StatelessWidget {
  const _CookableRecipeCard({
    required this.match,
    required this.onOpenRecipe,
  });

  final _CookableMatch match;
  final VoidCallback onOpenRecipe;

  @override
  Widget build(BuildContext context) {
    final ingredientsText = match.recipe.requiredIngredients.take(3).join(', ');
    final matchHint = match.missing.isEmpty
        ? 'Cocok 100%'
        : 'Cocok ${match.matchPercent}% • kurang ${match.missing.length}';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          FoodPhotoCircle(
            size: 56,
            imageUrl: match.recipe.imageUrl,
            fallbackColor: match.recipe.fallbackColor,
            fallbackIcon: match.recipe.icon,
            ringColor: AppColors.primary,
            ringWidth: 1.8,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  match.recipe.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  ingredientsText,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11.5,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  matchHint,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(99),
            child: InkWell(
              onTap: onOpenRecipe,
              borderRadius: BorderRadius.circular(99),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                child: Text(
                  'Lihat Resep',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
