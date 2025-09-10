class OrderModel {
  final String id;
  final int items;
  final String address;
  final String status;
  final String amount;
  final String expectedDelivery;

  OrderModel({
    required this.id,
    required this.items,
    required this.address,
    required this.status,
    required this.amount,
    required this.expectedDelivery,
  });
}
