import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service) {
    _subscription = _service.onAuthStateChange.listen((_) {
      notifyListeners();
    });
  }

  final AuthService _service;
  late final StreamSubscription<AuthState> _subscription;

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  User? get user => _service.currentUser;
  bool get isLoggedIn => user != null;

  String get displayName {
    final name = user?.userMetadata?['name'] as String?;
    if (name != null && name.trim().isNotEmpty) return name.trim();
    final email = user?.email ?? '';
    return email.contains('@') ? email.split('@').first : 'Pengguna';
  }

  String get email => user?.email ?? '-';

  Future<bool> login({required String email, required String password}) {
    return _run(() => _service.signIn(email: email, password: password));
  }

  /// Mengembalikan `RegisterResult` supaya layar tahu apakah user
  /// langsung masuk atau perlu verifikasi email.
  Future<RegisterResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    var loggedIn = false;
    final ok = await _run(() async {
      loggedIn = await _service.signUp(
        name: name,
        email: email,
        password: password,
      );
    });
    if (!ok) return RegisterResult.failed;
    return loggedIn ? RegisterResult.loggedIn : RegisterResult.needsVerification;
  }

  Future<bool> logout() => _run(_service.signOut);

  Future<bool> deleteAccount() => _run(_service.deleteAccount);

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> _run(Future<void> Function() action) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthException catch (e) {
      _errorMessage = _translateAuthError(e);
      return false;
    } on PostgrestException catch (e) {
      _errorMessage = 'Terjadi kesalahan server: ${e.message}';
      return false;
    } catch (_) {
      _errorMessage = 'Tidak dapat terhubung. Periksa koneksi internet kamu.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String _translateAuthError(AuthException e) {
    final message = e.message.toLowerCase();
    if (message.contains('invalid login credentials')) {
      return 'Email atau password salah.';
    }
    if (message.contains('email not confirmed')) {
      return 'Email belum diverifikasi. Cek kotak masuk email kamu.';
    }
    if (message.contains('already registered') ||
        message.contains('already been registered')) {
      return 'Email ini sudah terdaftar. Silakan login.';
    }
    if (message.contains('password should be at least')) {
      return 'Password terlalu pendek.';
    }
    if (message.contains('rate limit') || e.statusCode == '429') {
      return 'Terlalu banyak percobaan. Coba lagi beberapa saat.';
    }
    if (message.contains('invalid') && message.contains('email')) {
      return 'Format email tidak valid.';
    }
    return e.message;
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

enum RegisterResult { loggedIn, needsVerification, failed }
