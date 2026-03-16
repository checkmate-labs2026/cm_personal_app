import '../mocks/mock_data.dart';
import '../models/user_model.dart';

class AuthService {
  String? _token;
  User? _loggedUser;

  Future<User?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));

    try {
      User targetUser;

      if (email.isEmpty) {
        targetUser = MockData.allUsers.firstWhere((u) => u.id == 1);
      } else {
        targetUser = MockData.allUsers.firstWhere(
          (u) => u.email.toLowerCase() == email.toLowerCase(),
        );
      }

      _token = "fake-jwt-token-${targetUser.id}";
      _loggedUser = targetUser;
      MockData.currentUser = targetUser;

      return targetUser;
    } catch (e) {
      final admin = MockData.allUsers.firstWhere((u) => u.id == 1);
      _token = "fake-jwt-token-${admin.id}";
      _loggedUser = admin;
      MockData.currentUser = admin;
      return admin;
    }
  }

  bool get isAuthenticated => _token != null;
  User? get currentUser => _loggedUser;
  String? get token => _token;

  void logout() {
    _token = null;
    _loggedUser = null;
  }
}
