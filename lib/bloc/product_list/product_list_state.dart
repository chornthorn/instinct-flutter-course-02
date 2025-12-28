part of 'product_list_bloc.dart';

@immutable
sealed class ProductListState {}

final class ProductListInitial extends ProductListState {}

final class ProductListLoading extends ProductListState {}

final class ProductListSuccess extends ProductListState {
  final List<ProductResModel> products;

  ProductListSuccess({required this.products});
}

final class ProductListError extends ProductListState {
  final String message;

  ProductListError({required this.message});
}
