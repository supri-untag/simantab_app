import 'package:flutter/material.dart';
import '../services/mock_data.dart';

class SimantabDrawer extends StatelessWidget {
  final String currentRoute;

  const SimantabDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: colorScheme.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                      radius: 30,
                      backgroundColor: colorScheme.onPrimary.withAlpha(50),
                      child: Icon(Icons.person, size: 35, color: colorScheme.onPrimary)),
                  const SizedBox(height: 12),
                  Text(user.name,
                      style: TextStyle(color: colorScheme.onPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(user.email,
                      style: TextStyle(color: colorScheme.onPrimary.withAlpha(179), fontSize: 12),
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: user.isAdmin ? Colors.amber : Colors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(user.role.toUpperCase(),
                        style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildItem(context, Icons.dashboard_outlined, 'Dashboard', '/dashboard'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildItem(context, Icons.business_outlined, 'Inventaris', '/inventories'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildItem(context, Icons.inventory_2_outlined, 'Barang / ATK', '/items'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildItem(context, Icons.swap_horiz_outlined, 'Transaksi Barang', '/item-transactions'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildExpandable(context, Icons.description_outlined, 'Laporan', [
                    _SubMenu(Icons.circle, 'Laporan Inventaris', '/reports/inventories'),
                    _SubMenu(Icons.circle, 'Laporan Stok Barang', '/reports/items'),
                    _SubMenu(Icons.circle, 'Laporan Transaksi', '/reports/transactions'),
                  ]),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profil'),
              onTap: () {
                Navigator.pop(context);
                if (currentRoute != '/profile') Navigator.pushNamed(context, '/profile');
              },
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red[400]),
              title: Text('Logout', style: TextStyle(color: Colors.red[400])),
              onTap: () {
                Navigator.pop(context);
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Konfirmasi Logout'),
                    content: const Text('Apakah Anda yakin ingin keluar?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
                        },
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String label, String route) {
    final selected = currentRoute == route;
    final cs = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(icon, color: selected ? cs.primary : null),
      title: Text(label,
          style: TextStyle(fontWeight: selected ? FontWeight.bold : FontWeight.normal, color: selected ? cs.primary : null)),
      selected: selected,
      selectedTileColor: cs.primary.withAlpha(25),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: () {
        Navigator.pop(context);
        if (currentRoute != route) Navigator.pushNamedAndRemoveUntil(context, route, (r) => r.settings.name == '/dashboard');
      },
    );
  }

  Widget _buildExpandable(BuildContext context, IconData icon, String label, List<_SubMenu> children) {
    final isExpanded = children.any((c) => currentRoute == c.route);
    final cs = Theme.of(context).colorScheme;
    return ExpansionTile(
      leading: Icon(icon, color: isExpanded ? cs.primary : null),
      title: Text(label,
          style: TextStyle(fontWeight: isExpanded ? FontWeight.bold : FontWeight.normal, color: isExpanded ? cs.primary : null)),
      initiallyExpanded: isExpanded,
      children: children
          .map((child) => ListTile(
                leading: Icon(child.icon, size: 10),
                title: Text(child.label, style: const TextStyle(fontSize: 14)),
                selected: currentRoute == child.route,
                selectedTileColor: cs.primary.withAlpha(25),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                onTap: () {
                  Navigator.pop(context);
                  if (currentRoute != child.route) Navigator.pushNamed(context, child.route);
                },
              ))
          .toList(),
    );
  }
}

class _SubMenu {
  final IconData icon;
  final String label;
  final String route;
  _SubMenu(this.icon, this.label, this.route);
}
