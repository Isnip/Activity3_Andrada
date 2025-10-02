// Model for cart items
import 'menu_item.dart';

class CartItem {
  final MenuItem menuItem;
  int quantity;
  String specialInstructions;
  bool extraCheese;
  bool spicy;

  CartItem({
    required this.menuItem,
    this.quantity = 1,
    this.specialInstructions = '',
    this.extraCheese = false,
    this.spicy = false,
  });

  double get totalPrice => menuItem.price * quantity;
}
