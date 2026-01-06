import 'dart:async';

import 'package:flutter/foundation.dart';

import '../repositories/auth_repository.dart';

/// Auth state holder connected to FirebaseAuth via AuthRepository.
class AuthProvider extends ChangeNotifier {
  final AuthRepository repository;
  StreamSubscription? _sub;

  String? _userId;
  String? get userId => _userId;
  bool get isAuthenticated => _userId != null;

  AuthProvider({required this.repository}) {
    _sub = repository.authStateChanges().listen((user) {
      _userId = user?.uid;
      notifyListeners();
    });
  }

  Future<void> signIn(String email, String password) {
    return repository.signIn(email: email, password: password);
  }

  Future<void> signUp(String email, String password) {
    return repository.signUp(email: email, password: password);
  }

  Future<void> signOut() => repository.signOut();

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

