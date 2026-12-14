import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_router.dart';
import 'core/constants.dart';
import 'core/theme.dart';
import 'providers/auth_provider.dart';
import 'services/auth_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  AppConstants.ensureConfigured();
  await initializeDateFormatting('id_ID');

  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    publishableKey: AppConstants.supabaseAnonKey,
  );

  final authProvider = AuthProvider(AuthService(Supabase.instance.client));

  runApp(MenumiApp(authProvider: authProvider));
}

class MenumiApp extends StatefulWidget {
  const MenumiApp({super.key, required this.authProvider});

  final AuthProvider authProvider;

  @override
  State<MenumiApp> createState() => _MenumiAppState();
}

class _MenumiAppState extends State<MenumiApp> {
  late final GoRouter _router = createRouter(widget.authProvider);

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(value: widget.authProvider),
      ],
      child: MaterialApp.router(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: _router,
        // Jembatan sementara untuk package pihak ketiga (go_router, dll.)
        // yang masih memakai package:flutter/material.dart.
        // Hapus setelah semua dependency pindah ke material_ui.
        builder: (BuildContext context, Widget? child) {
          // ignore: deprecated_member_use
          return MaterialUiCompatibilityBridge(child: child!);
        },
      ),
    );
  }
}
