part of 'product_list_bloc.dart';

@immutable
sealed class ProductListEvent {}

final class ProductListFetchEvent extends ProductListEvent {}
