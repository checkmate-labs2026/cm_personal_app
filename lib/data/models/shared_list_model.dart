import 'app_enums.dart';
import 'user_model.dart';

class ListItem {
  final int id;
  final String title;
  final double quantity;
  final String? unit;
  TaskStatus status;
  final int? assignedToId;
  final DateTime? dueDate;
  final bool? requiresApproval;

  ListItem({
    required this.id,
    required this.title,
    this.quantity = 1,
    this.unit,
    this.status = TaskStatus.pending,
    this.assignedToId,
    this.dueDate,
    this.requiresApproval,
  });
}

class SharedList {
  final int id;
  final String spaceName;
  final String title;
  final ListType type;
  final int ownerId;
  final List<User> members;
  final List<ListItem> items;
  final bool requiresApproval;

  SharedList({
    required this.id,
    required this.spaceName,
    required this.title,
    required this.type,
    required this.ownerId,
    required this.members,
    required this.items,
    this.requiresApproval = true,
  });

  UserRole? getUserRole(int userId) {
    try {
      return members.firstWhere((m) => m.id == userId).role;
    } catch (e) {
      return null; // Retorna null se o usuário não faz parte desta lista
    }
  }
}
