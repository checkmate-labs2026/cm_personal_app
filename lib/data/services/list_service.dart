import '../mocks/mock_data.dart';
import '../models/shared_list_model.dart';
import '../models/app_enums.dart';

class ListService {
  static List<SharedList> _database = MockData.getMockLists();

  Future<List<SharedList>> getMyLists(int userId) async {
    await Future.delayed(Duration(milliseconds: 600));
    return _database.where((l) => l.getUserRole(userId) != null).toList();
  }

  Future<bool> updateTaskStatus(
    int listId,
    int taskId,
    TaskStatus newStatus,
  ) async {
    await Future.delayed(Duration(milliseconds: 300));

    try {
      final list = _database.firstWhere((l) => l.id == listId);
      final item = list.items.firstWhere((i) => i.id == taskId);

      item.status = newStatus;
      return true;
    } catch (e) {
      return false;
    }
  }
}
