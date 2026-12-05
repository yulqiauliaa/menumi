import 'package:material_ui/material_ui.dart';

/// Konfigurasi aplikasi. Nilai rahasia/URL dibaca dari --dart-define
/// (lihat env.example.json dan README.md), jadi tidak ikut ter-commit.
class AppConstants {
  AppConstants._();

  static const appName = 'Menumi';

  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const privacyPolicyUrl = String.fromEnvironment('PRIVACY_POLICY_URL');
  static const deleteAccountUrl = String.fromEnvironment('DELETE_ACCOUNT_URL');

  /// Satuan yang tersedia di dropdown form bahan.
  static const units = [
    'butir',
    'buah',
    'siung',
    'batang',
    'lembar',
    'ikat',
    'gr',
    'kg',
    'ml',
    'liter',
    'sdm',
    'sdt',
    'piring',
    'bungkus',
    'potong',
    'ekor',
  ];

  /// Bahan yang dianggap selalu tersedia saat menghitung rekomendasi.
  static const alwaysAvailableIngredients = {
    'garam',
    'air',
    'minyak goreng',
    'gula',
  };

  static const minPasswordLength = 6;

  static void ensureConfigured() {
    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
      throw StateError(
        'SUPABASE_URL / SUPABASE_ANON_KEY belum diisi. '
        'Jalankan: flutter run --dart-define-from-file=env.json',
      );
    }
  }
}

class AppColors {
  AppColors._();

  static const primary = Color(0xFF2E7D32);
  static const secondary = Color(0xFFFFA726);
  static const background = Color(0xFFF7F8F5);
  static const surface = Colors.white;
  static const textPrimary = Color(0xFF1F2A1F);
  static const textSecondary = Color(0xFF6B756B);
  static const error = Color(0xFFD32F2F);
  static const border = Color(0xFFE0E4DC);
}

class AppSizes {
  AppSizes._();

  static const paddingS = 8.0;
  static const paddingM = 16.0;
  static const paddingL = 24.0;
  static const radius = 12.0;
  static const buttonHeight = 52.0;
}
