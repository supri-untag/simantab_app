import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';
import '../models/item.dart';
import 'item_form.dart';

class ItemsScreen extends StatefulWidget {
  const ItemsScreen({super.key});

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  List<Item> _items = [];
  List<Item> _filtered = [];
  String _search = '';

  @override
  void initState() {
    super.initState();
    _items = List.from(MockData.items);
    _filtered = _items;
  }

  void _apply() {
    setState(() {
      _filtered = _items.where((i) {
        if (_search.isEmpty) return true;
        return i.name.toLowerCase().contains(_search.toLowerCase()) || i.unit.toLowerCase().contains(_search.toLowerCase());
      }).toList();
    });
  }

  void _add() async {
    final r = await Navigator.push<Item>(context, MaterialPageRoute(builder: (_) => const ItemForm()));
    if (r != null) { setState(() => _items.add(r)); _apply(); }
  }

  void _edit(Item item) async {
    final r = await Navigator.push<Item>(context, MaterialPageRoute(builder: (_) => ItemForm(item: item)));
    if (r != null) { setState(() { final i = _items.indexWhere((x) => x.id == r.id); if (i >= 0) _items[i] = r; }); _apply(); }
  }

  void _delete(Item item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus "${item.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(onPressed: () { Navigator.pop(ctx); setState(() => _items.removeWhere((i) => i.id == item.id)); _apply(); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.name} berhasil dihapus'), backgroundColor: Colors.green)); }, style: ElevatedButton.styleFrom(backgroundColor: Colors.red), child: const Text('Ya, Hapus')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Barang / ATK'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            onSelected: (f) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Export $f...'), backgroundColor: Colors.blue)),
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('Export PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Export Word'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/items'),
      floatingActionButton: FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: const Text('Tambah')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(hintText: 'Cari nama atau satuan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
              onChanged: (v) { _search = v; _apply(); },
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Tidak ada data barang', style: TextStyle(color: Colors.grey)))
                : RefreshIndicator(
                    onRefresh: () async { setState(() => _items = List.from(MockData.items)); _apply(); },
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = _filtered[index];
                        final low = item.stock <= item.minimumStock;
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Row(children: [
                                Expanded(child: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                                Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                    decoration: BoxDecoration(color: low ? Colors.red.withAlpha(25) : Colors.green.withAlpha(25), borderRadius: BorderRadius.circular(8)),
                                    child: Text('Stok: ${item.stock}', style: TextStyle(fontWeight: FontWeight.bold, color: low ? Colors.red : Colors.green))),
                              ]),
                              const SizedBox(height: 8),
                              Row(children: [
                                _Badge(label: item.unit, color: Colors.blue),
                                const SizedBox(width: 8),
                                _Badge(label: 'Rp ${item.price.toStringAsFixed(0)}', color: Colors.orange),
                                if (low) ...[const SizedBox(width: 8), _Badge(label: 'Stok Menipis!', color: Colors.red)],
                              ]),
                              if (item.description != null && item.description!.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(item.description!, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                              ],
                              const Divider(height: 20),
                              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                                TextButton.icon(onPressed: () => _edit(item), icon: const Icon(Icons.edit, size: 18), label: const Text('Edit')),
                                const SizedBox(width: 8),
                                TextButton.icon(onPressed: () => _delete(item), icon: Icon(Icons.delete, size: 18, color: Colors.red[400]), label: Text('Hapus', style: TextStyle(color: Colors.red[400]))),
                              ]),
                            ]),
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;
  const _Badge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: color.withAlpha(25), borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w500)),
    );
  }
}
