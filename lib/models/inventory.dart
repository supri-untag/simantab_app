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
