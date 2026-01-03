import '../models/product.dart';
import '../models/cart_item.dart';

class CartData {
  static List<CartItem> cartItems = [];

  static void addToCart(Product product) {
    final index = cartItems.indexWhere(
          (item) => item.name == product.name,
    );

    if (index != -1) {
      cartItems[index].quantity++;
    } else {
      cartItems.add(
        CartItem(
          name: product.name,
          price: product.price,
          image: product.image,
        ),
      );
    }
  }

  static void increaseQuantity(CartItem item) {
    item.quantity++;
  }

  static void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      cartItems.remove(item);
    }
  }

  static int getTotalPrice() {
    int total = 0;
    for (var item in cartItems) {
      total += item.price * item.quantity;
    }
    return total;
  }
}
