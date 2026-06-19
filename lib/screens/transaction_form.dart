import 'package:flutter/material.dart';
import '../services/mock_data.dart';
import '../models/item.dart';
import '../models/item_transaction.dart';

class TransactionForm extends StatefulWidget {
  const TransactionForm({super.key});

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _formKey = GlobalKey<FormState>();
  Item? _selectedItem;
  String _type = 'masuk';
  final TextEditingController _qtyCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _dateCtrl = TextEditingController();
  bool _saving = false;
  List<Item> _items = [];

  @override
  void initState() {
    super.initState();
    _items = MockData.items;
    final now = DateTime.now();
    _dateCtrl.text = '${now.day}/${now.month}/${now.year}';
  }

  @override
  void dispose() {
    _qtyCtrl.dispose(); _descCtrl.dispose(); _dateCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pilih barang terlebih dahulu'), backgroundColor: Colors.red));
      return;
    }
    if (_type == 'keluar' && (int.tryParse(_qtyCtrl.text) ?? 0) > _selectedItem!.stock) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Stok tidak mencukupi. Stok tersedia: ${_selectedItem!.stock}'), backgroundColor: Colors.red));
      return;
    }
    setState(() => _saving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final qtyIn = _type == 'masuk' ? (int.tryParse(_qtyCtrl.text) ?? 0) : 0;
      final qtyOut = _type == 'keluar' ? (int.tryParse(_qtyCtrl.text) ?? 0) : 0;
      final sb = _selectedItem!.stock;
      final sa = _type == 'masuk' ? sb + qtyIn : sb - qtyOut;
      final r = ItemTransaction(
        id: 'trx-${DateTime.now().millisecondsSinceEpoch}',
        itemId: _selectedItem!.id, itemName: _selectedItem!.name, itemUnit: _selectedItem!.unit,
        transactionDate: DateTime.now(), type: _type,
        quantityIn: qtyIn, quantityOut: qtyOut,
        stockBefore: sb, stockAfter: sa,
        createdBy: MockData.currentUser.name,
        description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      );
      _selectedItem!.stock = sa;
      setState(() => _saving = false);
      Navigator.pop(context, r);
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxStock = _selectedItem?.stock ?? 0;
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text('Jenis Transaksi', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(child: _TypeOpt(icon: Icons.add_circle_outline, label: 'Barang Masuk', selected: _type == 'masuk', color: Colors.green, onTap: () => setState(() { _type = 'masuk'; _qtyCtrl.clear(); }))),
              const SizedBox(width: 12),
              Expanded(child: _TypeOpt(icon: Icons.remove_circle_outline, label: 'Barang Keluar', selected: _type == 'keluar', color: Colors.red, onTap: () => setState(() { _type = 'keluar'; _qtyCtrl.clear(); }))),
            ]),
            const SizedBox(height: 20),
            DropdownButtonFormField<Item>(
              initialValue: _selectedItem,
              decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory_2)),
              items: _items.map((i) => DropdownMenuItem(value: i, child: Text('${i.name} (${i.unit}) - Stok: ${i.stock}'))).toList(),
              onChanged: (v) => setState(() => _selectedItem = v),
              validator: (v) => v == null ? 'Pilih barang' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _dateCtrl, readOnly: true,
              decoration: const InputDecoration(labelText: 'Tanggal', prefixIcon: Icon(Icons.calendar_today)),
              onTap: () async {
                final p = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime.now());
                if (p != null) _dateCtrl.text = '${p.day}/${p.month}/${p.year}';
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _qtyCtrl, keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Jumlah ${_type == "masuk" ? "Masuk" : "Keluar"}', prefixIcon: const Icon(Icons.numbers), helperText: _selectedItem != null ? 'Stok tersedia: $maxStock' : null),
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Jumlah wajib diisi';
                final n = int.tryParse(v);
                if (n == null || n <= 0) return 'Jumlah harus > 0';
                if (_type == 'keluar' && _selectedItem != null && n > _selectedItem!.stock) return 'Melebihi stok tersedia ($maxStock)';
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descCtrl, maxLines: 2,
              decoration: InputDecoration(labelText: 'Keterangan', prefixIcon: const Icon(Icons.description), hintText: _type == 'keluar' ? 'Unit/orang yang mengambil' : 'Keterangan transaksi', alignLabelWithHint: true),
            ),
            const SizedBox(height: 32),
            if (_selectedItem != null && _qtyCtrl.text.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Stok: ${_selectedItem!.stock} ', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Icon(Icons.arrow_forward, size: 16),
                  Text(' ${_type == "masuk" ? _selectedItem!.stock + (int.tryParse(_qtyCtrl.text) ?? 0) : _selectedItem!.stock - (int.tryParse(_qtyCtrl.text) ?? 0)}', style: TextStyle(fontWeight: FontWeight.bold, color: _type == 'keluar' ? Colors.red : Colors.green)),
                ]),
              ),
              const SizedBox(height: 16),
            ],
            ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Simpan Transaksi', style: TextStyle(fontSize: 16)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _TypeOpt extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _TypeOpt({required this.icon, required this.label, required this.selected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(border: Border.all(color: selected ? color : Colors.grey[300]!, width: 2), borderRadius: BorderRadius.circular(12), color: selected ? color.withAlpha(15) : null),
        child: Column(children: [Icon(icon, size: 32, color: selected ? color : Colors.grey), const SizedBox(height: 4), Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: selected ? color : Colors.grey))]),
      ),
    );
  }
}
