import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../models/product_model.dart';
import '../../services/products_service.dart';

part 'product_list_event.dart';
part 'product_list_state.dart';

class ProductListBloc extends Bloc<ProductListEvent, ProductListState> {
  ProductListBloc({required ProductsService productsService})
    : _productsService = productsService,
      super(ProductListInitial()) {
    on<ProductListFetchEvent>((event, emit) async {
      emit(ProductListLoading());

      try {
        final products = await _productsService.getProducts();
        emit(ProductListSuccess(products: products));
      } catch (error) {
        emit(ProductListError(message: "Something went wrong"));
      }
    });
  }

  final ProductsService _productsService;
}
