import '../models/inventory.dart';
import '../models/item.dart';
import '../models/item_transaction.dart';
import '../models/user.dart';
import '../models/dashboard_stats.dart';

class MockData {
  static AppUser currentUser = AppUser(
    name: 'Administrator',
    email: 'admin@simantab.ac.id',
    role: 'admin',
  );

  static List<Inventory> inventories = [
    Inventory(id: 'inv-001', room: 'Ruang Dekan', code: 'INV-DKN-001', name: 'Meja Kerja', quantity: 2, description: 'Meja kayu jati'),
    Inventory(id: 'inv-002', room: 'Ruang Dekan', code: 'INV-DKN-002', name: 'Kursi Tamu', quantity: 6, description: 'Kursi sofa'),
    Inventory(id: 'inv-003', room: 'Ruang Kelas A', code: 'INV-RKA-001', name: 'Meja Kuliah', quantity: 40),
    Inventory(id: 'inv-004', room: 'Ruang Kelas A', code: 'INV-RKA-002', name: 'Kursi Kuliah', quantity: 40),
    Inventory(id: 'inv-005', room: 'Ruang Kelas A', code: 'INV-RKA-003', name: 'Papan Tulis', quantity: 2),
    Inventory(id: 'inv-006', room: 'Ruang Dosen', code: 'INV-DSN-001', name: 'Meja Dosen', quantity: 8),
    Inventory(id: 'inv-007', room: 'Ruang Dosen', code: 'INV-DSN-002', name: 'Komputer', quantity: 8, description: 'PC All-in-One'),
    Inventory(id: 'inv-008', room: 'Ruang Dosen', code: 'INV-DSN-003', name: 'Printer', quantity: 2),
    Inventory(id: 'inv-009', room: 'Perpustakaan', code: 'INV-PUS-001', name: 'Rak Buku', quantity: 15),
    Inventory(id: 'inv-010', room: 'Perpustakaan', code: 'INV-PUS-002', name: 'AC', quantity: 3, description: 'AC Split 2 PK'),
    Inventory(id: 'inv-011', room: 'Ruang Administrasi', code: 'INV-ADM-001', name: 'Lemari Arsip', quantity: 5),
    Inventory(id: 'inv-012', room: 'Ruang Administrasi', code: 'INV-ADM-002', name: 'Proyektor', quantity: 2),
  ];

  static List<Item> items = [
    Item(id: 'itm-001', name: 'Kertas HVS A4', unit: 'Rim', price: 55000, stock: 45, minimumStock: 10),
    Item(id: 'itm-002', name: 'Kertas HVS F4', unit: 'Rim', price: 60000, stock: 30, minimumStock: 10),
    Item(id: 'itm-003', name: 'Pulpen', unit: 'Pcs', price: 5000, stock: 120, minimumStock: 20),
    Item(id: 'itm-004', name: 'Spidol Whiteboard', unit: 'Pcs', price: 12000, stock: 35, minimumStock: 10),
    Item(id: 'itm-005', name: 'Tinta Printer', unit: 'Botol', price: 85000, stock: 3, minimumStock: 5, description: 'Tinta Epson 003'),
    Item(id: 'itm-006', name: 'Map Folder', unit: 'Pcs', price: 3500, stock: 80, minimumStock: 15),
    Item(id: 'itm-007', name: 'Amplop Coklat', unit: 'Pcs', price: 1500, stock: 200, minimumStock: 30),
    Item(id: 'itm-008', name: 'Buku Agenda', unit: 'Pcs', price: 25000, stock: 15, minimumStock: 5),
    Item(id: 'itm-009', name: 'Staples', unit: 'Pcs', price: 15000, stock: 8, minimumStock: 5),
    Item(id: 'itm-010', name: 'Isi Staples', unit: 'Box', price: 8000, stock: 25, minimumStock: 10),
    Item(id: 'itm-011', name: 'Lakban', unit: 'Roll', price: 12000, stock: 12, minimumStock: 5),
    Item(id: 'itm-012', name: 'Lem Kertas', unit: 'Botol', price: 10000, stock: 18, minimumStock: 5),
  ];

