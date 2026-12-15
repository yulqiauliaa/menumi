import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:menumi/core/constants.dart';
import 'package:menumi/core/theme.dart';
import 'package:menumi/models/pantry_item.dart';
import 'package:menumi/providers/auth_provider.dart';
import 'package:menumi/screens/auth/auth_validators.dart';
import 'package:menumi/screens/home/home_screen.dart';
import 'package:menumi/screens/ingredients/ingredients_screen.dart';
import 'package:menumi/screens/main_shell.dart';
import 'package:menumi/screens/meal_plan/meal_plan_screen.dart';
import 'package:menumi/screens/profile/profile_screen.dart';
import 'package:menumi/screens/recipes/recipes_screen.dart';
import 'package:menumi/widgets/menumi_logo.dart';

class _FakeAuthProvider extends ChangeNotifier implements AuthProvider {
  @override
  String get displayName => 'Wahyu Bubut';

  @override
  String get email => 'wahyu.bubut@email.com';

  @override
  bool get isLoggedIn => true;

  @override
  bool get isLoading => false;

  @override
  String? get errorMessage => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('AuthValidators', () {
    test('email kosong dan format salah ditolak', () {
      expect(AuthValidators.email(''), isNotNull);
      expect(AuthValidators.email('bukan-email'), isNotNull);
      expect(AuthValidators.email('user@mail.com'), isNull);
    });

    test('password minimal 6 karakter', () {
      expect(AuthValidators.password('12345'), isNotNull);
      expect(AuthValidators.password('123456'), isNull);
    });

    test('nama wajib diisi', () {
      expect(AuthValidators.name('  '), isNotNull);
      expect(AuthValidators.name('Yulqia'), isNull);
    });
  });

  group('PantryItem', () {
    test('nama bahan dinormalisasi ke lowercase', () {
      expect(PantryItem.normalizeName('  Bawang   Merah '), 'bawang merah');
    });

    test('label jumlah tanpa desimal yang tidak perlu', () {
      const item = PantryItem(
        id: '1',
        userId: 'u',
        name: 'telur',
        quantity: 5,
        unit: 'butir',
      );
      expect(item.quantityLabel, '5 butir');
    });
  });

  group('AppTheme Figma Palette', () {
    test('menggunakan warna Maroon, Krem Hangat, dan Blush', () {
      final theme = AppTheme.light;
      expect(AppColors.primary, const Color(0xFF600008));
      expect(AppColors.background, const Color(0xFFF5EBDC));
      expect(AppColors.blush, const Color(0xFFECCAC5));
      expect(theme.scaffoldBackgroundColor, AppColors.background);
      expect(theme.colorScheme.primary, AppColors.primary);
      expect(theme.cardTheme.color, AppColors.blush);
    });
  });

