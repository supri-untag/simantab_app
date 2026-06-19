import 'package:flutter/material.dart';
import '../models/inventory.dart';

class InventoryForm extends StatefulWidget {
  final Inventory? inventory;
  const InventoryForm({super.key, this.inventory});

  @override
  State<InventoryForm> createState() => _InventoryFormState();
}

class _InventoryFormState extends State<InventoryForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _room, _code, _name, _qty, _desc;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final inv = widget.inventory;
    _room = TextEditingController(text: inv?.room ?? '');
    _code = TextEditingController(text: inv?.code ?? '');
    _name = TextEditingController(text: inv?.name ?? '');
    _qty = TextEditingController(text: inv?.quantity.toString() ?? '0');
    _desc = TextEditingController(text: inv?.description ?? '');
  }

  @override
  void dispose() {
    _room.dispose(); _code.dispose(); _name.dispose(); _qty.dispose(); _desc.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final r = Inventory(
        id: widget.inventory?.id ?? 'inv-${DateTime.now().millisecondsSinceEpoch}',
        room: _room.text.trim(),
        code: _code.text.trim(),
        name: _name.text.trim(),
        quantity: int.tryParse(_qty.text) ?? 0,
        description: _desc.text.trim().isEmpty ? null : _desc.text.trim(),
      );
      setState(() => _saving = false);
      Navigator.pop(context, r);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.inventory != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Inventaris' : 'Tambah Inventaris')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            TextFormField(controller: _room, decoration: const InputDecoration(labelText: 'Ruangan', prefixIcon: Icon(Icons.meeting_room)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Ruangan wajib diisi' : null),
            const SizedBox(height: 16),
            TextFormField(controller: _code, decoration: const InputDecoration(labelText: 'Kode', prefixIcon: Icon(Icons.qr_code)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Kode wajib diisi' : null),
            const SizedBox(height: 16),
            TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null),
            const SizedBox(height: 16),
            TextFormField(controller: _qty, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah', prefixIcon: Icon(Icons.numbers)), validator: (v) { if (v == null || v.trim().isEmpty) return 'Jumlah wajib diisi'; if (int.tryParse(v) == null || int.parse(v) < 0) return 'Jumlah minimal 0'; return null; }),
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
