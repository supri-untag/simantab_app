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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
