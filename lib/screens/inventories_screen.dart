import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';
import '../models/inventory.dart';
import 'inventory_form.dart';

class InventoriesScreen extends StatefulWidget {
  const InventoriesScreen({super.key});

  @override
  State<InventoriesScreen> createState() => _InventoriesScreenState();
}

class _InventoriesScreenState extends State<InventoriesScreen> {
  List<Inventory> _inventories = [];
  List<Inventory> _filtered = [];
  String _search = '';
  String? _filterRoom;

  @override
  void initState() {
    super.initState();
    _inventories = List.from(MockData.inventories);
    _filtered = _inventories;
  }

  void _apply() {
    setState(() {
      _filtered = _inventories.where((inv) {
        final ms = _search.isEmpty ||
            inv.code.toLowerCase().contains(_search.toLowerCase()) ||
            inv.name.toLowerCase().contains(_search.toLowerCase()) ||
            inv.room.toLowerCase().contains(_search.toLowerCase());
        final mr = _filterRoom == null || inv.room == _filterRoom;
        return ms && mr;
      }).toList();
    });
  }

  void _add() async {
    final r = await Navigator.push<Inventory>(context, MaterialPageRoute(builder: (_) => const InventoryForm()));
    if (r != null) {
      setState(() => _inventories.add(r));
      _apply();
    }
  }

  void _edit(Inventory inv) async {
    final r = await Navigator.push<Inventory>(context, MaterialPageRoute(builder: (_) => InventoryForm(inventory: inv)));
    if (r != null) {
      setState(() {
        final i = _inventories.indexWhere((x) => x.id == r.id);
        if (i >= 0) _inventories[i] = r;
      });
      _apply();
    }
  }

  void _delete(Inventory inv) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus "${inv.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => _inventories.removeWhere((i) => i.id == inv.id));
              _apply();
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${inv.name} berhasil dihapus'), backgroundColor: Colors.green));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rooms = MockData.rooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Inventaris'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            onSelected: (f) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text('Export $f...'), backgroundColor: Colors.blue)),
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('Export PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Export Word'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/inventories'),
      floatingActionButton: FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: const Text('Tambah')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              TextField(
                decoration: InputDecoration(
                    hintText: 'Cari kode, nama, atau ruangan...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10)),
                onChanged: (v) {
                  _search = v;
                  _apply();
                },
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  FilterChip(label: const Text('Semua Ruangan'), selected: _filterRoom == null, onSelected: (_) { _filterRoom = null; _apply(); }),
                  const SizedBox(width: 8),
                  ...rooms.map((r) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(label: Text(r), selected: _filterRoom == r, onSelected: (s) { _filterRoom = s ? r : null; _apply(); }),
                      )),
                ]),
              ),
            ]),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Tidak ada data inventaris', style: TextStyle(color: Colors.grey)))
                : RefreshIndicator(
                    onRefresh: () async {
                      setState(() => _inventories = List.from(MockData.inventories));
                      _apply();
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final inv = _filtered[i];
                        return Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Row(children: [
                                Expanded(child: Text(inv.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                                Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(color: Colors.blue.withAlpha(25), borderRadius: BorderRadius.circular(8)),
                                    child: Text('Qty: ${inv.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue))),
                              ]),
                              const SizedBox(height: 8),
                              _DRow(icon: Icons.meeting_room, text: inv.room),
                              const SizedBox(height: 4),
                              _DRow(icon: Icons.qr_code, text: inv.code),
                              if (inv.description != null && inv.description!.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                _DRow(icon: Icons.description, text: inv.description!),
                              ],
                              const Divider(height: 20),
                              Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                                TextButton.icon(onPressed: () => _edit(inv), icon: const Icon(Icons.edit, size: 18), label: const Text('Edit')),
                                const SizedBox(width: 8),
                                TextButton.icon(
                                    onPressed: () => _delete(inv),
                                    icon: Icon(Icons.delete, size: 18, color: Colors.red[400]),
                                    label: Text('Hapus', style: TextStyle(color: Colors.red[400]))),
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

class _DRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _DRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(children: [Icon(icon, size: 16, color: Colors.grey), const SizedBox(width: 8), Expanded(child: Text(text, style: const TextStyle(fontSize: 14)))]);
  }
}
