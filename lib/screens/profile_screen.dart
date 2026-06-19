import 'package:flutter/material.dart';
import '../services/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const SizedBox(height: 20),
          CircleAvatar(radius: 50, backgroundColor: Theme.of(context).colorScheme.primary, child: const Icon(Icons.person, size: 50, color: Colors.white)),
          const SizedBox(height: 16),
          Text(user.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          Text(user.role.toUpperCase(), style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          const SizedBox(height: 24),
          Card(
            child: Column(children: [
              ListTile(leading: const Icon(Icons.email), title: const Text('Email'), subtitle: Text(user.email)),
              const Divider(height: 1, indent: 16, endIndent: 16),
              ListTile(leading: const Icon(Icons.badge), title: const Text('Role'), subtitle: Text(user.role.toUpperCase())),
              const Divider(height: 1, indent: 16, endIndent: 16),
              ListTile(leading: const Icon(Icons.lock_outline), title: const Text('Kunci Layar'), trailing: const Icon(Icons.chevron_right), onTap: () => Navigator.pushNamed(context, '/lockscreen')),
              const Divider(height: 1, indent: 16, endIndent: 16),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.red[400]),
                title: Text('Logout', style: TextStyle(color: Colors.red[400])),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Konfirmasi Logout'),
                      content: const Text('Apakah Anda yakin ingin keluar?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
                        ElevatedButton(onPressed: () { Navigator.pop(ctx); Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Logout')),
                      ],
                    ),
                  );
                },
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
