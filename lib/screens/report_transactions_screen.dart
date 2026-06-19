import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportTransactionsScreen extends StatefulWidget {
  const ReportTransactionsScreen({super.key});
  @override
  State<ReportTransactionsScreen> createState() => _ReportTransactionsScreenState();
}

class _ReportTransactionsScreenState extends State<ReportTransactionsScreen> {
  String _search = '';
  String? _filterType;

  String _fmt(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    var data = MockData.transactions;
    if (_search.isNotEmpty) data = data.where((t) => t.itemName.toLowerCase().contains(_search.toLowerCase()) || (t.description?.toLowerCase().contains(_search.toLowerCase()) ?? false)).toList();
    if (_filterType != null) data = data.where((t) => t.type == _filterType).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Transaksi'),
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
      drawer: const SimantabDrawer(currentRoute: '/reports/transactions'),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            TextField(
              decoration: InputDecoration(hintText: 'Cari nama barang atau keterangan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              onChanged: (v) => setState(() => _search = v),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                FilterChip(label: const Text('Semua'), selected: _filterType == null, onSelected: (_) => setState(() => _filterType = null)),
                const SizedBox(width: 8),
                FilterChip(avatar: Icon(Icons.add_circle, size: 16, color: Colors.green), label: const Text('Masuk'), selected: _filterType == 'masuk', onSelected: (s) => setState(() => _filterType = s ? 'masuk' : null)),
                const SizedBox(width: 8),
                FilterChip(avatar: Icon(Icons.remove_circle, size: 16, color: Colors.red), label: const Text('Keluar'), selected: _filterType == 'keluar', onSelected: (s) => setState(() => _filterType = s ? 'keluar' : null)),
              ]),
            ),
          ]),
        ),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          color: Theme.of(context).colorScheme.primaryContainer,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            child: Row(children: [
              SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
              Expanded(flex: 3, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
              SizedBox(width: 40, child: Text('Masuk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
              SizedBox(width: 40, child: Text('Keluar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
              SizedBox(width: 40, child: Text('Stok', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
              Expanded(flex: 2, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
            ]),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: data.length,
            itemBuilder: (context, i) {
              final t = data[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  child: Row(children: [
                    SizedBox(width: 30, child: Text('${i + 1}', style: const TextStyle(fontSize: 11))),
                    Expanded(flex: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t.itemName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      Text(_fmt(t.transactionDate), style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                    ])),
                    SizedBox(width: 40, child: Text(t.type == 'masuk' ? '${t.quantityIn}' : '-', style: TextStyle(fontSize: 12, color: Colors.green[700]), textAlign: TextAlign.center)),
                    SizedBox(width: 40, child: Text(t.type == 'keluar' ? '${t.quantityOut}' : '-', style: TextStyle(fontSize: 12, color: Colors.red[700]), textAlign: TextAlign.center)),
                    SizedBox(width: 40, child: Text('${t.stockAfter}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                    Expanded(flex: 2, child: Text(t.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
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
