import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

class LoadProducts extends ProductEvent {
  const LoadProducts();
}

class LoadProductById extends ProductEvent {
  final int id;

  const LoadProductById(this.id);

  @override
  List<Object> get props => [id];
}

class LoadCategories extends ProductEvent {
  const LoadCategories();
}

class FilterByCategory extends ProductEvent {
  final String? category;

  const FilterByCategory(this.category);

  @override
  List<Object> get props => [category ?? ''];
}

class SearchProducts extends ProductEvent {
  final String query;

  const SearchProducts(this.query);

  @override
  List<Object> get props => [query];
}

class LoadFeaturedProducts extends ProductEvent {
  final int limit;

  const LoadFeaturedProducts({this.limit = 6});

  @override
  List<Object> get props => [limit];
}

