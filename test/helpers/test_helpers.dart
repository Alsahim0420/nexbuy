import 'package:nexbuy/domain/entities/product.dart';
import 'package:nexbuy/domain/entities/user.dart';
import 'package:nexbuy/domain/entities/cart_item.dart';
import 'package:nexbuy/data/models/product_model.dart';
import 'package:nexbuy/data/models/user_model.dart';

// Fixtures para Product
Product getTestProduct() {
  return const ProductModel(
    id: 1,
    title: 'Test Product',
    price: 99.99,
    description: 'Test Description',
    category: 'electronics',
    image: 'https://example.com/image.jpg',
    rating: ProductRating(rate: 4.5, count: 100),
  );
}

List<Product> getTestProducts() {
  return [
    const ProductModel(
      id: 1,
      title: 'Product 1',
      price: 10.0,
      description: 'Description 1',
      category: 'electronics',
      image: 'https://example.com/1.jpg',
      rating: ProductRating(rate: 4.5, count: 100),
    ),
    const ProductModel(
      id: 2,
      title: 'Product 2',
      price: 20.0,
      description: 'Description 2',
      category: 'clothing',
      image: 'https://example.com/2.jpg',
      rating: ProductRating(rate: 4.0, count: 50),
    ),
    const ProductModel(
      id: 3,
      title: 'Product 3',
      price: 30.0,
      description: 'Description 3',
      category: 'electronics',
      image: 'https://example.com/3.jpg',
      rating: ProductRating(rate: 5.0, count: 200),
    ),
  ];
}

// Fixtures para User
User getTestUser() {
  return UserModel(
    id: '1',
    email: 'test@example.com',
    name: 'Test User',
    createdAt: DateTime(2024, 1, 1),
  );
}

// Fixtures para CartItem
CartItem getTestCartItem() {
  return CartItem(
    product: getTestProduct(),
    quantity: 2,
  );
}

List<CartItem> getTestCartItems() {
  final products = getTestProducts();
  return [
    CartItem(product: products[0], quantity: 1),
    CartItem(product: products[1], quantity: 2),
    CartItem(product: products[2], quantity: 3),
  ];
}

// Fixtures para categorías
List<String> getTestCategories() {
  return ['electronics', 'clothing', 'jewelery', 'men\'s clothing', 'women\'s clothing'];
}

