import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/fake_auth_repository.dart';
import '../domain/auth_repository.dart';

final authRepositoryProvider =
    Provider<AuthRepository>((ref) => FakeAuthRepository());

final sessionProvider =
    NotifierProvider<SessionController, AppUser?>(SessionController.new);

class SessionController extends Notifier<AppUser?> {
  @override
  AppUser? build() => null;

  Future<void> signIn(String email, String password) async {
    state = await ref
        .read(authRepositoryProvider)
        .signIn(email: email, password: password);
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = null;
  }
}
