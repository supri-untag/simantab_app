import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemForm extends StatefulWidget {
  final Item? item;
  const ItemForm({super.key, this.item});

  @override
  State<ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends State<ItemForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name, _unit, _price, _stock, _minStock, _desc;
  bool _saving = false;
  static const _units = ['Pcs', 'Box', 'Rim', 'Pak', 'Unit', 'Botol', 'Roll', 'Lembar', 'Dus', 'Lusin'];

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.item?.name ?? '');
    _unit = TextEditingController(text: widget.item?.unit ?? '');
    _price = TextEditingController(text: widget.item?.price.toString() ?? '0');
    _stock = TextEditingController(text: widget.item?.stock.toString() ?? '0');
    _minStock = TextEditingController(text: widget.item?.minimumStock.toString() ?? '0');
    _desc = TextEditingController(text: widget.item?.description ?? '');
  }

  @override
  void dispose() {
    _name.dispose(); _unit.dispose(); _price.dispose(); _stock.dispose(); _minStock.dispose(); _desc.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final r = Item(
        id: widget.item?.id ?? 'itm-${DateTime.now().millisecondsSinceEpoch}',
        name: _name.text.trim(),
        unit: _unit.text.trim(),
        price: double.tryParse(_price.text) ?? 0,
        stock: int.tryParse(_stock.text) ?? 0,
        minimumStock: int.tryParse(_minStock.text) ?? 0,
        description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
      );
      setState(() => _saving = false);
      Navigator.pop(context, r);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.item != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Barang/ATK' : 'Tambah Barang/ATK')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory_2)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama barang wajib diisi' : null),
            const SizedBox(height: 16),
            Autocomplete<String>(
              optionsBuilder: (tev) => _units.where((u) => u.toLowerCase().contains(tev.text.toLowerCase())),
              initialValue: TextEditingValue(text: _unit.text),
              fieldViewBuilder: (ctx, ctrl, fn, onSubmit) => TextFormField(
                controller: ctrl, focusNode: fn,
                decoration: const InputDecoration(labelText: 'Satuan', prefixIcon: Icon(Icons.straighten), suffixIcon: Icon(Icons.arrow_drop_down)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Satuan wajib diisi' : null,
                onChanged: (_) => _unit.text = ctrl.text,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(controller: _price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Harga (Rp)', prefixIcon: Icon(Icons.attach_money)), validator: (v) { if (v == null || v.trim().isEmpty) return 'Harga wajib diisi'; if (double.tryParse(v) == null || double.parse(v) < 0) return 'Harga minimal 0'; return null; }),
            const SizedBox(height: 16),
            TextFormField(controller: _stock, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stok Awal', prefixIcon: Icon(Icons.all_inbox)), validator: (v) { if (v != null && v.trim().isNotEmpty && (int.tryParse(v) == null || int.parse(v) < 0)) return 'Stok minimal 0'; return null; }),
            const SizedBox(height: 16),
            TextFormField(controller: _minStock, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Stok Minimum', prefixIcon: Icon(Icons.warning_amber))),
            const SizedBox(height: 16),
            TextFormField(controller: _desc, maxLines: 3, decoration: const InputDecoration(labelText: 'Keterangan', prefixIcon: Icon(Icons.description), alignLabelWithHint: true)),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
              child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Simpan', style: TextStyle(fontSize: 16)),
            ),
          ]),
        ),
      ),
    );
  }
}
