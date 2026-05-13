import 'package:myapp/models/user_model.dart';

class UserSession {
  static final UserSession _instance = UserSession._internal();
  factory UserSession() => _instance;
  UserSession._internal();

  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  void saveUser(UserModel user) {
    _currentUser = user;
  }

  void clearSession() {
    _currentUser = null;
  }
}
