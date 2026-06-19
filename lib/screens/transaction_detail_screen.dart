import 'package:flutter/material.dart';
import '../models/item_transaction.dart';

class TransactionDetailScreen extends StatelessWidget {
  final ItemTransaction transaction;
  const TransactionDetailScreen({super.key, required this.transaction});

  String _fmt(DateTime d) => '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

  @override
  Widget build(BuildContext context) {
    final isMasuk = transaction.type == 'masuk';
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Card(
            color: isMasuk ? Colors.green.withAlpha(20) : Colors.red.withAlpha(20),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(children: [
                Icon(isMasuk ? Icons.add_circle : Icons.remove_circle, size: 40, color: isMasuk ? Colors.green : Colors.red),
                const SizedBox(width: 16),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(isMasuk ? 'BARANG MASUK' : 'BARANG KELUAR', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isMasuk ? Colors.green[700] : Colors.red[700])),
                  Text(_fmt(transaction.transactionDate), style: TextStyle(color: Colors.grey[600])),
                ]),
                const Spacer(),
                Text('${isMasuk ? '+' : '-'}${isMasuk ? transaction.quantityIn : transaction.quantityOut} ${transaction.itemUnit}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: isMasuk ? Colors.green[700] : Colors.red[700])),
              ]),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                _DTile(icon: Icons.inventory_2, label: 'Nama Barang', value: transaction.itemName),
                const Divider(), _DTile(icon: Icons.straighten, label: 'Satuan', value: transaction.itemUnit),
                const Divider(), _DTile(icon: Icons.calendar_today, label: 'Tanggal', value: _fmt(transaction.transactionDate)),
                const Divider(), _DTile(icon: Icons.person, label: 'Dibuat Oleh', value: transaction.createdBy ?? '-'),
                if (transaction.description != null && transaction.description!.isNotEmpty) ...[const Divider(), _DTile(icon: Icons.description, label: 'Keterangan', value: transaction.description!)],
              ]),
            ),
          ),
          const SizedBox(height: 16),
          Text('Pergerakan Stok', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                _SBlock(label: 'Stok Sebelum', value: '${transaction.stockBefore}', color: Colors.grey),
                const Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Icon(Icons.arrow_forward, color: Colors.grey)),
                if (isMasuk) ...[
                  _SBlock(label: 'Masuk', value: '+${transaction.quantityIn}', color: Colors.green),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Icon(Icons.arrow_forward, color: Colors.grey)),
                ] else ...[
                  _SBlock(label: 'Keluar', value: '-${transaction.quantityOut}', color: Colors.red),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Icon(Icons.arrow_forward, color: Colors.grey)),
                ],
                _SBlock(label: 'Stok Sesudah', value: '${transaction.stockAfter}', color: cs.primary),
              ]),
            ),
          ),
          if (transaction.type == 'keluar') ...[
            const SizedBox(height: 16),
            Text('Berita Acara', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Center(child: Text('BERITA ACARA PENGAMBILAN BARANG', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                  const SizedBox(height: 12),
                  Text('Nama Barang : ${transaction.itemName}'),
                  Text('Satuan      : ${transaction.itemUnit}'),
                  Text('Jumlah      : ${transaction.quantityOut}'),
                  Text('Tanggal     : ${_fmt(transaction.transactionDate)}'),
                  Text('Diambil Oleh : ${transaction.description ?? "-"}'),
                  const SizedBox(height: 8),
                  const Text('Barang tersebut dikeluarkan dari stok SIMANTAB Fakultas Hukum Universitas 17 Agustus 1945 Semarang.', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                    Column(children: [const Text('Petugas,'), const SizedBox(height: 24), const Text('(________________)'), Text(transaction.createdBy ?? '', style: const TextStyle(fontSize: 11))]),
                    Column(children: [const Text('Pengambil,'), const SizedBox(height: 24), const Text('(________________)')]),
                  ]),
                ]),
              ),
            ),
          ],
          const SizedBox(height: 24),
          Row(children: [
            Expanded(child: OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export PDF...'), backgroundColor: Colors.blue)), icon: const Icon(Icons.picture_as_pdf), label: const Text('PDF'))),
            const SizedBox(width: 8),
            Expanded(child: OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export Excel...'), backgroundColor: Colors.blue)), icon: const Icon(Icons.table_chart), label: const Text('Excel'))),
            const SizedBox(width: 8),
            Expanded(child: OutlinedButton.icon(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Export Word...'), backgroundColor: Colors.blue)), icon: const Icon(Icons.article), label: const Text('Word'))),
          ]),
        ]),
      ),
    );
  }
}

class _DTile extends StatelessWidget {
  final IconData icon; final String label; final String value;
  const _DTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(children: [
        Icon(icon, size: 18, color: Colors.grey), const SizedBox(width: 12),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        const Spacer(),
        Flexible(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500), textAlign: TextAlign.end)),
      ]),
    );
  }
}

class _SBlock extends StatelessWidget {
  final String label, value;
  final Color color;
  const _SBlock({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600]), textAlign: TextAlign.center),
      ]),
    );
  }
}
