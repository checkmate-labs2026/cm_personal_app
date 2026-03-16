import '../mocks/mock_data.dart';
import '../models/user_model.dart';

class UserService {
  Future<User> getUserProfile(int id) async {
    await Future.delayed(Duration(milliseconds: 500));
    return MockData.allUsers.firstWhere((u) => u.id == id);
  }

  Future<List<User>> getAllUsers() async {
    await Future.delayed(Duration(milliseconds: 400));
    return MockData.allUsers;
  }
}