  group('UI Components (Tahap 1 & 2)', () {
    testWidgets('MenumiLogo merender aset logo.svg', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(body: Center(child: MenumiLogo())),
        ),
      );
      expect(find.byType(SvgPicture), findsOneWidget);
    });

    testWidgets(
      'MainShell menampilkan urutan tab Figma: Home, Explore, Bahan, Jadwal, Profil',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/home',
          routes: [
            StatefulShellRoute.indexedStack(
              builder: (context, state, shell) =>
                  MainShell(navigationShell: shell),
              branches: [
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/home',
                      builder: (_, _) => const Center(child: Text('TAB_HOME')),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/recipes',
                      builder: (_, _) =>
                          const Center(child: Text('TAB_EXPLORE')),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/ingredients',
                      builder: (_, _) =>
                          const Center(child: Text('TAB_BAHAN')),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/meal-plan',
                      builder: (_, _) =>
                          const Center(child: Text('TAB_JADWAL')),
                    ),
                  ],
                ),
                StatefulShellBranch(
                  routes: [
                    GoRoute(
                      path: '/profile',
                      builder: (_, _) =>
                          const Center(child: Text('TAB_PROFIL')),
                    ),
                  ],
                ),
              ],
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(
            theme: AppTheme.light,
            routerConfig: router,
            builder: (context, child) {
              // ignore: deprecated_member_use
              return MaterialUiCompatibilityBridge(child: child!);
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('TAB_HOME'), findsOneWidget);

        await tester.tap(find.byTooltip('Explore'));
        await tester.pumpAndSettle();
        expect(find.text('TAB_EXPLORE'), findsOneWidget);

        await tester.tap(find.byTooltip('Bahan'));
        await tester.pumpAndSettle();
        expect(find.text('TAB_BAHAN'), findsOneWidget);

        await tester.tap(find.byTooltip('Jadwal'));
        await tester.pumpAndSettle();
        expect(find.text('TAB_JADWAL'), findsOneWidget);

        await tester.tap(find.byTooltip('Profil'));
        await tester.pumpAndSettle();
        expect(find.text('TAB_PROFIL'), findsOneWidget);
      },
    );

    testWidgets(
      'HomeScreen menampilkan layout Figma dummy tanpa empty state kosong',
      (tester) async {
        await initializeDateFormatting('id_ID');

        await tester.pumpWidget(
          ChangeNotifierProvider<AuthProvider>(
            create: (_) => _FakeAuthProvider(),
            child: MaterialApp(
              theme: AppTheme.light,
              home: const HomeScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Wahyu Bubut'), findsOneWidget);
        expect(find.text('Mau Makan Apa Hari Ini?'), findsOneWidget);
        expect(find.text('Ayam Pulen Chicken Bumbu'), findsOneWidget);
        expect(find.text('Lihat Rencana Makanmu Hari ini!'), findsOneWidget);
        expect(find.text('12.00'), findsOneWidget);
        expect(
          find.textContaining('Ringkasan menu hari ini dan rekomendasi resep'),
          findsNothing,
        );

        // Scroll ke bawah untuk memastikan banner koleksi tampil tanpa overflow
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
        await tester.pumpAndSettle();
        expect(
          find.text('Cuma Punya Nasi? Lihat 10 Resep Ini!'),
          findsOneWidget,
        );
        expect(find.text('Top 10 Makanan Rendah Kalori!'), findsOneWidget);

        // Uji tombol panah carousel untuk berpindah resep
        await tester.drag(find.byType(CustomScrollView), const Offset(0, 500));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Resep berikutnya'));
        await tester.pumpAndSettle();
        expect(find.text('Pasta Panggang Keju Tomat'), findsOneWidget);
      },
    );

    testWidgets(
      'RecipesScreen (Explore) mendukung search, chip tag, shortcut, grid 2 kolom & tap kartu',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: const RecipesScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // Bagian utama tampil sesuai Explore Page.png
        expect(find.text('Makanan Diet'), findsOneWidget);
        expect(find.text('Menu Kentang'), findsOneWidget);
        expect(find.text('Menu Wortel'), findsOneWidget);
        expect(find.text('Siap Masak dari\nBahanmu'), findsOneWidget);
        expect(find.text('Cobain Bikin Snack Ini!'), findsOneWidget);
        expect(find.text('Puding Coklat Rumahan'), findsOneWidget);

        // Filter menggunakan chip tag
        await tester.tap(find.text('Menu Kentang'));
        await tester.pumpAndSettle();
        expect(find.text('Sup Kentang Wortel Bening'), findsOneWidget);
        expect(find.text('Puding Coklat Rumahan'), findsNothing);

        // Reset filter
        await tester.tap(find.text('Reset'));
        await tester.pumpAndSettle();
        expect(find.text('Cobain Bikin Snack Ini!'), findsOneWidget);

        // Filter menggunakan shortcut lingkaran
        await tester.tap(find.text('Cepat & Praktis\n(< 20 Menit)'));
        await tester.pumpAndSettle();
        expect(find.text('Puding Coklat Rumahan'), findsOneWidget);
        expect(find.text('Pie Susu Lembut'), findsNothing);

        await tester.tap(find.text('Reset'));
        await tester.pumpAndSettle();

        // Filter menggunakan search bar lokal
        await tester.enterText(find.byType(TextField), 'Tempe');
        await tester.pumpAndSettle();
        expect(find.text('Tempe Bacem Manis'), findsOneWidget);
        expect(find.text('Puding Coklat Rumahan'), findsNothing);

        // Tap kartu resep membuka preview bottom sheet secara aman
        await tester.ensureVisible(find.text('Tempe Bacem Manis'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Tempe Bacem Manis'));
        await tester.pumpAndSettle();
        expect(find.text('Bahan Utama (Preview)'), findsOneWidget);
        await tester.tap(find.text('Tutup'));
        await tester.pumpAndSettle();
      },
    );

    testWidgets(
      'IngredientsScreen mendukung header total, filter, expand, CRUD lokal & Yang Anda Bisa Buat',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: const IngredientsScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // Header & daftar awal 5 bahan + tombol Selengkapnya (7 bahan lainnya)
        expect(find.text('Bahan Saya'), findsOneWidget);
        expect(find.text('Total 12 bahan tersedia'), findsOneWidget);
        expect(find.text('Telur Ayam'), findsOneWidget);

        // Expand daftar bahan
        await tester.scrollUntilVisible(
          find.text('Selengkapnya (7 bahan lainnya)'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Selengkapnya (7 bahan lainnya)'), findsOneWidget);
        await tester.tap(find.text('Selengkapnya (7 bahan lainnya)'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Tampilkan lebih sedikit'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Tampilkan lebih sedikit'), findsOneWidget);

        // Kembali ke atas lalu filter kategori Protein
        await tester.scrollUntilVisible(
          find.text('Protein'),
          -300,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Protein'));
        await tester.pumpAndSettle();
        expect(find.text('Dada Ayam'), findsOneWidget);
        expect(find.text('Nasi Putih'), findsNothing);

        // Kembali ke Semua & uji tambah bahan via FAB '+'
        await tester.tap(find.text('Semua'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Tambah bahan'));
        await tester.pumpAndSettle();
        expect(find.text('Tambah Bahan'), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Nama Bahan'),
          'Cabai Merah',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Jumlah'),
          '6',
        );
        await tester.tap(find.text('Tambah'));
        await tester.pumpAndSettle();
        expect(find.text('Total 13 bahan tersedia'), findsOneWidget);
        expect(find.text('Cabai Merah'), findsOneWidget);

        // Uji hapus bahan secara lokal
        await tester.tap(find.byTooltip('Hapus Cabai Merah'));
        await tester.pumpAndSettle();
        expect(find.text('Total 12 bahan tersedia'), findsOneWidget);

        // Scroll ke bawah untuk memastikan section "Yang Anda Bisa Buat" tampil
        await tester.scrollUntilVisible(
          find.text('Nasi Goreng Telur'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Yang Anda Bisa Buat'), findsOneWidget);
        expect(find.text('Nasi Goreng Telur'), findsOneWidget);
      },
    );

    testWidgets(
      'MealPlanScreen mendukung pilih hari, tambah menu dummy & hapus item',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: const MealPlanScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // Header & data awal Sab 12 Desember 2026 sesuai Jadwal Page.png
        expect(find.text('Rencana Makan'), findsOneWidget);
        expect(find.text('Desember 2026'), findsOneWidget);
        expect(find.text('Sarapan'), findsOneWidget);
        expect(find.text('Nasi Goreng Telur'), findsOneWidget);
        expect(find.text('08.00'), findsOneWidget);
        expect(find.text('Makan Siang'), findsOneWidget);
        expect(find.text('Ayam Pulen Chicken Bumbu'), findsOneWidget);
        expect(find.text('12.30'), findsOneWidget);

        // Scroll ke slot kosong Makan Malam dan tambah menu lewat bottom sheet
        await tester.scrollUntilVisible(
          find.text('+ Tambah Menu Makan Malam'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('+ Tambah Menu Makan Malam'));
        await tester.pumpAndSettle();
        expect(find.text('Tambah Menu Makan Malam'), findsOneWidget);

        await tester.tap(find.text('Simpan'));
        await tester.pumpAndSettle();
        expect(find.text('+ Tambah Menu Makan Malam'), findsNothing);

        // Hapus salah satu item di Sarapan → tombol + Tambah Menu Sarapan muncul
        await tester.scrollUntilVisible(
          find.byTooltip('Hapus Nasi Goreng Telur').first,
          -250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.byTooltip('Hapus Nasi Goreng Telur').first);
        await tester.pumpAndSettle();
        expect(find.text('+ Tambah Menu Sarapan'), findsOneWidget);

        // Pilih hari lain (Jum 11)
        await tester.tap(find.text('Jum'));
        await tester.pumpAndSettle();
        expect(find.text('Omelette Sayur Keju'), findsOneWidget);
      },
    );

    testWidgets(
      'ProfileScreen menampilkan header, 2 kartu statistik, menu, Edit Profil, Tentang, Logout & Hapus Akun',
      (tester) async {
        await tester.pumpWidget(
          ChangeNotifierProvider<AuthProvider>(
            create: (_) => _FakeAuthProvider(),
            child: MaterialApp(
              theme: AppTheme.light,
              home: const ProfileScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Header & 2 kartu statistik
        expect(find.text('Wahyu Bubut'), findsOneWidget);
        expect(find.text('wahyu.bubut@email.com'), findsOneWidget);
        expect(find.text('12'), findsOneWidget);
        expect(find.text('Bahan Tersedia'), findsOneWidget);
        expect(find.text('5'), findsOneWidget);
        expect(find.text('Menu Terjadwal'), findsOneWidget);

        // Uji Edit Profil secara lokal
        await tester.tap(find.text('Edit Profil'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Nama Tampilan'),
          'Salman Hadi',
        );
        await tester.tap(find.text('Simpan'));
        await tester.pumpAndSettle();
        expect(find.text('Salman Hadi'), findsOneWidget);

        // Uji Tentang Aplikasi dialog
        await tester.tap(find.text('Tentang Aplikasi'));
        await tester.pumpAndSettle();
        expect(find.text('Versi 1.0.0'), findsOneWidget);
        await tester.tap(find.text('Tutup'));
        await tester.pumpAndSettle();

        // Tunggu SnackBar dari Edit Profil hilang sebelum menekan tombol di bawah
        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();

        // Uji dialog Logout & Hapus Akun terbuka aman
        await tester.scrollUntilVisible(
          find.text('Hapus Akun'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(find.text('Keluar (Logout)'));
        await tester.pumpAndSettle();
        expect(find.text('Keluar?'), findsOneWidget);
        await tester.tap(find.text('Batal'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Hapus Akun'));
        await tester.pumpAndSettle();
        expect(find.text('Hapus akun permanen?'), findsOneWidget);
        await tester.tap(find.text('Batal'));
        await tester.pumpAndSettle();
      },
    );
  });
}
