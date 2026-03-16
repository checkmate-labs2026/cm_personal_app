import 'package:flutter/material.dart';
import '../../data/mocks/mock_data.dart';
import '../../data/models/shared_list_model.dart';
import '../../data/models/app_enums.dart';
import '../../data/models/user_model.dart';
import '../../data/services/list_service.dart';

class ListsPage extends StatefulWidget {
  @override
  State<ListsPage> createState() => _ListsPageState();
}

class _ListsPageState extends State<ListsPage> {
  final ListService _listService = ListService();
  final User _user = MockData.currentUser;

  List<SharedList> _myLists = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLists();
  }

  Future<void> _loadLists() async {
    setState(() => _isLoading = true);
    try {
      final data = await _listService.getMyLists(_user.id);
      setState(() {
        _myLists = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showErrorSnackBar();
    }
  }

  void _updateItemStatus(ListItem item, SharedList list) async {
    TaskStatus nextStatus;
    if (item.status == TaskStatus.pending) {
      bool needsApproval = item.requiresApproval ?? list.requiresApproval;
      nextStatus = needsApproval
          ? TaskStatus.waitingApproval
          : TaskStatus.completed;
    } else {
      nextStatus = TaskStatus.pending;
    }

    final success = await _listService.updateTaskStatus(
      list.id,
      item.id,
      nextStatus,
    );
    if (success) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, List<SharedList>> groupedLists = {};
    for (var list in _myLists) {
      groupedLists.putIfAbsent(list.spaceName, () => []).add(list);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'EXPLORAR_REPOSITORIOS',
          style: TextStyle(
            letterSpacing: 1.2,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [IconButton(icon: Icon(Icons.sync), onPressed: _loadLists)],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadLists,
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: 12),
                children: groupedLists.entries.map((entry) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSpaceHeader(entry.key),
                      ...entry.value
                          .map((list) => _buildListCard(list))
                          .toList(),
                      SizedBox(height: 20),
                    ],
                  );
                }).toList(),
              ),
            ),
    );
  }

  Widget _buildSpaceHeader(String technicalName) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: _getSpaceColor(technicalName),
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 8),
          Text(
            _formatTechnicalName(technicalName),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Colors.blueGrey[800],
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListCard(SharedList list) {
    final visibleItems = list.items.where((item) {
      return list.ownerId == _user.id || item.assignedToId == _user.id;
    }).toList();

    if (visibleItems.isEmpty) return SizedBox.shrink();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: ExpansionTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        leading: Icon(
          _getIconForType(list.type),
          color: Colors.blueGrey,
          size: 20,
        ),
        title: Text(
          _formatTechnicalName(list.title),
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${visibleItems.length} ENTRIES_FOUND',
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
        children: visibleItems
            .map((item) => _buildItemTile(item, list))
            .toList(),
      ),
    );
  }

  Widget _buildItemTile(ListItem item, SharedList list) {
    final bool isCompleted = item.status == TaskStatus.completed;

    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[100]!)),
      ),
      child: ListTile(
        dense: true,
        title: Text(
          _formatTechnicalName(item.title),
          style: TextStyle(
            fontSize: 13,
            decoration: isCompleted ? TextDecoration.lineThrough : null,
            color: isCompleted ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: item.quantity > 0
            ? Text(
                "${item.quantity} ${item.unit ?? 'UN'}",
                style: TextStyle(fontSize: 11),
              )
            : null,
        trailing: InkWell(
          onTap: () => _updateItemStatus(item, list),
          child: _getStatusIcon(item.status),
        ),
      ),
    );
  }

  String _formatTechnicalName(String name) {
    return name
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) {
          if (word.isEmpty) return '';
          return word[0].toUpperCase() + word.substring(1).toLowerCase();
        })
        .join(' ');
  }

  IconData _getIconForType(ListType type) {
    switch (type) {
      case ListType.inventory:
        return Icons.inventory_2_outlined;
      case ListType.shopping:
        return Icons.shopping_bag_outlined;
      case ListType.task:
        return Icons.assignment_outlined;
    }
  }

  Widget _getStatusIcon(TaskStatus status) {
    switch (status) {
      case TaskStatus.completed:
        return Icon(Icons.check_circle, color: Colors.green[600], size: 22);
      case TaskStatus.waitingApproval:
        return Icon(Icons.pending_actions, color: Colors.orange[700], size: 22);
      case TaskStatus.pending:
        return Icon(Icons.radio_button_off, color: Colors.grey[400], size: 22);
    }
  }

  Color _getSpaceColor(String name) {
    if (name.contains('RESIDENCIAL')) return Colors.orange;
    if (name.contains('CORP')) return Colors.blue;
    if (name.contains('INSTITUICAO')) return Colors.purple;
    return Colors.grey;
  }

  void _showErrorSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("NETWORK_ERROR: Falha na sincronização"),
        backgroundColor: Colors.redAccent,
      ),
    );
  }
}
