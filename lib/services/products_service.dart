import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductsService {
  Future<List<ProductResModel>> getProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((product) => ProductResModel.fromJson(product)).toList();
  }

  Future<ProductResModel> getProduct(int id) async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products/$id'),
    );
    final data = jsonDecode(response.body);
    return ProductResModel.fromJson(data);
  }
}
