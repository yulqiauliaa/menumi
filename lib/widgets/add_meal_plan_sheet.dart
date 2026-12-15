import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../data/dummy_meal_plan_data.dart';
import 'food_photo.dart';

/// Bottom sheet dummy untuk menambahkan resep ke slot waktu makan & tanggal terpilih.
class AddMealPlanSheet extends StatefulWidget {
  const AddMealPlanSheet({
    super.key,
    required this.dateKey,
    required this.dateLabel,
    required this.initialSlot,
  });

  final String dateKey;
  final String dateLabel;
  final MealSlotType initialSlot;

  @override
  State<AddMealPlanSheet> createState() => _AddMealPlanSheetState();
}

class _AddMealPlanSheetState extends State<AddMealPlanSheet> {
  late MealSlotType _selectedSlot;
  late String _selectedTime;
  late MealPlanRecipeOption _selectedRecipe;

  @override
  void initState() {
    super.initState();
    _selectedSlot = widget.initialSlot;
    _selectedTime = widget.initialSlot.defaultTime;
    _selectedRecipe = DummyMealPlanData.recipeOptions.first;
  }

  void _onSlotChanged(MealSlotType slot) {
    setState(() {
      _selectedSlot = slot;
      _selectedTime = slot.defaultTime;
    });
  }

  void _submit() {
    final entry = DummyMealPlanEntry(
      id: 'mp-${DateTime.now().microsecondsSinceEpoch}',
      dateKey: widget.dateKey,
      slot: _selectedSlot,
      recipe: _selectedRecipe,
      scheduledTime: _selectedTime,
    );
    Navigator.of(context).pop(entry);
  }

  @override
  Widget build(BuildContext context) {
    final timeChoices =
        DummyMealPlanData.timeOptionsBySlot[_selectedSlot] ?? const ['12.00'];

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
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
            Text(
              'Tambah Menu ${_selectedSlot.label}',
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.dateLabel,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 14),

            // Pilihan Slot Waktu Makan
            Row(
              children: [
                for (var i = 0; i < MealSlotType.values.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _SlotChoiceChip(
                      label: MealSlotType.values[i].label,
                      selected: _selectedSlot == MealSlotType.values[i],
                      onTap: () => _onSlotChanged(MealSlotType.values[i]),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),

            // Pilihan Jam Makan
            const Text(
              'Pilih Jam',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: timeChoices.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final time = timeChoices[index];
                  final selected = time == _selectedTime;
                  return Material(
                    color: selected ? AppColors.primary : AppColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      onTap: () => setState(() => _selectedTime = time),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: selected
                              ? null
                              : Border.all(color: AppColors.border),
                        ),
                        child: Center(
                          child: Text(
                            time,
                            style: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : AppColors.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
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

            // Daftar Resep Dummy yang Dapat Dipilih
            const Text(
              'Pilih Resep',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: DummyMealPlanData.recipeOptions.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final recipe = DummyMealPlanData.recipeOptions[index];
                  final selected = recipe.id == _selectedRecipe.id;
                  return Material(
                    color: selected
                        ? AppColors.blush
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      onTap: () => setState(() => _selectedRecipe = recipe),
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : AppColors.border.withValues(alpha: 0.7),
                            width: selected ? 1.6 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            FoodPhotoCircle(
                              size: 42,
                              imageUrl: recipe.imageUrl,
                              fallbackColor: recipe.fallbackColor,
                              fallbackIcon: recipe.icon,
                              ringColor: AppColors.primary,
                              ringWidth: 1.4,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    recipe.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${recipe.cookTimeMinutes} mnt',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              selected
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.border,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Simpan'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SlotChoiceChip extends StatelessWidget {
  const _SlotChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.chipDark,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
