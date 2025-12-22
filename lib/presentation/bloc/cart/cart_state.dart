import 'package:equatable/equatable.dart';
import '../../../domain/entities/cart_item.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {}

class CartLoaded extends CartState {
  final List<CartItem> items;
  final int itemCount;
  final double total;

  const CartLoaded({
    required this.items,
    required this.itemCount,
    required this.total,
  });

  CartLoaded copyWith({
    List<CartItem>? items,
    int? itemCount,
    double? total,
  }) {
    return CartLoaded(
      items: items ?? this.items,
      itemCount: itemCount ?? this.itemCount,
      total: total ?? this.total,
    );
  }

  @override
  List<Object> get props => [items, itemCount, total];
}

class CartError extends CartState {
  final String message;

  const CartError(this.message);

  @override
  List<Object> get props => [message];
}

