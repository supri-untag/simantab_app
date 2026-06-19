class ItemTransaction {
  final String id;
  final String itemId;
  final String itemName;
  final String itemUnit;
  final DateTime transactionDate;
  final String? description;
  final String type;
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
