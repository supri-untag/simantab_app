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
