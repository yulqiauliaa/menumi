import 'package:supabase_flutter/supabase_flutter.dart';

/// Semua akses Supabase Auth ada di sini, supaya UI dan provider
/// tidak memanggil Supabase secara langsung.
class AuthService {
  AuthService(this._client);

  final SupabaseClient _client;

  GoTrueClient get _auth => _client.auth;

  User? get currentUser => _auth.currentUser;

  Stream<AuthState> get onAuthStateChange => _auth.onAuthStateChange;

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithPassword(email: email.trim(), password: password);
  }

  /// Mengembalikan `true` bila user langsung login,
  /// `false` bila Supabase meminta verifikasi email terlebih dahulu.
  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await _auth.signUp(
      email: email.trim(),
      password: password,
      data: {'name': name.trim()},
    );
    return response.session != null;
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Menghapus akun beserta seluruh data user (fungsi SQL `delete_user`),
  /// lalu menghapus sesi di perangkat.
  Future<void> deleteAccount() async {
    await _client.rpc('delete_user');
    try {
      await _auth.signOut();
    } catch (_) {
      // User sudah terhapus di server, jadi signOut ke server bisa gagal.
      // Sesi lokal tetap dibersihkan oleh supabase_flutter.
    }
  }
}
