// Model for completed orders
import 'cart_item.dart';

class Order {
  final String orderId;
  final String customerName;
  final String customerEmail;
  final List<CartItem> items;
  final DateTime reservationDate;
  final String reservationTime;
  final int numberOfGuests;
  final String tablePreference;
  final double totalAmount;
  final DateTime orderTime;
  final String status;

  Order({
    required this.orderId,
    required this.customerName,
    required this.customerEmail,
    required this.items,
    required this.reservationDate,
    required this.reservationTime,
    required this.numberOfGuests,
    required this.tablePreference,
    required this.totalAmount,
    required this.orderTime,
    this.status = 'Pending',
  });
}
