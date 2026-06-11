import 'dart:convert';
import 'package:http/http.dart' as http;

import '../screens/product/models/product_model.dart';

class ProductService {
  static const String apiUrl = 'https://dummyjson.com/products';

  Future<List<ProductModel>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);

      final List productList = decodedData['products'];

      return productList
          .map((product) => ProductModel.fromJson(product))
          .toList();
    } else {
      throw Exception('Unable to fetch products');
    }
  }
}