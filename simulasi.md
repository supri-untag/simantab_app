# SIMULASI TAMPILAN ANDROID - SIMANTAB

Dokumen ini berisi source code Flutter lengkap untuk simulasi tampilan aplikasi **SIMANTAB** (Sistem Informasi Manajemen Inventaris dan ATK/Barang) pada Android.

---

## Daftar Isi

1. [Struktur File](#struktur-file)
2. [main.dart](#maindart)
3. [Model Data](#model-data)
4. [Mock Data Service](#mock-data-service)
5. [Drawer / Sidebar](#drawer-sidebar)
6. [Login Screen](#login-screen)
7. [Dashboard Screen](#dashboard-screen)
8. [Inventaris Screen](#inventaris-screen)
9. [Barang ATK Screen](#barang-atk-screen)
10. [Transaksi Barang Screen](#transaksi-barang-screen)
11. [Laporan Inventaris Screen](#laporan-inventaris-screen)
12. [Laporan Stok Barang Screen](#laporan-stok-barang-screen)
13. [Laporan Transaksi Screen](#laporan-transaksi-screen)
14. [Form Tambah/Edit Inventaris](#form-tambahedit-inventaris)
15. [Form Tambah/Edit Barang ATK](#form-tambahedit-barang-atk)
16. [Form Tambah Transaksi](#form-tambah-transaksi)
17. [Detail Transaksi Screen](#detail-transaksi-screen)
18. [Profil & Lock Screen](#profil--lock-screen)

---

## Struktur File

```
lib/
├── main.dart
├── models/
│   ├── inventory.dart
│   ├── item.dart
│   ├── item_transaction.dart
│   ├── user.dart
│   └── dashboard_stats.dart
├── services/
│   └── mock_data.dart
├── widgets/
│   ├── simantab_drawer.dart
│   ├── confirmation_dialog.dart
│   └── loading_overlay.dart
├── screens/
│   ├── login_screen.dart
│   ├── dashboard_screen.dart
│   ├── inventories_screen.dart
│   ├── items_screen.dart
│   ├── item_transactions_screen.dart
│   ├── report_inventories_screen.dart
│   ├── report_items_screen.dart
│   ├── report_transactions_screen.dart
│   ├── profile_screen.dart
│   ├── lock_screen.dart
│   ├── inventory_form.dart
│   ├── item_form.dart
│   ├── transaction_form.dart
│   └── transaction_detail_screen.dart
```

---

## main.dart

```dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/inventories_screen.dart';
import 'screens/items_screen.dart';
import 'screens/item_transactions_screen.dart';
import 'screens/report_inventories_screen.dart';
import 'screens/report_items_screen.dart';
import 'screens/report_transactions_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/lock_screen.dart';
import 'services/mock_data.dart';

void main() {
  runApp(const SimantabApp());
}

class SimantabApp extends StatelessWidget {
  const SimantabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIMANTAB',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1A237E),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 1,
          scrolledUnderElevation: 2,
        ),
        cardTheme: CardThemeData(
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/inventories': (context) => const InventoriesScreen(),
        '/items': (context) => const ItemsScreen(),
        '/item-transactions': (context) => const ItemTransactionsScreen(),
        '/reports/inventories': (context) => const ReportInventoriesScreen(),
        '/reports/items': (context) => const ReportItemsScreen(),
        '/reports/transactions': (context) => const ReportTransactionsScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/lockscreen': (context) => const LockScreen(),
      },
    );
  }
}
```

---

## Model Data

### models/inventory.dart

```dart
class Inventory {
  final String id;
  final String room;
  final String code;
  final String name;
  int quantity;
  final String? description;

  Inventory({
    required this.id,
    required this.room,
    required this.code,
    required this.name,
    required this.quantity,
    this.description,
  });
}
```

### models/item.dart

```dart
class Item {
  final String id;
  final String name;
  final String unit;
  final double price;
  int stock;
  final int minimumStock;
  final String? description;

  Item({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.stock,
    this.minimumStock = 0,
    this.description,
  });
}
```

### models/item_transaction.dart

```dart
class ItemTransaction {
  final String id;
  final String itemId;
  final String itemName;
  final String itemUnit;
  final DateTime transactionDate;
  final String? description;
  final String type; // 'masuk' atau 'keluar'
  final int quantityIn;
  final int quantityOut;
  final int stockBefore;
  final int stockAfter;
  final String? createdBy;

  ItemTransaction({
    required this.id,
    required this.itemId,
    required this.itemName,
    required this.itemUnit,
    required this.transactionDate,
    this.description,
    required this.type,
    required this.quantityIn,
    required this.quantityOut,
    required this.stockBefore,
    required this.stockAfter,
    this.createdBy,
  });
}
```

### models/user.dart

```dart
class AppUser {
  final String name;
  final String email;
  final String role; // 'admin' atau 'operator'

  AppUser({
    required this.name,
    required this.email,
    required this.role,
  });

  bool get isAdmin => role == 'admin';
  bool get isOperator => role == 'operator';
}
```

### models/dashboard_stats.dart

```dart
class DashboardStats {
  final int totalInventories;
  final int totalRooms;
  final int totalItems;
  final int totalStock;
  final int totalMasukBulanIni;
  final int totalKeluarBulanIni;
  final int lowStockCount;
  final List<MonthlyChartData> chartData;
  final List<RecentTransaction> recentTransactions;
  final List<LowStockItem> lowStockItems;

  DashboardStats({
    required this.totalInventories,
    required this.totalRooms,
    required this.totalItems,
    required this.totalStock,
    required this.totalMasukBulanIni,
    required this.totalKeluarBulanIni,
    required this.lowStockCount,
    required this.chartData,
    required this.recentTransactions,
    required this.lowStockItems,
  });
}

class MonthlyChartData {
  final String month;
  final int masuk;
  final int keluar;
  MonthlyChartData({required this.month, required this.masuk, required this.keluar});
}

class RecentTransaction {
  final String itemName;
  final String type;
  final int quantity;
  final String date;
  RecentTransaction({required this.itemName, required this.type, required this.quantity, required this.date});
}

class LowStockItem {
  final String name;
  final int stock;
  final int minimumStock;
  LowStockItem({required this.name, required this.stock, required this.minimumStock});
}
```

---

## Mock Data Service

### services/mock_data.dart

```dart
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
  
  static List<ItemTransaction> getTransactionsByItem(String itemId) {
    return transactions.where((t) => t.itemId == itemId).toList();
  }
}
```

---

## Drawer / Sidebar

### widgets/simantab_drawer.dart

```dart
import 'package:flutter/material.dart';
import '../services/mock_data.dart';

class SimantabDrawer extends StatelessWidget {
  final String currentRoute;

  const SimantabDrawer({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.primary,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: colorScheme.onPrimary.withAlpha(50),
                    child: Icon(Icons.person, size: 35, color: colorScheme.onPrimary),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user.name,
                    style: TextStyle(
                      color: colorScheme.onPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    style: TextStyle(color: colorScheme.onPrimary.withAlpha(179), fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: user.isAdmin ? Colors.amber : Colors.green,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      user.role.toUpperCase(),
                      style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(context, Icons.dashboard_outlined, 'Dashboard', '/dashboard'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildDrawerItem(context, Icons.business_outlined, 'Inventaris', '/inventories'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildDrawerItem(context, Icons.inventory_2_outlined, 'Barang / ATK', '/items'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildDrawerItem(context, Icons.swap_horiz_outlined, 'Transaksi Barang', '/item-transactions'),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  _buildExpandableDrawerItem(
                    context,
                    Icons.description_outlined,
                    'Laporan',
                    [
                      _SubMenuItem(icon: Icons.circle, label: 'Laporan Inventaris', route: '/reports/inventories'),
                      _SubMenuItem(icon: Icons.circle, label: 'Laporan Stok Barang', route: '/reports/items'),
                      _SubMenuItem(icon: Icons.circle, label: 'Laporan Transaksi', route: '/reports/transactions'),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text('Profil'),
              onTap: () {
                Navigator.pop(context);
                if (currentRoute != '/profile') {
                  Navigator.pushNamed(context, '/profile');
                }
              },
            ),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red[400]),
              title: Text('Logout', style: TextStyle(color: Colors.red[400])),
              onTap: () => _showLogoutConfirmation(context),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String label, String route) {
    final isSelected = currentRoute == route;
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: isSelected ? colorScheme.primary : null),
      title: Text(
        label,
        style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? colorScheme.primary : null),
      ),
      selected: isSelected,
      selectedTileColor: colorScheme.primary.withAlpha(25),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      onTap: () {
        Navigator.pop(context);
        if (currentRoute != route) {
          Navigator.pushNamedAndRemoveUntil(context, route, (r) => r.settings.name == '/dashboard');
        }
      },
    );
  }

  Widget _buildExpandableDrawerItem(BuildContext context, IconData icon, String label, List<_SubMenuItem> children) {
    final isExpanded = children.any((c) => currentRoute == c.route);
    final colorScheme = Theme.of(context).colorScheme;

    return ExpansionTile(
      leading: Icon(icon, color: isExpanded ? colorScheme.primary : null),
      title: Text(
        label,
        style: TextStyle(fontWeight: isExpanded ? FontWeight.bold : FontWeight.normal, color: isExpanded ? colorScheme.primary : null),
      ),
      initiallyExpanded: isExpanded,
      children: children.map((child) => ListTile(
        leading: Icon(child.icon, size: 10),
        title: Text(child.label, style: const TextStyle(fontSize: 14)),
        selected: currentRoute == child.route,
        selectedTileColor: colorScheme.primary.withAlpha(25),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        onTap: () {
          Navigator.pop(context);
          if (currentRoute != child.route) {
            Navigator.pushNamed(context, child.route);
          }
        },
      )).toList(),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Logout'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}

class _SubMenuItem {
  final IconData icon;
  final String label;
  final String route;
  _SubMenuItem({required this.icon, required this.label, required this.route});
}
```

---

## Login Screen

### screens/login_screen.dart

```dart
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController(text: 'admin@simantab.ac.id');
  final _passwordController = TextEditingController(text: 'password');
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() => _isLoading = false);
      
      final email = _emailController.text.trim();
      if (email == 'admin@simantab.ac.id' && _passwordController.text == 'password') {
        Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
      } else if (email == 'operator@simantab.ac.id' && _passwordController.text == 'password') {
        Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (route) => false);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email atau password salah'), backgroundColor: Colors.red),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inventory_2, size: 72, color: colorScheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      'SIMANTAB',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold, color: colorScheme.primary),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Sistem Informasi Manajemen\nInventaris dan ATK/Barang',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Fakultas Hukum UNTAG Semarang',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[500]),
                    ),
                    const SizedBox(height: 40),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email_outlined),
                        hintText: 'Masukkan email',
                      ),
                      validator: (v) => (v == null || v.trim().isEmpty) ? 'Email wajib diisi' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: const Icon(Icons.lock_outlined),
                        hintText: 'Masukkan password',
                        suffixIcon: IconButton(
                          icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: (v) => (v == null || v.isEmpty) ? 'Password wajib diisi' : null,
                      onFieldSubmitted: (_) => _login(),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _login,
                        child: _isLoading
                            ? const SizedBox(
                                height: 20, width: 20,
                                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                              )
                            : const Text('MASUK', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      '\u00a9 Fakultas Hukum Universitas 17 Agustus 1945 Semarang',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[400]),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

---

## Dashboard Screen

### screens/dashboard_screen.dart

```dart
import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';
import '../models/dashboard_stats.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DashboardStats _stats;

  @override
  void initState() {
    super.initState();
    _stats = MockData.getDashboardStats();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SIMANTAB'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lock_outline),
            tooltip: 'Kunci Layar',
            onPressed: () => Navigator.pushNamed(context, '/lockscreen'),
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/dashboard'),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() => _stats = MockData.getDashboardStats());
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dashboard', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Ringkasan data inventaris dan ATK', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey)),
              const SizedBox(height: 16),

              // Stat Cards Row 1
              Row(
                children: [
                  Expanded(child: _StatCard(icon: Icons.inventory, label: 'Total Inventaris', value: '${_stats.totalInventories}', color: Colors.blue)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(icon: Icons.meeting_room, label: 'Total Ruangan', value: '${_stats.totalRooms}', color: Colors.teal)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _StatCard(icon: Icons.category, label: 'Jenis Barang/ATK', value: '${_stats.totalItems}', color: Colors.orange)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(icon: Icons.all_inbox, label: 'Total Stok Barang', value: '${_stats.totalStock}', color: Colors.purple)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _StatCard(icon: Icons.add_circle_outline, label: 'Barang Masuk (Bln Ini)', value: '${_stats.totalMasukBulanIni}', color: Colors.green)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(icon: Icons.remove_circle_outline, label: 'Barang Keluar (Bln Ini)', value: '${_stats.totalKeluarBulanIni}', color: Colors.red)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _StatCard(icon: Icons.warning_amber, label: 'Stok Menipis', value: '${_stats.lowStockCount}', color: colorScheme.error)),
                  const SizedBox(width: 12),
                  const Expanded(child: SizedBox.shrink()),
                ],
              ),
              const SizedBox(height: 24),

              // Chart
              Text('Grafik Transaksi Bulanan', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: _BarChartWidget(data: _stats.chartData),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Transaksi Terbaru
              Text('Transaksi Terbaru', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: _stats.recentTransactions.map((t) => ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      radius: 16,
                      backgroundColor: t.type == 'masuk' ? Colors.green.withAlpha(30) : Colors.red.withAlpha(30),
                      child: Icon(t.type == 'masuk' ? Icons.add : Icons.remove, size: 16, color: t.type == 'masuk' ? Colors.green : Colors.red),
                    ),
                    title: Text(t.itemName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    subtitle: Text(t.date, style: const TextStyle(fontSize: 12)),
                    trailing: Text(
                      '${t.type == "masuk" ? "+" : "-"}${t.quantity}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: t.type == 'masuk' ? Colors.green : Colors.red,
                      ),
                    ),
                  )).toList(),
                ),
              ),
              const SizedBox(height: 24),

              // Stok Menipis
              if (_stats.lowStockItems.isNotEmpty) ...[
                Text('Barang dengan Stok Menipis', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: Colors.red[700])),
                const SizedBox(height: 12),
                Card(
                  color: Colors.red.withAlpha(15),
                  child: Column(
                    children: _stats.lowStockItems.map((i) => ListTile(
                      dense: true,
                      leading: Icon(Icons.warning, color: Colors.amber[700], size: 20),
                      title: Text(i.name, style: const TextStyle(fontSize: 14)),
                      trailing: Text(
                        'Stok: ${i.stock} (Min: ${i.minimumStock})',
                        style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold, fontSize: 13),
                      ),
                    )).toList(),
                  ),
                ),
              ],
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const Spacer(),
                Text(value, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: color)),
              ],
            ),
            const SizedBox(height: 8),
            Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }
}

class _BarChartWidget extends StatelessWidget {
  final List<MonthlyChartData> data;

  const _BarChartWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    final maxVal = data.fold(0.0, (max, d) => d.masuk > max ? d.masuk.toDouble() : d.keluar > max ? d.keluar.toDouble() : max);
    if (maxVal == 0) maxVal;
    final maxValFinal = maxVal == 0 ? 1.0 : maxVal;

    return Column(
      children: [
        Row(
          children: [
            _LegendItem(color: Colors.green, label: 'Masuk'),
            const SizedBox(width: 24),
            _LegendItem(color: Colors.red, label: 'Keluar'),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: data.map((d) {
              final masukH = (d.masuk / maxValFinal) * 140;
              final keluarH = (d.keluar / maxValFinal) * 140;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(height: masukH > 0 ? masukH : 2, width: 16, decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(height: 2),
                      Container(height: keluarH > 0 ? keluarH : 2, width: 16, decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(height: 4),
                      Text(d.month, style: const TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
```

---

## Inventaris Screen

### screens/inventories_screen.dart

```dart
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
  String _searchQuery = '';
  String? _filterRoom;

  @override
  void initState() {
    super.initState();
    _inventories = List.from(MockData.inventories);
    _filtered = _inventories;
  }

  void _applyFilter() {
    setState(() {
      _filtered = _inventories.where((inv) {
        final matchSearch = _searchQuery.isEmpty ||
            inv.code.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            inv.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            inv.room.toLowerCase().contains(_searchQuery.toLowerCase());
        final matchRoom = _filterRoom == null || inv.room == _filterRoom;
        return matchSearch && matchRoom;
      }).toList();
    });
  }

  void _addInventory() async {
    final result = await Navigator.push<Inventory>(
      context,
      MaterialPageRoute(builder: (_) => const InventoryForm()),
    );
    if (result != null) {
      setState(() {
        _inventories.add(result);
      });
      _applyFilter();
    }
  }

  void _editInventory(Inventory inv) async {
    final result = await Navigator.push<Inventory>(
      context,
      MaterialPageRoute(builder: (_) => InventoryForm(inventory: inv)),
    );
    if (result != null) {
      setState(() {
        final idx = _inventories.indexWhere((i) => i.id == result.id);
        if (idx >= 0) _inventories[idx] = result;
      });
      _applyFilter();
    }
  }

  void _deleteInventory(Inventory inv) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus inventaris "${inv.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _inventories.removeWhere((i) => i.id == inv.id);
              });
              _applyFilter();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${inv.name} berhasil dihapus'), backgroundColor: Colors.green),
              );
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
            tooltip: 'Export',
            onSelected: (format) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Mengexport data dalam format $format...'), backgroundColor: Colors.blue),
              );
            },
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('Export PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Export Word'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/inventories'),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addInventory,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari kode, nama, atau ruangan...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  onChanged: (v) {
                    _searchQuery = v;
                    _applyFilter();
                  },
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(
                        label: const Text('Semua Ruangan'),
                        selected: _filterRoom == null,
                        onSelected: (_) {
                          _filterRoom = null;
                          _applyFilter();
                        },
                      ),
                      const SizedBox(width: 8),
                      ...rooms.map((room) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(room),
                          selected: _filterRoom == room,
                          onSelected: (selected) {
                            _filterRoom = selected ? room : null;
                            _applyFilter();
                          },
                        ),
                      )),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Tidak ada data inventaris', style: TextStyle(color: Colors.grey)))
                : RefreshIndicator(
                    onRefresh: () async {
                      setState(() {
                        _inventories = List.from(MockData.inventories);
                      });
                      _applyFilter();
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final inv = _filtered[index];
                        return _InventoryCard(
                          inventory: inv,
                          onEdit: () => _editInventory(inv),
                          onDelete: () => _deleteInventory(inv),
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

class _InventoryCard extends StatelessWidget {
  final Inventory inventory;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _InventoryCard({required this.inventory, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(inventory.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.blue.withAlpha(25), borderRadius: BorderRadius.circular(8)),
                  child: Text('Qty: ${inventory.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _DetailRow(icon: Icons.meeting_room, text: inventory.room),
            const SizedBox(height: 4),
            _DetailRow(icon: Icons.qr_code, text: inventory.code),
            if (inventory.description != null && inventory.description!.isNotEmpty) ...[
              const SizedBox(height: 4),
              _DetailRow(icon: Icons.description, text: inventory.description!),
            ],
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit, size: 18),
                  label: const Text('Edit'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, size: 18, color: Colors.red[400]),
                  label: Text('Hapus', style: TextStyle(color: Colors.red[400])),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _DetailRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}
```

---

## Form Tambah/Edit Inventaris

### screens/inventory_form.dart

```dart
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
  late final TextEditingController _roomCtrl;
  late final TextEditingController _codeCtrl;
  late final TextEditingController _nameCtrl;
  late final TextEditingController _qtyCtrl;
  late final TextEditingController _descCtrl;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final inv = widget.inventory;
    _roomCtrl = TextEditingController(text: inv?.room ?? '');
    _codeCtrl = TextEditingController(text: inv?.code ?? '');
    _nameCtrl = TextEditingController(text: inv?.name ?? '');
    _qtyCtrl = TextEditingController(text: inv?.quantity.toString() ?? '0');
    _descCtrl = TextEditingController(text: inv?.description ?? '');
  }

  @override
  void dispose() {
    _roomCtrl.dispose();
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      final result = Inventory(
        id: widget.inventory?.id ?? 'inv-${DateTime.now().millisecondsSinceEpoch}',
        room: _roomCtrl.text.trim(),
        code: _codeCtrl.text.trim(),
        name: _nameCtrl.text.trim(),
        quantity: int.tryParse(_qtyCtrl.text) ?? 0,
        description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      );
      setState(() => _isSaving = false);
      Navigator.pop(context, result);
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _roomCtrl,
                decoration: const InputDecoration(labelText: 'Ruangan', prefixIcon: Icon(Icons.meeting_room)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Ruangan wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _codeCtrl,
                decoration: const InputDecoration(labelText: 'Kode', prefixIcon: Icon(Icons.qr_code)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Kode wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Jumlah', prefixIcon: Icon(Icons.numbers)),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Jumlah wajib diisi';
                  if (int.tryParse(v) == null || int.parse(v) < 0) return 'Jumlah minimal 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Keterangan', prefixIcon: Icon(Icons.description), alignLabelWithHint: true),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                child: _isSaving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Simpan', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Barang ATK Screen

### screens/items_screen.dart

```dart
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
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _items = List.from(MockData.items);
    _filtered = _items;
  }

  void _applyFilter() {
    setState(() {
      _filtered = _items.where((i) {
        if (_searchQuery.isEmpty) return true;
        return i.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            i.unit.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    });
  }

  void _addItem() async {
    final result = await Navigator.push<Item>(
      context,
      MaterialPageRoute(builder: (_) => const ItemForm()),
    );
    if (result != null) {
      setState(() => _items.add(result));
      _applyFilter();
    }
  }

  void _editItem(Item item) async {
    final result = await Navigator.push<Item>(
      context,
      MaterialPageRoute(builder: (_) => ItemForm(item: item)),
    );
    if (result != null) {
      setState(() {
        final idx = _items.indexWhere((i) => i.id == result.id);
        if (idx >= 0) _items[idx] = result;
      });
      _applyFilter();
    }
  }

  void _deleteItem(Item item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: Text('Apakah Anda yakin ingin menghapus barang "${item.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => _items.removeWhere((i) => i.id == item.id));
              _applyFilter();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.name} berhasil dihapus'), backgroundColor: Colors.green));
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Barang / ATK'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            tooltip: 'Export',
            onSelected: (format) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Mengexport data dalam format $format...'), backgroundColor: Colors.blue));
            },
            itemBuilder: (ctx) => [
              const PopupMenuItem(value: 'PDF', child: ListTile(leading: Icon(Icons.picture_as_pdf), title: Text('Export PDF'), dense: true)),
              const PopupMenuItem(value: 'Excel', child: ListTile(leading: Icon(Icons.table_chart), title: Text('Export Excel'), dense: true)),
              const PopupMenuItem(value: 'Word', child: ListTile(leading: Icon(Icons.article), title: Text('Export Word'), dense: true)),
            ],
          ),
        ],
      ),
      drawer: const SimantabDrawer(currentRoute: '/items'),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari nama atau satuan...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              onChanged: (v) {
                _searchQuery = v;
                _applyFilter();
              },
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Tidak ada data barang', style: TextStyle(color: Colors.grey)))
                : RefreshIndicator(
                    onRefresh: () async {
                      setState(() => _items = List.from(MockData.items));
                      _applyFilter();
                    },
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: _filtered.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final item = _filtered[index];
                        final isLowStock = item.stock <= item.minimumStock;
                        return _ItemCard(
                          item: item,
                          isLowStock: isLowStock,
                          onEdit: () => _editItem(item),
                          onDelete: () => _deleteItem(item),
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

class _ItemCard extends StatelessWidget {
  final Item item;
  final bool isLowStock;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ItemCard({required this.item, required this.isLowStock, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: isLowStock ? Colors.red.withAlpha(25) : Colors.green.withAlpha(25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Stok: ${item.stock}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: isLowStock ? Colors.red : Colors.green),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _Badge(label: item.unit, color: Colors.blue),
                const SizedBox(width: 8),
                _Badge(label: 'Rp ${item.price.toStringAsFixed(0)}', color: Colors.orange),
                if (isLowStock) ...[
                  const SizedBox(width: 8),
                  _Badge(label: 'Stok Menipis!', color: Colors.red),
                ],
              ],
            ),
            if (item.description != null && item.description!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(item.description!, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            ],
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(onPressed: onEdit, icon: const Icon(Icons.edit, size: 18), label: const Text('Edit')),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: onDelete,
                  icon: Icon(Icons.delete, size: 18, color: Colors.red[400]),
                  label: Text('Hapus', style: TextStyle(color: Colors.red[400])),
                ),
              ],
            ),
          ],
        ),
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
```

---

## Form Tambah/Edit Barang ATK

### screens/item_form.dart

```dart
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
  late final TextEditingController _nameCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _priceCtrl;
  late final TextEditingController _stockCtrl;
  late final TextEditingController _minStockCtrl;
  late final TextEditingController _descCtrl;
  bool _isSaving = false;

  static const _units = ['Pcs', 'Box', 'Rim', 'Pak', 'Unit', 'Botol', 'Roll', 'Lembar', 'Dus', 'Lusin'];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.item?.name ?? '');
    _unitCtrl = TextEditingController(text: widget.item?.unit ?? '');
    _priceCtrl = TextEditingController(text: widget.item?.price.toString() ?? '0');
    _stockCtrl = TextEditingController(text: widget.item?.stock.toString() ?? '0');
    _minStockCtrl = TextEditingController(text: widget.item?.minimumStock.toString() ?? '0');
    _descCtrl = TextEditingController(text: widget.item?.description ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _unitCtrl.dispose(); _priceCtrl.dispose();
    _stockCtrl.dispose(); _minStockCtrl.dispose(); _descCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      final result = Item(
        id: widget.item?.id ?? 'itm-${DateTime.now().millisecondsSinceEpoch}',
        name: _nameCtrl.text.trim(),
        unit: _unitCtrl.text.trim(),
        price: double.tryParse(_priceCtrl.text) ?? 0,
        stock: int.tryParse(_stockCtrl.text) ?? 0,
        minimumStock: int.tryParse(_minStockCtrl.text) ?? 0,
        description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      );
      setState(() => _isSaving = false);
      Navigator.pop(context, result);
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory_2)),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Nama barang wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              Autocomplete<String>(
                optionsBuilder: (textEditingValue) => _units.where((u) => u.toLowerCase().contains(textEditingValue.text.toLowerCase())),
                initialValue: TextEditingValue(text: _unitCtrl.text),
                fieldViewBuilder: (ctx, controller, focusNode, onSubmit) => TextFormField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(labelText: 'Satuan', prefixIcon: Icon(Icons.straighten), suffixIcon: Icon(Icons.arrow_drop_down)),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Satuan wajib diisi' : null,
                  onChanged: (_) => _unitCtrl.text = controller.text,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Harga (Rp)', prefixIcon: Icon(Icons.attach_money)),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Harga wajib diisi';
                  if (double.tryParse(v) == null || double.parse(v) < 0) return 'Harga minimal 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stockCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stok Awal', prefixIcon: Icon(Icons.all_inbox)),
                validator: (v) {
                  if (v != null && v.trim().isNotEmpty && (int.tryParse(v) == null || int.parse(v) < 0)) return 'Stok minimal 0';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _minStockCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stok Minimum', prefixIcon: Icon(Icons.warning_amber)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Keterangan', prefixIcon: Icon(Icons.description), alignLabelWithHint: true),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                child: _isSaving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Simpan', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Transaksi Barang Screen

### screens/item_transactions_screen.dart

```dart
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
  String _searchQuery = '';
  String? _filterType;

  @override
  void initState() {
    super.initState();
    _transactions = List.from(MockData.transactions);
    _filtered = _transactions;
  }

  void _applyFilter() {
    setState(() {
      _filtered = _transactions.where((t) {
        final matchSearch = _searchQuery.isEmpty ||
            t.itemName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            (t.description?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false);
        final matchType = _filterType == null || t.type == _filterType;
        return matchSearch && matchType;
      }).toList();
    });
  }

  void _addTransaction() async {
    final result = await Navigator.push<ItemTransaction>(
      context,
      MaterialPageRoute(builder: (_) => const TransactionForm()),
    );
    if (result != null) {
      setState(() => _transactions.insert(0, result));
      _applyFilter();
    }
  }

  void _deleteTransaction(ItemTransaction trx) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Apakah Anda yakin ingin menghapus transaksi ini?\n\nStok akan dikembalikan seperti semula.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() => _transactions.removeWhere((t) => t.id == trx.id));
              _applyFilter();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Transaksi berhasil dihapus dan stok telah disesuaikan'), backgroundColor: Colors.green));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Ya, Hapus'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) => '${dt.day}/${dt.month}/${dt.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi Barang'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.download),
            tooltip: 'Export',
            onSelected: (format) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Mengexport data $format...'), backgroundColor: Colors.blue));
            },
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addTransaction,
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari nama barang atau keterangan...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  ),
                  onChanged: (v) { _searchQuery = v; _applyFilter(); },
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(label: const Text('Semua'), selected: _filterType == null, onSelected: (_) { _filterType = null; _applyFilter(); }),
                      const SizedBox(width: 8),
                      FilterChip(
                        avatar: Icon(Icons.add_circle, size: 16, color: Colors.green),
                        label: const Text('Masuk'),
                        selected: _filterType == 'masuk',
                        selectedColor: Colors.green.withAlpha(40),
                        onSelected: (s) { _filterType = s ? 'masuk' : null; _applyFilter(); },
                      ),
                      const SizedBox(width: 8),
                      FilterChip(
                        avatar: Icon(Icons.remove_circle, size: 16, color: Colors.red),
                        label: const Text('Keluar'),
                        selected: _filterType == 'keluar',
                        selectedColor: Colors.red.withAlpha(40),
                        onSelected: (s) { _filterType = s ? 'keluar' : null; _applyFilter(); },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Tidak ada data transaksi', style: TextStyle(color: Colors.grey)))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final trx = _filtered[index];
                      return _TransactionCard(
                        transaction: trx,
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (_) => TransactionDetailScreen(transaction: trx)));
                        },
                        onDelete: () => _deleteTransaction(trx),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final ItemTransaction transaction;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _TransactionCard({required this.transaction, required this.onTap, required this.onDelete});

  String _formatDate(DateTime dt) => '${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year}';

  @override
  Widget build(BuildContext context) {
    final isMasuk = transaction.type == 'masuk';
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isMasuk ? Colors.green.withAlpha(25) : Colors.red.withAlpha(25),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(isMasuk ? 'MASUK' : 'KELUAR', style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 11, color: isMasuk ? Colors.green[700] : Colors.red[700]),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(transaction.itemName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15))),
                  Text(
                    '${isMasuk ? '+' : '-'}${isMasuk ? transaction.quantityIn : transaction.quantityOut} ${transaction.itemUnit}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: isMasuk ? Colors.green[700] : Colors.red[700], fontSize: 15),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(_formatDate(transaction.transactionDate), style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                  const Spacer(),
                  if (transaction.description != null && transaction.description!.isNotEmpty)
                    Flexible(child: Text(transaction.description!, style: TextStyle(color: Colors.grey[500], fontSize: 12), overflow: TextOverflow.ellipsis)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text('Stok: ${transaction.stockBefore} \u2192 ${transaction.stockAfter}', style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                  const Spacer(),
                  GestureDetector(
                    onTap: onDelete,
                    child: Icon(Icons.delete_outline, size: 18, color: Colors.red[300]),
                  ),
                  const SizedBox(width: 4),
                  Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

---

## Form Tambah Transaksi

### screens/transaction_form.dart

```dart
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
  bool _isSaving = false;

  List<Item> _items = [];

  @override
  void initState() {
    super.initState();
    _items = MockData.items;
    _dateCtrl.text = '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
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

    setState(() => _isSaving = true);
    Future.delayed(const Duration(milliseconds: 500), () {
      final qtyIn = _type == 'masuk' ? (int.tryParse(_qtyCtrl.text) ?? 0) : 0;
      final qtyOut = _type == 'keluar' ? (int.tryParse(_qtyCtrl.text) ?? 0) : 0;
      final stockBefore = _selectedItem!.stock;
      final stockAfter = _type == 'masuk' ? stockBefore + qtyIn : stockBefore - qtyOut;

      final result = ItemTransaction(
        id: 'trx-${DateTime.now().millisecondsSinceEpoch}',
        itemId: _selectedItem!.id,
        itemName: _selectedItem!.name,
        itemUnit: _selectedItem!.unit,
        transactionDate: DateTime.now(),
        type: _type,
        quantityIn: qtyIn,
        quantityOut: qtyOut,
        stockBefore: stockBefore,
        stockAfter: stockAfter,
        createdBy: MockData.currentUser.name,
        description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      );

      // Update item stock
      _selectedItem!.stock = stockAfter;

      setState(() => _isSaving = false);
      Navigator.pop(context, result);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final maxStock = _selectedItem?.stock ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Jenis Transaksi
              Text('Jenis Transaksi', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _TypeOption(
                      icon: Icons.add_circle_outline,
                      label: 'Barang Masuk',
                      isSelected: _type == 'masuk',
                      color: Colors.green,
                      onTap: () => setState(() {
                        _type = 'masuk';
                        _qtyCtrl.clear();
                      }),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _TypeOption(
                      icon: Icons.remove_circle_outline,
                      label: 'Barang Keluar',
                      isSelected: _type == 'keluar',
                      color: Colors.red,
                      onTap: () => setState(() {
                        _type = 'keluar';
                        _qtyCtrl.clear();
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Pilih Barang
              DropdownButtonFormField<Item>(
                value: _selectedItem,
                decoration: const InputDecoration(labelText: 'Nama Barang', prefixIcon: Icon(Icons.inventory_2)),
                items: _items.map((i) => DropdownMenuItem(value: i, child: Text('${i.name} (${i.unit}) - Stok: ${i.stock}'))).toList(),
                onChanged: (v) => setState(() => _selectedItem = v),
                validator: (v) => v == null ? 'Pilih barang' : null,
              ),
              const SizedBox(height: 16),

              // Tanggal
              TextFormField(
                controller: _dateCtrl,
                decoration: const InputDecoration(labelText: 'Tanggal', prefixIcon: Icon(Icons.calendar_today)),
                readOnly: true,
                onTap: () async {
                  final picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime.now());
                  if (picked != null) {
                    _dateCtrl.text = '${picked.day}/${picked.month}/${picked.year}';
                  }
                },
              ),
              const SizedBox(height: 16),

              // Jumlah
              TextFormField(
                controller: _qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Jumlah ${_type == "masuk" ? "Masuk" : "Keluar"}',
                  prefixIcon: const Icon(Icons.numbers),
                  helperText: _selectedItem != null ? 'Stok tersedia: $maxStock' : null,
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Jumlah wajib diisi';
                  final num = int.tryParse(v);
                  if (num == null || num <= 0) return 'Jumlah harus lebih dari 0';
                  if (_type == 'keluar' && _selectedItem != null && num > _selectedItem!.stock) {
                    return 'Melebihi stok tersedia ($maxStock)';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Keterangan
              TextFormField(
                controller: _descCtrl,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'Keterangan',
                  prefixIcon: const Icon(Icons.description),
                  hintText: _type == 'keluar' ? 'Unit/orang yang mengambil' : 'Keterangan transaksi',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 32),

              // Stok Preview
              if (_selectedItem != null && _qtyCtrl.text.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Stok: ${_selectedItem!.stock} ', style: const TextStyle(fontWeight: FontWeight.bold)),
                      Icon(Icons.arrow_forward, size: 16),
                      Text(' ${_type == "masuk" ? _selectedItem!.stock + (int.tryParse(_qtyCtrl.text) ?? 0) : _selectedItem!.stock - (int.tryParse(_qtyCtrl.text) ?? 0)}', style: TextStyle(fontWeight: FontWeight.bold, color: _type == 'keluar' ? Colors.red : Colors.green)),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              ElevatedButton(
                onPressed: _isSaving ? null : _save,
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
                child: _isSaving
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Simpan Transaksi', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _TypeOption({required this.icon, required this.label, required this.isSelected, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: isSelected ? color : Colors.grey[300]!, width: 2),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? color.withAlpha(15) : null,
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: isSelected ? color : Colors.grey),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? color : Colors.grey)),
          ],
        ),
      ),
    );
  }
}
```

---

## Detail Transaksi Screen

### screens/transaction_detail_screen.dart

```dart
import 'package:flutter/material.dart';
import '../models/item_transaction.dart';

class TransactionDetailScreen extends StatelessWidget {
  final ItemTransaction transaction;
  const TransactionDetailScreen({super.key, required this.transaction});

  String _formatDate(DateTime dt) => '${dt.day.toString().padLeft(2, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.year}';

  @override
  Widget build(BuildContext context) {
    final isMasuk = transaction.type == 'masuk';
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Card(
              color: isMasuk ? Colors.green.withAlpha(20) : Colors.red.withAlpha(20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(
                      isMasuk ? Icons.add_circle : Icons.remove_circle,
                      size: 40,
                      color: isMasuk ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isMasuk ? 'BARANG MASUK' : 'BARANG KELUAR',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isMasuk ? Colors.green[700] : Colors.red[700]),
                        ),
                        Text(_formatDate(transaction.transactionDate), style: TextStyle(color: Colors.grey[600])),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      '${isMasuk ? '+' : '-'}${isMasuk ? transaction.quantityIn : transaction.quantityOut} ${transaction.itemUnit}',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: isMasuk ? Colors.green[700] : Colors.red[700]),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Detail Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _DetailTile(icon: Icons.inventory_2, label: 'Nama Barang', value: transaction.itemName),
                    const Divider(),
                    _DetailTile(icon: Icons.straighten, label: 'Satuan', value: transaction.itemUnit),
                    const Divider(),
                    _DetailTile(icon: Icons.calendar_today, label: 'Tanggal Transaksi', value: _formatDate(transaction.transactionDate)),
                    const Divider(),
                    _DetailTile(icon: Icons.person, label: 'Dibuat Oleh', value: transaction.createdBy ?? '-'),
                    if (transaction.description != null && transaction.description!.isNotEmpty) ...[
                      const Divider(),
                      _DetailTile(icon: Icons.description, label: 'Keterangan', value: transaction.description!),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Stock Movement Card
            Text('Pergerakan Stok', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    _StockBlock(label: 'Stok Sebelum', value: '${transaction.stockBefore}', color: Colors.grey),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Icon(Icons.arrow_forward, color: Colors.grey),
                    ),
                    if (isMasuk) ...[
                      _StockBlock(label: 'Masuk', value: '+${transaction.quantityIn}', color: Colors.green),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(Icons.arrow_forward, color: Colors.grey),
                      ),
                    ] else ...[
                      _StockBlock(label: 'Keluar', value: '-${transaction.quantityOut}', color: Colors.red),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12),
                        child: Icon(Icons.arrow_forward, color: Colors.grey),
                      ),
                    ],
                    _StockBlock(label: 'Stok Sesudah', value: '${transaction.stockAfter}', color: colorScheme.primary),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Berita Acara (for keluar)
            if (transaction.type == 'keluar') ...[
              Text('Berita Acara', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('BERITA ACARA PENGAMBILAN BARANG', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14), textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      Text('Nama Barang : ${transaction.itemName}'),
                      Text('Satuan      : ${transaction.itemUnit}'),
                      Text('Jumlah      : ${transaction.quantityOut}'),
                      Text('Tanggal     : ${_formatDate(transaction.transactionDate)}'),
                      Text('Diambil Oleh : ${transaction.description ?? "-"}'),
                      const SizedBox(height: 8),
                      const Text('Barang tersebut dikeluarkan dari stok SIMANTAB Fakultas Hukum Universitas 17 Agustus 1945 Semarang.', style: TextStyle(fontSize: 12)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(children: [const Text('Petugas,'), const SizedBox(height: 24), const Text('(________________)'), Text(transaction.createdBy ?? '', style: const TextStyle(fontSize: 11))]),
                          Column(children: [const Text('Pengambil,'), const SizedBox(height: 24), const Text('(________________)')]),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),
            // Export Button
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengexport PDF...'), backgroundColor: Colors.blue));
                    },
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text('PDF'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengexport Excel...'), backgroundColor: Colors.blue));
                    },
                    icon: const Icon(Icons.table_chart),
                    label: const Text('Excel'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengexport Word...'), backgroundColor: Colors.blue));
                    },
                    icon: const Icon(Icons.article),
                    label: const Text('Word'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 12),
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
          const Spacer(),
          Flexible(child: Text(value, style: const TextStyle(fontWeight: FontWeight.w500), textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}

class _StockBlock extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _StockBlock({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600]), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
```

---

## Laporan Inventaris Screen

### screens/report_inventories_screen.dart

```dart
import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportInventoriesScreen extends StatefulWidget {
  const ReportInventoriesScreen({super.key});

  @override
  State<ReportInventoriesScreen> createState() => _ReportInventoriesScreenState();
}

class _ReportInventoriesScreenState extends State<ReportInventoriesScreen> {
  String? _filterRoom;

  @override
  Widget build(BuildContext context) {
    final data = _filterRoom == null
        ? MockData.inventories
        : MockData.inventories.where((i) => i.room == _filterRoom).toList();
    final rooms = MockData.rooms;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Laporan Inventaris'),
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
      drawer: const SimantabDrawer(currentRoute: '/reports/inventories'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FilterChip(label: const Text('Semua Ruangan'), selected: _filterRoom == null, onSelected: (_) => setState(() => _filterRoom = null)),
                  const SizedBox(width: 8),
                  ...rooms.map((r) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(label: Text(r), selected: _filterRoom == r, onSelected: (s) => setState(() => _filterRoom = s ? r : null)),
                  )),
                ],
              ),
            ),
          ),
          // Table Header
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 2, child: Text('Ruangan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 2, child: Text('Kode', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 2, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  SizedBox(width: 50, child: Text('Jml', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
                  Expanded(flex: 1, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final inv = data[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        SizedBox(width: 30, child: Text('${index + 1}', style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 2, child: Text(inv.room, style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 2, child: Text(inv.code, style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 2, child: Text(inv.name, style: const TextStyle(fontSize: 12))),
                        SizedBox(width: 50, child: Text('${inv.quantity}', style: const TextStyle(fontSize: 12), textAlign: TextAlign.center)),
                        Expanded(flex: 1, child: Text(inv.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Laporan Stok Barang Screen

### screens/report_items_screen.dart

```dart
import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportItemsScreen extends StatefulWidget {
  const ReportItemsScreen({super.key});

  @override
  State<ReportItemsScreen> createState() => _ReportItemsScreenState();
}

class _ReportItemsScreenState extends State<ReportItemsScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final data = _searchQuery.isEmpty
        ? MockData.items
        : MockData.items.where((i) => i.name.toLowerCase().contains(_searchQuery.toLowerCase()) || i.unit.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(hintText: 'Cari nama barang atau satuan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
              onChanged: (v) => setState(() => _searchQuery = v),
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 3, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 2, child: Text('Satuan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  Expanded(flex: 2, child: Text('Harga', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                  SizedBox(width: 50, child: Text('Stok', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12), textAlign: TextAlign.center)),
                  Expanded(flex: 1, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                final isLow = item.stock <= item.minimumStock;
                return Card(
                  margin: const EdgeInsets.only(bottom: 4),
                  color: isLow ? Colors.red.withAlpha(15) : null,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        SizedBox(width: 30, child: Text('${index + 1}', style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 3, child: Text(item.name, style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 2, child: Text(item.unit, style: const TextStyle(fontSize: 12))),
                        Expanded(flex: 2, child: Text('Rp${item.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12))),
                        SizedBox(width: 50, child: Text('${item.stock}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isLow ? Colors.red : null), textAlign: TextAlign.center)),
                        Expanded(flex: 1, child: Text(item.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Laporan Transaksi Screen

### screens/report_transactions_screen.dart

```dart
import 'package:flutter/material.dart';
import '../widgets/simantab_drawer.dart';
import '../services/mock_data.dart';

class ReportTransactionsScreen extends StatefulWidget {
  const ReportTransactionsScreen({super.key});

  @override
  State<ReportTransactionsScreen> createState() => _ReportTransactionsScreenState();
}

class _ReportTransactionsScreenState extends State<ReportTransactionsScreen> {
  String _searchQuery = '';
  String? _filterType;

  String _fmtDate(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  @override
  Widget build(BuildContext context) {
    var data = MockData.transactions;
    if (_searchQuery.isNotEmpty) {
      data = data.where((t) => t.itemName.toLowerCase().contains(_searchQuery.toLowerCase()) || (t.description?.toLowerCase().contains(_searchQuery.toLowerCase()) ?? false)).toList();
    }
    if (_filterType != null) {
      data = data.where((t) => t.type == _filterType).toList();
    }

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(hintText: 'Cari nama barang atau keterangan...', prefixIcon: const Icon(Icons.search), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                  onChanged: (v) => setState(() => _searchQuery = v),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      FilterChip(label: const Text('Semua'), selected: _filterType == null, onSelected: (_) => setState(() => _filterType = null)),
                      const SizedBox(width: 8),
                      FilterChip(avatar: Icon(Icons.add_circle, size: 16, color: Colors.green), label: const Text('Masuk'), selected: _filterType == 'masuk', onSelected: (s) => setState(() => _filterType = s ? 'masuk' : null)),
                      const SizedBox(width: 8),
                      FilterChip(avatar: Icon(Icons.remove_circle, size: 16, color: Colors.red), label: const Text('Keluar'), selected: _filterType == 'keluar', onSelected: (s) => setState(() => _filterType = s ? 'keluar' : null)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: Theme.of(context).colorScheme.primaryContainer,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Row(
                children: [
                  SizedBox(width: 30, child: Text('No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                  Expanded(flex: 3, child: Text('Nama Barang', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                  SizedBox(width: 40, child: Text('Masuk', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  SizedBox(width: 40, child: Text('Keluar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  SizedBox(width: 40, child: Text('Stok', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center)),
                  Expanded(flex: 2, child: Text('Ket', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11))),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final t = data[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 4),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                    child: Row(
                      children: [
                        SizedBox(width: 30, child: Text('${index + 1}', style: const TextStyle(fontSize: 11))),
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.itemName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                              Text(_fmtDate(t.transactionDate), style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                            ],
                          ),
                        ),
                        SizedBox(width: 40, child: Text(t.type == 'masuk' ? '${t.quantityIn}' : '-', style: TextStyle(fontSize: 12, color: Colors.green), textAlign: TextAlign.center)),
                        SizedBox(width: 40, child: Text(t.type == 'keluar' ? '${t.quantityOut}' : '-', style: TextStyle(fontSize: 12, color: Colors.red), textAlign: TextAlign.center)),
                        SizedBox(width: 40, child: Text('${t.stockAfter}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
                        Expanded(flex: 2, child: Text(t.description ?? '-', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## Profil & Lock Screen

### screens/profile_screen.dart

```dart
import 'package:flutter/material.dart';
import '../services/mock_data.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(radius: 50, backgroundColor: Theme.of(context).colorScheme.primary, child: const Icon(Icons.person, size: 50, color: Colors.white)),
            const SizedBox(height: 16),
            Text(user.name, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            Text(user.role.toUpperCase(), style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            const SizedBox(height: 24),
            Card(
              child: Column(
                children: [
                  ListTile(leading: const Icon(Icons.email), title: const Text('Email'), subtitle: Text(user.email)),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(leading: const Icon(Icons.badge), title: const Text('Role'), subtitle: Text(user.role.toUpperCase())),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: const Icon(Icons.lock_outline),
                    title: const Text('Kunci Layar'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.pushNamed(context, '/lockscreen'),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: Icon(Icons.logout, color: Colors.red[400]),
                    title: Text('Logout', style: TextStyle(color: Colors.red[400])),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: const Text('Konfirmasi Logout'),
                          content: const Text('Apakah Anda yakin ingin keluar?'),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(ctx);
                                Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                              child: const Text('Logout'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### screens/lock_screen.dart

```dart
import 'package:flutter/material.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  final _pinController = TextEditingController();
  final _correctPin = '1234';
  String _pinDisplay = '';

  void _onKeyPress(String key) {
    if (_pinDisplay.length < 4) {
      setState(() => _pinDisplay += key);
      if (_pinDisplay.length == 4) {
        if (_pinDisplay == _correctPin) {
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('PIN salah!'), backgroundColor: Colors.red));
          setState(() => _pinDisplay = '');
        }
      }
    }
  }

  void _onDelete() {
    if (_pinDisplay.isNotEmpty) {
      setState(() => _pinDisplay = _pinDisplay.substring(0, _pinDisplay.length - 1));
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Icon(Icons.lock_outline, size: 64, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 24),
            const Text('Layar Terkunci', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Masukkan PIN untuk membuka'),
            const SizedBox(height: 24),
            // PIN Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 16, height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < _pinDisplay.length ? Theme.of(context).colorScheme.primary : Colors.grey[300],
                ),
              )),
            ),
            const SizedBox(height: 32),
            // Keypad
            _buildKeypad(),
            const Spacer(),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypad() {
    final keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'del'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.5, crossAxisSpacing: 8, mainAxisSpacing: 8),
        itemCount: keys.length,
        itemBuilder: (context, index) {
          final key = keys[index];
          if (key.isEmpty) return const SizedBox.shrink();
          if (key == 'del') {
            return IconButton(onPressed: _onDelete, icon: const Icon(Icons.backspace_outlined, size: 28));
          }
          return Material(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _onKeyPress(key),
              child: Center(child: Text(key, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
            ),
          );
        },
      ),
    );
  }
}
```

---

## Cara Menjalankan Simulasi

1. Copy seluruh kode di atas ke dalam struktur folder `lib/` pada project Flutter yang sudah ada.
2. Pastikan `pubspec.yaml` sudah memiliki dependencies minimal:
   ```yaml
   dependencies:
     flutter:
       sdk: flutter
     cupertino_icons: ^1.0.8
   ```
3. Jalankan dengan:
   ```bash
   flutter pub get
   flutter run
   ```
4. **Login**: Gunakan `admin@simantab.ac.id` / `password` atau `operator@simantab.ac.id` / `password`

### Navigasi

| Menu | Route | Keterangan |
|------|-------|------------|
| Login | `/login` | Halaman login |
| Dashboard | `/dashboard` | Statistik + chart + stok menipis |
| Inventaris | `/inventories` | CRUD inventaris + filter ruangan + export |
| Barang / ATK | `/items` | CRUD barang + cari + stok menipis |
| Transaksi Barang | `/item-transactions` | Transaksi masuk/keluar + filter + detail + berita acara |
| Laporan Inventaris | `/reports/inventories` | Tabel laporan + filter ruangan + export |
| Laporan Stok Barang | `/reports/items` | Tabel laporan stok + export |
| Laporan Transaksi | `/reports/transactions` | Tabel laporan transaksi + filter + export |
| Profil | `/profile` | Profil user + logout |
| Lock Screen | `/lockscreen` | Kunci layar dengan PIN (1234) |

### Fitur Simulasi

- **Mock Data**: Semua data disimpan di memory (`services/mock_data.dart`) dengan data contoh.
- **Drawer Navigasi**: Sidebar ala AdminLTE dengan highlight active menu.
- **CRUD**: Tambah, edit, hapus berfungsi (tanpa backend).
- **Validasi**: Form validasi sesuai aturan bisnis.
- **Transaksi**: Menambah/mengurangi stok, validasi stok tidak boleh minus.
- **Export**: Placeholder (menampilkan SnackBar).
- **Berita Acara**: Tampil di detail transaksi keluar.
- **Lock Screen**: PIN 1234.
- **Responsive**: Adaptif untuk berbagai ukuran layar Android.
