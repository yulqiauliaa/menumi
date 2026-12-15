import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../core/constants.dart';
import '../../data/dummy_meal_plan_data.dart';
import '../../widgets/add_meal_plan_sheet.dart';
import '../../widgets/food_photo.dart';

/// Halaman Rencana Makan / Meal Plan sesuai desain `figma/Jadwal Page.png`
/// menggunakan state lokal/dummy (pilih hari, tambah menu, dan hapus item).
class MealPlanScreen extends StatefulWidget {
  const MealPlanScreen({super.key});

  @override
  State<MealPlanScreen> createState() => _MealPlanScreenState();
}

class _MealPlanScreenState extends State<MealPlanScreen> {
  static const _shortDays = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
  static const _fullDays = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];
  static const _months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  late DateTime _weekStart;
  late DateTime _selectedDate;
  late List<DummyMealPlanEntry> _entries;

  @override
  void initState() {
    super.initState();
    _weekStart = DummyMealPlanData.initialWeekStart;
    _selectedDate = DummyMealPlanData.initialSelectedDate;
    _entries = List<DummyMealPlanEntry>.from(
      DummyMealPlanData.initialEntries(),
    );
  }

  List<DateTime> get _weekDates =>
      List.generate(7, (i) => _weekStart.add(Duration(days: i)));

  String get _selectedDateKey => DummyMealPlanData.formatDateKey(_selectedDate);

  String _monthYearLabel(DateTime date) =>
      '${_months[date.month - 1]} ${date.year}';

  String _fullDateLabel(DateTime date) =>
      '${_fullDays[date.weekday - 1]}, ${date.day} ${_months[date.month - 1]} ${date.year}';

  bool _hasMealsOnDate(DateTime date) {
    final key = DummyMealPlanData.formatDateKey(date);
    return _entries.any((e) => e.dateKey == key);
  }

  List<DummyMealPlanEntry> _entriesForSlot(MealSlotType slot) {
    return _entries
        .where((e) => e.dateKey == _selectedDateKey && e.slot == slot)
        .toList();
  }

  void _shiftWeek(int weekDelta) {
    setState(() {
      _weekStart = _weekStart.add(Duration(days: 7 * weekDelta));
      _selectedDate = _selectedDate.add(Duration(days: 7 * weekDelta));
    });
  }

  Future<void> _openAddMenuSheet(MealSlotType slot) async {
    final created = await showModalBottomSheet<DummyMealPlanEntry>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusXL),
        ),
      ),
      builder: (_) => AddMealPlanSheet(
        dateKey: _selectedDateKey,
        dateLabel: _fullDateLabel(_selectedDate),
        initialSlot: slot,
      ),
    );

    if (created == null || !mounted) return;

    setState(() {
      _entries.add(created);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${created.recipe.title} dijadwalkan untuk ${created.slot.label} (${created.scheduledTime}).',
          ),
        ),
      );
  }

  void _deleteEntry(DummyMealPlanEntry entry) {
    final removedIndex = _entries.indexWhere((e) => e.id == entry.id);
    if (removedIndex == -1) return;

    setState(() {
      _entries.removeAt(removedIndex);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${entry.recipe.title} dihapus dari ${entry.slot.label}.'),
          action: SnackBarAction(
            label: 'Urungkan',
            textColor: AppColors.blush,
            onPressed: () {
              if (!mounted) return;
              setState(() {
                final target = removedIndex.clamp(0, _entries.length);
                _entries.insert(target, entry);
              });
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final weekDates = _weekDates;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
          children: [
            // Header: Rencana Makan + Bulan/Tahun (dengan navigasi minggu halus)
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Expanded(
                  child: Text(
                    'Rencana Makan',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Minggu sebelumnya',
                  onPressed: () => _shiftWeek(-1),
                  icon: const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
                Text(
                  _monthYearLabel(_selectedDate),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  tooltip: 'Minggu berikutnya',
                  onPressed: () => _shiftWeek(1),
                  icon: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Pemilih Minggu (Sen - Min)
            Row(
              children: [
                for (var i = 0; i < weekDates.length; i++) ...[
                  if (i > 0) const SizedBox(width: 6),
                  Expanded(
                    child: _WeekDayPill(
                      dayShort: _shortDays[weekDates[i].weekday - 1],
                      dayNumber: weekDates[i].day,
                      isSelected:
                          DummyMealPlanData.formatDateKey(weekDates[i]) ==
                          _selectedDateKey,
                      hasMeals: _hasMealsOnDate(weekDates[i]),
                      onTap: () => setState(() => _selectedDate = weekDates[i]),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),

            // 3 Slot Waktu Makan: Sarapan, Makan Siang, Makan Malam
            for (final slot in MealSlotType.values) ...[
              _MealSlotSection(
                slot: slot,
                entries: _entriesForSlot(slot),
                onAddTap: () => _openAddMenuSheet(slot),
                onDeleteEntry: _deleteEntry,
              ),
              const SizedBox(height: 22),
            ],
          ],
        ),
      ),
    );
  }
}

class _WeekDayPill extends StatelessWidget {
  const _WeekDayPill({
    required this.dayShort,
    required this.dayNumber,
    required this.isSelected,
    required this.hasMeals,
    required this.onTap,
  });

  final String dayShort;
  final int dayNumber;
  final bool isSelected;
  final bool hasMeals;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? null
                : Border.all(
                    color: AppColors.border.withValues(alpha: 0.4),
                  ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                dayShort,
                maxLines: 1,
                style: TextStyle(
                  color: isSelected
                      ? AppColors.blush
                      : AppColors.textPrimary.withValues(alpha: 0.8),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$dayNumber',
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 4.5,
                height: 4.5,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: hasMeals
                      ? (isSelected ? AppColors.blush : AppColors.primary)
                      : Colors.transparent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealSlotSection extends StatelessWidget {
  const _MealSlotSection({
    required this.slot,
    required this.entries,
    required this.onAddTap,
    required this.onDeleteEntry,
  });

  final MealSlotType slot;
  final List<DummyMealPlanEntry> entries;
  final VoidCallback onAddTap;
  final ValueChanged<DummyMealPlanEntry> onDeleteEntry;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          slot.label,
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        if (entries.isEmpty)
          _DashedEmptySlotCard(
            buttonLabel: '+ Tambah Menu ${slot.label}',
            onTap: onAddTap,
          )
        else ...[
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            _ScheduledMealCard(
              entry: entries[i],
              onDelete: () => onDeleteEntry(entries[i]),
            ),
          ],
        ],
      ],
    );
  }
}

class _ScheduledMealCard extends StatelessWidget {
  const _ScheduledMealCard({
    required this.entry,
    required this.onDelete,
  });

  final DummyMealPlanEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          FoodPhotoCircle(
            size: 56,
            imageUrl: entry.recipe.imageUrl,
            fallbackColor: entry.recipe.fallbackColor,
            fallbackIcon: entry.recipe.icon,
            ringColor: AppColors.primary,
            ringWidth: 1.8,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.recipe.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.schedule_outlined,
                      size: 14,
                      color: AppColors.textPrimary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${entry.recipe.cookTimeMinutes} mnt',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            entry.scheduledTime,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 2),
          IconButton(
            tooltip: 'Hapus ${entry.recipe.title}',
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

class _DashedEmptySlotCard extends StatelessWidget {
  const _DashedEmptySlotCard({
    required this.buttonLabel,
    required this.onTap,
  });

  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedRoundedRectPainter(
        color: AppColors.primary.withValues(alpha: 0.45),
        radius: 18,
      ),
      child: Container(
        width: double.infinity,
        height: 92,
        decoration: BoxDecoration(
          color: AppColors.blush.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(99),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(99),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Text(
                  buttonLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedRoundedRectPainter extends CustomPainter {
  const _DashedRoundedRectPainter({
    required this.color,
    required this.radius,
  });

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);

    const dashWidth = 6.0;
    const dashSpace = 4.5;

    for (final ui.PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRoundedRectPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
