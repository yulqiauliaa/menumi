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

  // Palet utama Figma MenuMi (Maroon - Krem Hangat - Blush)
  static const primary = Color(0xFF600008); // Maroon utama
  static const primaryDark = Color(0xFF470006); // Maroon gelap (header/pressed)
  static const accent = Color(0xFFC31E39); // Aksen crimson/rose (border foto)
  static const blush = Color(0xFFECCAC5); // Kartu pink pastel / blush
  static const secondary = blush;
  static const background = Color(0xFFF5EBDC); // Krem hangat (latar halaman)
  static const navBackground = Color(0xFFF3E6D3); // Latar bottom navigation
  static const surface = Colors.white; // Input field & pill tidak terpilih
  static const chipDark = Color(0xFF3E3B3B); // Chip filter gelap (Figma)
  static const textPrimary = Color(0xFF3B1215); // Teks utama harmonis maroon
  static const textSecondary = Color(0xFF735B5B); // Teks sekunder / hint
  static const error = Color(0xFFC62828); // Merah error / hapus akun
  static const border = Color(0xFFD9B8B2); // Garis tepi lembut bernuansa blush
}

class AppSizes {
  AppSizes._();

  static const paddingXS = 4.0;
  static const paddingS = 8.0;
  static const paddingM = 16.0;
  static const paddingL = 24.0;
  static const radiusS = 8.0;
  static const radius = 14.0;
  static const radiusL = 20.0;
  static const radiusXL = 28.0;
  static const buttonHeight = 52.0;
}
