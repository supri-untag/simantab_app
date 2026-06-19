import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportInventoriesScreen extends StatefulWidget {
  const ReportInventoriesScreen({super.key});
  @override
  State<ReportInventoriesScreen> createState() => _ReportInventoriesScreenState();
}

class _ReportInventoriesScreenState extends State<ReportInventoriesScreen> {
  String? _filterRoom;

  @override
  Widget build(BuildContext context) {
    final data = _filterRoom == null ? MockData.inventories : MockData.inventories.where((i) => i.room == _filterRoom).toList();
    final rooms = MockData.rooms;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Inventaris'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            onSelected: (f) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export $f...'), backgroundColor: Colors.blue)),
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Word'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/reports/inventories'),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              FilterChip(label: const Text('Semua Ruangan'), selected: _filterRoom == null, onSelected: (_) => setState(() => _filterRoom = null)),
              const SizedBox(width: 8),
              ...rooms.map((r) => Padding(padding: const EdgeInsets.only(right: 8), child: FilterChip(label: Text(r), selected: _filterRoom == r, onSelected: (s) => setState(() => _filterRoom = s ? r : null)))),
            ]),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Ruangan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Kode', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              SizedBox(width: 50, child: Text('Jml', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
              Expanded(flex: 1, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
            ]),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: data.length,
            itemBuilder: (context, i) {
              final inv = data[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(children: [
                    SizedBox(width: 30, child: Text('${i + 1}', style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 2, child: Text(inv.room, style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 2, child: Text(inv.code, style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 2, child: Text(inv.name, style: const TextStyle(fontSize: 12))),
                    SizedBox(width: 50, child: Text('${inv.quantity}', style: const TextStyle(fontSize: 12), textAlign: TextAlign.center)),
                    Expanded(flex: 1, child: Text(inv.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
