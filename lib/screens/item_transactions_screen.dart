import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';
import '../models/item_transaction.dart';
import 'transaction_form.dart';
import 'transaction_detail_screen.dart';

class ItemTransactionsScreen extends StatefulWidget {
  const ItemTransactionsScreen({super.key});

  @override
  State<ItemTransactionsScreen> createState() => _ItemTransactionsScreenState();
}

class _ItemTransactionsScreenState extends State<ItemTransactionsScreen> {
  List<ItemTransaction> _transactions = [];
  List<ItemTransaction> _filtered = [];
  String _search = '';
  String? _filterType;

  @override
  void initState() {
    super.initState();
    _transactions = List.from(MockData.transactions);
    _filtered = _transactions;
  }

  void _apply() {
    setState(() {
      _filtered = _transactions.where((t) {
        final ms = _search.isEmpty || t.itemName.toLowerCase().contains(_search.toLowerCase()) || (t.description?.toLowerCase().contains(_search.toLowerCase()) ?? false);
        final mt = _filterType == null || t.type == _filterType;
        return ms && mt;
      }).toList();
    });
  }

  void _add() async {
    final r = await Navigator.push<ItemTransaction>(context, MaterialPageRoute(builder: (_) => const TransactionForm()));
    if (r != null) { setState(() => _transactions.insert(0, r)); _apply(); }
  }

  void _delete(ItemTransaction trx) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Hapus transaksi ini?\n\nStok akan dikembalikan seperti semula.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(onPressed: () { Navigator.pop(ctx); setState(() => _transactions.removeWhere((t) => t.id == trx.id)); _apply(); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Transaksi berhasil dihapus dan stok telah disesuaikan'), backgroundColor: Colors.green)); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Ya, Hapus')),
        ],
      ),
    );
  }

  String _fmt(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi Barang'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            onSelected: (f) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export $f...'), backgroundColor: Colors.blue)),
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('Export PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Export Word'), dense: true)),
              const PopupMenuItem(value: 'Berita Acara', child: ListTile(leading: Icon(Icons.gavel), title: Text('Berita Acara'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/item-transactions'),
      floatingActionButton: FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: const Text('Tambah')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(children: [
            TextField(
              decoration: InputDecoration(hintText: 'Cari nama barang atau keterangan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
              onChanged: (v) { _search = v; _apply(); },
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                FilterChip(label: const Text('Semua'), selected: _filterType == null, onSelected: (_) { _filterType = null; _apply(); }),
                const SizedBox(width: 8),
                FilterChip(avatar: Icon(Icons.add_circle, size: 16, color: Colors.green[700]), label: const Text('Masuk'), selected: _filterType == 'masuk', selectedColor: Colors.green.withAlpha(40), onSelected: (s) { _filterType = s ? 'masuk' : null; _apply(); }),
                const SizedBox(width: 8),
                FilterChip(avatar: Icon(Icons.remove_circle, size: 16, color: Colors.red[700]), label: const Text('Keluar'), selected: _filterType == 'keluar', selectedColor: Colors.red.withAlpha(40), onSelected: (s) { _filterType = s ? 'keluar' : null; _apply(); }),
              ]),
            ),
          ]),
        ),
        Expanded(
          child: _filtered.isEmpty
              ? const Center(child: Text('Tidak ada data transaksi', style: TextStyle(color: Colors.grey)))
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  itemCount: _filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final trx = _filtered[index];
                    final isMasuk = trx.type == 'masuk';
                    return Card(
                      child: InkWell(
                        onTap: () async => await Navigator.push(context, MaterialPageRoute(builder: (_) => TransactionDetailScreen(transaction: trx))),
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: isMasuk ? Colors.green.withAlpha(25) : Colors.red.withAlpha(25), borderRadius: BorderRadius.circular(6)), child: Text(isMasuk ? 'MASUK' : 'KELUAR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: isMasuk ? Colors.green[700] : Colors.red[700]))),
                              const SizedBox(width: 12),
                              Expanded(child: Text(trx.itemName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                              Text('${isMasuk ? '+' : '-'}${isMasuk ? trx.quantityIn : trx.quantityOut} ${trx.itemUnit}', style: TextStyle(fontWeight: FontWeight.bold, color: isMasuk ? Colors.green[700] : Colors.red[700], fontSize: 15)),
                            ]),
                            const SizedBox(height: 8),
                            Row(children: [
                              Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(_fmt(trx.transactionDate), style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                              const Spacer(),
                              if (trx.description != null && trx.description!.isNotEmpty) Flexible(child: Text(trx.description!, style: TextStyle(color: Colors.grey[500], fontSize: 12), overflow: TextOverflow.ellipsis)),
                            ]),
                            const SizedBox(height: 8),
                            Row(children: [
                              Text('Stok: ${trx.stockBefore} \u2192 ${trx.stockAfter}', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                              const Spacer(),
                              GestureDetector(onTap: () => _delete(trx), child: Icon(Icons.delete_outline, size: 18, color: Colors.red[300])),
                              const SizedBox(width: 4),
                              Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
                            ]),
                          ]),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ]),
    );
  }
}
