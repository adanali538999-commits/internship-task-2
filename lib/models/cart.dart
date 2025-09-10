class CartItem {
  final String name;
  final String image;
  final double weight; // in Kg
  final double price;
  final double oldPrice;
  int quantity;

  CartItem({
    required this.name,
    required this.image,
    required this.weight,
    required this.price,
    required this.oldPrice,
    this.quantity = 1,
  });
}
