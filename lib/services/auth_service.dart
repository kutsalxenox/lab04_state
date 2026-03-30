class AuthService {
  const AuthService();

  static const Map<String, String> _users = {
    'admin': 'admin123',
    'student': 'student123',
  };

  bool authenticate({required String username, required String password}) {
    return _users[username] == password;
  }
}