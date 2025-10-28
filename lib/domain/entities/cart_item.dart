import 'package:equatable/equatable.dart';
import 'product.dart';

class CartItem extends Equatable {
  final String id;
  final Product product;
  final String selectedSize;
  final String selectedColor;
  final int quantity;

  const CartItem({
    required this.id,
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    required this.quantity,
  });

  double get totalPrice => product.price * quantity;

  @override
  List<Object?> get props => [
        id,
        product,
        selectedSize,
        selectedColor,
        quantity,
      ];
}
