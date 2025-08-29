
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/Product.dart';

class ApiService {
  final String apiUrl = "http://localhost:8181"; 

  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse('$apiUrl/produk'));

      if (response.statusCode == 200) {
      // Decode the JSON response into a Map
      Map<String, dynamic> jsonResponse = json.decode(response.body);

      // Access the list of products from the 'data' key
      List<dynamic> productsData = jsonResponse['data'];

      // Map the list of maps to a list of Product objects
      return productsData.map((data) => Product.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load products from API');
    }
  }
  
  
  Future<Product> getProductDetail(int id) async {
    final response = await http.get(Uri.parse('$apiUrl/produk/$id'));

    if (response.statusCode == 200) {
      return Product.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load product detail from API');
    }
  }
}