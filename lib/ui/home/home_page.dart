import 'package:flutter/material.dart';
import '../../data/models/user_model.dart';
import '../../data/mocks/mock_data.dart';
import '../../data/models/app_enums.dart';
import '../../data/models/shared_list_model.dart';
import '../../data/services/list_service.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ListService _listService = ListService();
  final User _user = MockData.currentUser;

  List<SharedList> _allLists = [];
  String? _selectedSpace;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  Future<void> _fetchInitialData() async {
    setState(() => _isLoading = true);
    try {
      final data = await _listService.getMyLists(_user.id);
      setState(() {
        _allLists = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erro ao carregar dados do servidor.")),
      );
    }
  }

  void _handleToggle(ListItem item, SharedList list) async {
    TaskStatus nextStatus;
    if (item.status == TaskStatus.pending) {
      bool needsApproval = item.requiresApproval ?? list.requiresApproval;
      nextStatus = needsApproval
          ? TaskStatus.waitingApproval
          : TaskStatus.completed;
    } else {
      nextStatus = TaskStatus.pending;
    }

    bool success = await _listService.updateTaskStatus(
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
    final spaces = _allLists.map((l) => l.spaceName).toSet().toList();

    List<MapEntry<ListItem, SharedList>> myTasks = [];
    for (var list in _allLists) {
      if (_selectedSpace != null && list.spaceName != _selectedSpace) continue;

      if (list.type == ListType.task) {
        final pendingItems = list.items.where(
          (i) => i.assignedToId == _user.id && i.status == TaskStatus.pending,
        );
        for (var i in pendingItems) {
          myTasks.add(MapEntry(i, list));
        }
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CHECKMATE_SYSTEM',
          style: TextStyle(
            letterSpacing: 1.5,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        actions: [
          if (_selectedSpace != null)
            IconButton(
              icon: Icon(Icons.filter_alt_off_outlined),
              onPressed: () => setState(() => _selectedSpace = null),
            ),
          IconButton(icon: Icon(Icons.refresh), onPressed: _fetchInitialData),
        ],
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _fetchInitialData,
              child: SingleChildScrollView(
                padding: EdgeInsets.all(16),
                physics: AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bem-vindo,', style: TextStyle(color: Colors.grey)),
                    Text(
                      _user.name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 24),

                    _buildSectionHeader(Icons.layers_outlined, 'WORKSPACES'),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          ChoiceChip(
                            label: Text("ALL"),
                            selected: _selectedSpace == null,
                            onSelected: (_) =>
                                setState(() => _selectedSpace = null),
                          ),
                          ...spaces
                              .map(
                                (space) => Padding(
                                  padding: const EdgeInsets.only(left: 8),
                                  child: ChoiceChip(
                                    label: Text(_formatTechnicalName(space)),
                                    selected: _selectedSpace == space,
                                    onSelected: (selected) => setState(
                                      () => _selectedSpace = selected
                                          ? space
                                          : null,
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ],
                      ),
                    ),

                    SizedBox(height: 32),

                    _buildSectionHeader(
                      Icons.pending_actions,
                      'BACKLOG_DIARIO ${_selectedSpace != null ? "[$_selectedSpace]" : ""}',
                    ),

                    if (myTasks.isEmpty)
                      _buildEmptyState()
                    else
                      ...myTasks
                          .map(
                            (entry) => _buildTaskCard(entry.key, entry.value),
                          )
                          .toList(),
                  ],
                ),
              ),
            ),
    );
  }

  String _formatTechnicalName(String name) {
    return name
        .replaceAll('_', ' ')
        .toLowerCase()
        .split(' ')
        .map((word) {
          if (word.length <= 1) return word;
          return word[0].toUpperCase() + word.substring(1);
        })
        .join(' ');
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(Icons.check_circle_outline, size: 48, color: Colors.grey[300]),
          SizedBox(height: 12),
          Text(
            "Nenhuma pendência encontrada.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(ListItem task, SharedList list) {
    final color = _getSpaceColor(list.spaceName);
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Container(
          width: 4,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
        ),
        subtitle: Text(list.title, style: TextStyle(fontSize: 12)),
        trailing: Icon(Icons.radio_button_unchecked, color: Colors.grey[400]),
        onTap: () => _handleToggle(task, list),
      ),
    );
  }

  Color _getSpaceColor(String name) {
    if (name.contains('RESIDENCIAL')) return Colors.orange;
    if (name.contains('CORP')) return Colors.blue;
    if (name.contains('INSTITUICAO')) return Colors.purple;
    return Colors.grey;
  }

  Widget _buildSectionHeader(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
              letterSpacing: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
