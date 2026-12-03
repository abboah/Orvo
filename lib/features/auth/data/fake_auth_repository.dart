import '../domain/auth_repository.dart';

/// In-memory stand-in until the real backend is connected. Not for release.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    if (password.length < 8) {
      throw const AuthFailure('Email or password is incorrect.');
    }
    return AppUser(id: 'demo-user', email: email.trim().toLowerCase());
  }

  @override
  Future<void> signOut() async {}

  @override
  Future<void> deleteAccount() async {}
}
