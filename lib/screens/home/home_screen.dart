import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/constants.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/empty_state.dart';

/// Fase 1: sapaan + placeholder. Ringkasan menu hari ini dan
/// rekomendasi teratas diisi di Fase 4.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 11) return 'Selamat pagi';
    if (hour < 15) return 'Selamat siang';
    if (hour < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  @override
  Widget build(BuildContext context) {
    final name = context.watch<AuthProvider>().displayName;
    final today = DateFormat('EEEE, d MMMM y', 'id_ID').format(DateTime.now());
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                today,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${_greeting()}, $name!',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const Expanded(
                child: EmptyState(
                  icon: Icons.restaurant,
                  title: 'Mau masak apa hari ini?',
                  message:
                      'Ringkasan menu hari ini dan rekomendasi resep akan '
                      'muncul di sini setelah kamu menambahkan bahan.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
