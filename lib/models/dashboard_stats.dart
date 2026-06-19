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
  MonthlyChartData(
      {required this.month, required this.masuk, required this.keluar});
}

class RecentTransaction {
  final String itemName;
  final String type;
  final int quantity;
  final String date;
  RecentTransaction(
      {required this.itemName,
      required this.type,
      required this.quantity,
      required this.date});
}

class LowStockItem {
  final String name;
  final int stock;
  final int minimumStock;
  LowStockItem(
      {required this.name, required this.stock, required this.minimumStock});
}
