// Global app state to manage user session and cart
import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/order.dart';

class AppState extends ChangeNotifier {
  String? _userName;
  String? _userEmail;
  String? _userRole;
  final List<CartItem> _cartItems = [];
  final List<Order> _orders = [];

  // User getters
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userRole => _userRole;
  bool get isLoggedIn => _userName != null;

  // Cart getters
  List<CartItem> get cartItems => _cartItems;
  int get cartItemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  // Orders getters
  List<Order> get orders => _orders;

  // User methods
  void login(String name, String email, String role) {
    _userName = name;
    _userEmail = email;
    _userRole = role;
    notifyListeners();
  }

  void logout() {
    _userName = null;
    _userEmail = null;
    _userRole = null;
    _cartItems.clear();
    notifyListeners();
  }

  // Cart methods
  void addToCart(CartItem item) {
    // Check if item already exists
    final existingIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.menuItem.id == item.menuItem.id,
    );

    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += item.quantity;
    } else {
      _cartItems.add(item);
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  void updateCartItemQuantity(int index, int quantity) {
    if (quantity > 0) {
      _cartItems[index].quantity = quantity;
    } else {
      _cartItems.removeAt(index);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Order methods
  void addOrder(Order order) {
    _orders.insert(0, order);
    clearCart();
    notifyListeners();
  }
}
