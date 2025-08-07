class CartItem {
  final String id;
  final String name;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.quantity = 1,
  });
}
