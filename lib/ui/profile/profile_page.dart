import 'package:flutter/material.dart';
import '../../data/mocks/mock_data.dart';
import '../../data/models/user_model.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: const Text("TERMINATE_SESSION"),
        content: const Text(
          "Deseja invalidar o token de acesso e encerrar a sessão atual?",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("CANCELAR"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              elevation: 0,
            ),
            onPressed: () {
              MockData.resetSession();

              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/', (route) => false);
            },
            child: const Text(
              "CONFIRMAR_LOGOUT",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final User user = MockData.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        title: const Text(
          'USER_PROFILE_OVERSIGHT',
          style: TextStyle(
            letterSpacing: 1.2,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.blueGrey[900],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: Colors.blueGrey[800],
                    child: Text(
                      user.name.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "UID: ${user.id.toString().padLeft(4, '0')}",
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.blueGrey[300],
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            _buildSectionLabel("DATA_INTEGRITY"),
            _buildInfoCard([
              _InfoRow(Icons.alternate_email, "EMAIL_ADDRESS", user.email),
              _InfoRow(
                Icons.security,
                "ACCESS_LEVEL",
                user.role.name.toUpperCase(),
              ),
              _InfoRow(
                Icons.location_on_outlined,
                "GEOLOCATION_ID",
                "Salvador, BA - BR",
              ),
            ]),

            const SizedBox(height: 16),

            _buildSectionLabel("SYSTEM_OPERATIONS"),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildActionTile(
                    icon: Icons.settings_outlined,
                    label: "SYSTEM_PREFERENCES",
                    onTap: () {},
                  ),
                  const SizedBox(height: 8),
                  _buildActionTile(
                    icon: Icons.power_settings_new,
                    label: "TERMINATE_SESSION",
                    isDestructive: true,
                    onTap: () => _handleLogout(context),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            Text(
              "BUILD_VERSION: 2026.03.16_STABLE",
              style: TextStyle(fontSize: 10, color: Colors.grey[400]),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey[400],
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildInfoCard(List<_InfoRow> rows) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE0E4E8)),
      ),
      child: Column(
        children: rows.map((row) {
          final bool isLast = rows.indexOf(row) == rows.length - 1;
          return Column(
            children: [
              ListTile(
                dense: true,
                leading: Icon(row.icon, size: 20, color: Colors.blueGrey[600]),
                title: Text(
                  row.label,
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
                subtitle: Text(
                  row.value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (!isLast) const Divider(height: 1, indent: 55),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final Color color = isDestructive
        ? Colors.redAccent
        : Colors.blueGrey[800]!;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        decoration: BoxDecoration(
          color: isDestructive ? Colors.red.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isDestructive
                ? Colors.red.withOpacity(0.2)
                : const Color(0xFFE0E4E8),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 13,
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            Icon(Icons.chevron_right, size: 18, color: color.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}

class _InfoRow {
  final IconData icon;
  final String label;
  final String value;
  _InfoRow(this.icon, this.label, this.value);
}
