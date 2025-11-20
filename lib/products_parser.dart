import 'dart:convert';

import 'package:learn_isolates/product_model.dart';

/// دي الدالة اللي هتشتغل في isolate
List<Product> parseProducts(String jsonString) {
  final List<dynamic> decoded = json.decode(jsonString);
  return List<Product>.from(decoded.map((item) => Product.fromMap(item)));
}
