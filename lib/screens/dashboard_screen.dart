import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';
import '../models/dashboard_stats.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DashboardStats _stats;

  @override
  void initState() {
    super.initState();
    _stats = MockData.getDashboardStats();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SIMANTAB'),
        actions: [
          IconButton(
              icon: const Icon(Icons.lock_outline),
              tooltip: 'Kunci Layar',
              onPressed: () => Navigator.pushNamed(context, '/lockscreen')),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/dashboard'),
      body: RefreshIndicator(
        onRefresh: () async => setState(() => _stats = MockData.getDashboardStats()),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dashboard', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Ringkasan data inventaris dan ATK',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _StatCard(icon: Icons.inventory, label: 'Total Inventaris', value: '${_stats.totalInventories}', color: Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(icon: Icons.meeting_room, label: 'Total Ruangan', value: '${_stats.totalRooms}', color: Colors.teal)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _StatCard(icon: Icons.category, label: 'Jenis Barang/ATK', value: '${_stats.totalItems}', color: Colors.orange)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(icon: Icons.all_inbox, label: 'Total Stok Barang', value: '${_stats.totalStock}', color: Colors.purple)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _StatCard(icon: Icons.add_circle_outline, label: 'Barang Masuk (Bln Ini)', value: '${_stats.totalMasukBulanIni}', color: Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(icon: Icons.remove_circle_outline, label: 'Barang Keluar (Bln Ini)', value: '${_stats.totalKeluarBulanIni}', color: Colors.red)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _StatCard(icon: Icons.warning_amber, label: 'Stok Menipis', value: '${_stats.lowStockCount}', color: cs.error)),
                const SizedBox(width: 12),
                const Expanded(child: SizedBox.shrink()),
              ]),
              const SizedBox(height: 24),
              Text('Grafik Transaksi Bulanan', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(height: 220, child: Card(child: Padding(padding: const EdgeInsets.all(16), child: _BarChart(data: _stats.chartData)))),
              const SizedBox(height: 24),
              Text('Transaksi Terbaru', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: _stats.recentTransactions
                      .map((t) => ListTile(
                            dense: true,
                            leading: CircleAvatar(
                                radius: 16,
                                backgroundColor: t.type == 'masuk' ? Colors.green.withAlpha(30) : Colors.red.withAlpha(30),
                                child: Icon(t.type == 'masuk' ? Icons.add : Icons.remove,
                                    size: 16, color: t.type == 'masuk' ? Colors.green : Colors.red)),
                            title: Text(t.itemName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                            subtitle: Text(t.date, style: const TextStyle(fontSize: 12)),
                            trailing: Text('${t.type == "masuk" ? "+" : "-"}${t.quantity}',
                                style: TextStyle(fontWeight: FontWeight.bold, color: t.type == 'masuk' ? Colors.green : Colors.red)),
                          ))
                      .toList(),
                ),
              ),
              if (_stats.lowStockItems.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text('Barang dengan Stok Menipis',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.red[700])),
                const SizedBox(height: 12),
                Card(
                  color: Colors.red.withAlpha(15),
                  child: Column(
                    children: _stats.lowStockItems
                        .map((i) => ListTile(
                              dense: true,
                              leading: Icon(Icons.warning, color: Colors.amber[700], size: 20),
                              title: Text(i.name, style: const TextStyle(fontSize: 14)),
                              trailing: Text('Stok: ${i.stock} (Min: ${i.minimumStock})',
                                  style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold, fontSize: 13)),
                            ))
                        .toList(),
                  ),
                ),
              ],
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [Icon(icon, color: color, size: 28), const Spacer(), Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: color))]),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}

class _BarChart extends StatelessWidget {
  final List<MonthlyChartData> data;
  const _BarChart({required this.data});

  @override
  Widget build(BuildContext context) {
    final maxVal = data.fold(0.0, (m, d) => d.masuk > m ? d.masuk.toDouble() : d.keluar > m ? d.keluar.toDouble() : m);
    final mx = maxVal == 0 ? 1.0 : maxVal;

    return Column(children: [
      Row(children: [
        Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(3))), const SizedBox(width: 4), const Text('Masuk', style: TextStyle(fontSize: 12))]),
        const SizedBox(width: 24),
        Row(mainAxisSize: MainAxisSize.min, children: [Container(width: 12, height: 12, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(3))), const SizedBox(width: 4), const Text('Keluar', style: TextStyle(fontSize: 12))]),
      ]),
      const SizedBox(height: 8),
      Expanded(
        child: LayoutBuilder(
          builder: (ctx, constraints) {
            final barMaxH = (constraints.maxHeight - 16).clamp(10.0, double.maxFinite);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: data.map((d) {
                final mh = ((d.masuk / mx) * (barMaxH - 4)).clamp(2.0, barMaxH);
                final kh = ((d.keluar / mx) * (barMaxH - 4)).clamp(2.0, barMaxH);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                      Container(height: mh, width: 16, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(height: 2),
                      Container(height: kh, width: 16, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(height: 4),
                      Text(d.month, style: const TextStyle(fontSize: 10)),
                    ]),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    ]);
  }
}
