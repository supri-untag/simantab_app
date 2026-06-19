import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportItemsScreen extends StatefulWidget {
  const ReportItemsScreen({super.key});
  @override
  State<ReportItemsScreen> createState() => _ReportItemsScreenState();
}

class _ReportItemsScreenState extends State<ReportItemsScreen> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final data = _search.isEmpty ? MockData.items : MockData.items.where((i) => i.name.toLowerCase().contains(_search.toLowerCase()) || i.unit.toLowerCase().contains(_search.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Stok Barang'),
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
      drawer: const SimantabDrawer(currentRoute: '/reports/items'),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(hintText: 'Cari nama barang atau satuan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            onChanged: (v) => setState(() => _search = v),
          ),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 3, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Satuan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              Expanded(flex: 2, child: Text('Harga', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
              SizedBox(width: 50, child: Text('Stok', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
              Expanded(flex: 1, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
            ]),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: data.length,
            itemBuilder: (context, i) {
              final item = data[i];
              final low = item.stock <= item.minimumStock;
              return Card(
                margin: const EdgeInsets.only(bottom: 4),
                color: low ? Colors.red.withAlpha(15) : null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(children: [
                    SizedBox(width: 30, child: Text('${i + 1}', style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 3, child: Text(item.name, style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 2, child: Text(item.unit, style: const TextStyle(fontSize: 12))),
                    Expanded(flex: 2, child: Text('Rp${item.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12))),
                    SizedBox(width: 50, child: Text('${item.stock}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: low ? Colors.red : null), textAlign: TextAlign.center)),
                    Expanded(flex: 1, child: Text(item.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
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
