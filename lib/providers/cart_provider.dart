import 'package:flutter/foundation.dart';
import '../models/cart.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  Cart _cart = Cart();

  Cart get cart => _cart;

  List<CartItem> get items => _cart.items;

  double get subtotal => _cart.subtotal;

  double get tax => _cart.tax;

  double get shipping => _cart.shipping;

  double get total => _cart.total;

  int get itemCount => _cart.itemCount;

  void addToCart(
    Product product, {
    required String selectedSize,
    required String selectedColor,
    int quantity = 1,
  }) {
    debugPrint('DEBUG: Adding to cart - ${product.name}, Size: $selectedSize, Color: $selectedColor, Quantity: $quantity');
    debugPrint('DEBUG: Current cart items count: ${_cart.items.length}');
    
    // Check if item already exists in cart with same product, size, and color
    final existingItemIndex = _cart.items.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedSize == selectedSize &&
          item.selectedColor == selectedColor,
    );

    if (existingItemIndex != -1) {
      // Update quantity of existing item
      debugPrint('DEBUG: Item exists, updating quantity');
      final updatedItems = List<CartItem>.from(_cart.items);
      updatedItems[existingItemIndex] = updatedItems[existingItemIndex].copyWith(
        quantity: updatedItems[existingItemIndex].quantity + quantity,
      );
      _cart = _cart.copyWith(items: updatedItems);
    } else {
      // Add new item to cart
      debugPrint('DEBUG: Adding new item to cart');
      final cartItem = CartItem(
        product: product,
        quantity: quantity,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
      );
      _cart = _cart.copyWith(items: [..._cart.items, cartItem]);
    }

    debugPrint('DEBUG: Cart items count after add: ${_cart.items.length}');
    notifyListeners();
  }

  void updateQuantity(String productId, String selectedSize, String selectedColor, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId, selectedSize, selectedColor);
      return;
    }

    final existingItemIndex = _cart.items.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.selectedSize == selectedSize &&
          item.selectedColor == selectedColor,
    );

    if (existingItemIndex != -1) {
      final updatedItems = List<CartItem>.from(_cart.items);
      updatedItems[existingItemIndex] = updatedItems[existingItemIndex].copyWith(
        quantity: quantity,
      );
      _cart = _cart.copyWith(items: updatedItems);
      notifyListeners();
    }
  }

  void removeFromCart(String productId, String selectedSize, String selectedColor) {
    final updatedItems = _cart.items.where(
      (item) =>
          !(item.product.id == productId &&
            item.selectedSize == selectedSize &&
            item.selectedColor == selectedColor),
    ).toList();

    _cart = _cart.copyWith(items: updatedItems);
    notifyListeners();
  }

  void clearCart() {
    _cart = Cart();
    notifyListeners();
  }

  bool isInCart(String productId, String selectedSize, String selectedColor) {
    return _cart.items.any(
      (item) =>
          item.product.id == productId &&
          item.selectedSize == selectedSize &&
          item.selectedColor == selectedColor,
    );
  }

  CartItem? getCartItem(String productId, String selectedSize, String selectedColor) {
    try {
      return _cart.items.firstWhere(
        (item) =>
            item.product.id == productId &&
            item.selectedSize == selectedSize &&
            item.selectedColor == selectedColor,
      );
    } catch (e) {
      return null;
    }
  }
}
