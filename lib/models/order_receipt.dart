class ReceiptModel {
  final String paidBy;
  final List<ReceiptItem> items;
  final double itemsPrice;
  final double discount;
  final double totalBill;
  final String reference;
  final DateTime dateTime;

  ReceiptModel({
    required this.paidBy,
    required this.items,
    required this.itemsPrice,
    required this.discount,
    required this.totalBill,
    required this.reference,
    required this.dateTime,
  });
}

class ReceiptItem {
  final String name;
  final int quantity;
  ReceiptItem({required this.name, required this.quantity});
}
