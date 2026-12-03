class AppUser {
  const AppUser({required this.id, required this.email});

  final String id;
  final String email;
}

class AuthFailure implements Exception {
  const AuthFailure(this.message);

  final String message;
}

/// The app depends on this contract, not on a particular backend.
abstract interface class AuthRepository {
  Future<AppUser> signIn({required String email, required String password});
  Future<void> signOut();
  Future<void> deleteAccount();
}