  static List<ItemTransaction> transactions = [
    ItemTransaction(id: 'trx-001', itemId: 'itm-001', itemName: 'Kertas HVS A4', itemUnit: 'Rim', transactionDate: DateTime(2025, 6, 15), type: 'masuk', quantityIn: 20, quantityOut: 0, stockBefore: 25, stockAfter: 45, createdBy: 'Admin', description: 'Pembelian dari toko'),
    ItemTransaction(id: 'trx-002', itemId: 'itm-003', itemName: 'Pulpen', itemUnit: 'Pcs', transactionDate: DateTime(2025, 6, 14), type: 'keluar', quantityIn: 0, quantityOut: 10, stockBefore: 130, stockAfter: 120, createdBy: 'Admin', description: 'Diambil oleh Bagian Akademik'),
    ItemTransaction(id: 'trx-003', itemId: 'itm-005', itemName: 'Tinta Printer', itemUnit: 'Botol', transactionDate: DateTime(2025, 6, 13), type: 'keluar', quantityIn: 0, quantityOut: 2, stockBefore: 5, stockAfter: 3, createdBy: 'Operator', description: 'Diambil oleh TU'),
    ItemTransaction(id: 'trx-004', itemId: 'itm-004', itemName: 'Spidol Whiteboard', itemUnit: 'Pcs', transactionDate: DateTime(2025, 6, 13), type: 'masuk', quantityIn: 15, quantityOut: 0, stockBefore: 20, stockAfter: 35, createdBy: 'Admin'),
    ItemTransaction(id: 'trx-005', itemId: 'itm-007', itemName: 'Amplop Coklat', itemUnit: 'Pcs', transactionDate: DateTime(2025, 6, 12), type: 'masuk', quantityIn: 100, quantityOut: 0, stockBefore: 100, stockAfter: 200, createdBy: 'Admin', description: 'Pengadaan'),
    ItemTransaction(id: 'trx-006', itemId: 'itm-002', itemName: 'Kertas HVS F4', itemUnit: 'Rim', transactionDate: DateTime(2025, 6, 11), type: 'keluar', quantityIn: 0, quantityOut: 5, stockBefore: 35, stockAfter: 30, createdBy: 'Operator', description: 'Diambil oleh Dekanat'),
    ItemTransaction(id: 'trx-007', itemId: 'itm-008', itemName: 'Buku Agenda', itemUnit: 'Pcs', transactionDate: DateTime(2025, 6, 10), type: 'keluar', quantityIn: 0, quantityOut: 3, stockBefore: 18, stockAfter: 15, createdBy: 'Admin', description: 'Diambil oleh Kemahasiswaan'),
    ItemTransaction(id: 'trx-008', itemId: 'itm-009', itemName: 'Staples', itemUnit: 'Pcs', transactionDate: DateTime(2025, 6, 9), type: 'masuk', quantityIn: 5, quantityOut: 0, stockBefore: 3, stockAfter: 8, createdBy: 'Admin'),
    ItemTransaction(id: 'trx-009', itemId: 'itm-001', itemName: 'Kertas HVS A4', itemUnit: 'Rim', transactionDate: DateTime(2025, 6, 5), type: 'keluar', quantityIn: 0, quantityOut: 10, stockBefore: 35, stockAfter: 25, createdBy: 'Operator', description: 'Diambil oleh Perpustakaan'),
    ItemTransaction(id: 'trx-010', itemId: 'itm-011', itemName: 'Lakban', itemUnit: 'Roll', transactionDate: DateTime(2025, 6, 3), type: 'keluar', quantityIn: 0, quantityOut: 3, stockBefore: 15, stockAfter: 12, createdBy: 'Admin', description: 'Diambil oleh Umum'),
  ];

  static DashboardStats getDashboardStats() {
    return DashboardStats(
      totalInventories: inventories.length,
      totalRooms: inventories.map((e) => e.room).toSet().length,
      totalItems: items.length,
      totalStock: items.fold(0, (sum, e) => sum + e.stock),
      totalMasukBulanIni: transactions.where((t) => t.type == 'masuk').length,
      totalKeluarBulanIni: transactions.where((t) => t.type == 'keluar').length,
      lowStockCount: items.where((i) => i.stock <= i.minimumStock).length,
      chartData: [
        MonthlyChartData(month: 'Jan', masuk: 45, keluar: 30),
        MonthlyChartData(month: 'Feb', masuk: 38, keluar: 35),
        MonthlyChartData(month: 'Mar', masuk: 52, keluar: 28),
        MonthlyChartData(month: 'Apr', masuk: 30, keluar: 42),
        MonthlyChartData(month: 'Mei', masuk: 40, keluar: 35),
        MonthlyChartData(month: 'Jun', masuk: 55, keluar: 33),
      ],
      recentTransactions: transactions.take(5).map((t) => RecentTransaction(
        itemName: t.itemName,
        type: t.type,
        quantity: t.type == 'masuk' ? t.quantityIn : t.quantityOut,
        date: '${t.transactionDate.day}/${t.transactionDate.month}/${t.transactionDate.year}',
      )).toList(),
      lowStockItems: items.where((i) => i.stock <= i.minimumStock).map((i) => LowStockItem(
        name: i.name,
        stock: i.stock,
        minimumStock: i.minimumStock,
      )).toList(),
    );
  }

  static List<String> get rooms => inventories.map((e) => e.room).toSet().toList();
}
