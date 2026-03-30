class AuthService {
  const AuthService();

  static const Map<String, String> _users = {
    'admin': 'admin123',
    'student': 'student123',
  };

  static bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  bool authenticate({required String username, required String password}) {
    return _users[username] == password;
  }

  bool login({required String username, required String password}) {
    final isValidUser = authenticate(username: username, password: password);
    _isAuthenticated = isValidUser;
    return isValidUser;
  }

  void logout() {
    _isAuthenticated = false;
  }
}