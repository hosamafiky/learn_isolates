import 'dart:isolate';

import 'package:http/http.dart' as http;
import 'package:learn_isolates/product_isolate.dart';

import 'product_model.dart';

class ProductsRepository {
  /// Using compute to parse in isolate
  // Future<List<Product>> fetchProducts() async {
  //   final response = await http.get(Uri.parse("https://fakestoreapi.com/products"));

  //   if (response.statusCode == 200) {
  //     // make payload heavy by duplicating the response many times,
  //     // but keep the final JSON valid by joining array contents inside one pair of brackets
  //     final original = response.body.trim();
  //     final inner = (original.startsWith('[') && original.endsWith(']')) ? original.substring(1, original.length - 1) : original;

  //     final sb = StringBuffer();
  //     sb.write('[');
  //     for (var i = 0; i < 500; i++) {
  //       if (i > 0) sb.write(',');
  //       sb.write(inner);
  //     }
  //     sb.write(']');
  //     final heavyBody = sb.toString();
  //     return compute(parseProducts, heavyBody, debugLabel: "Products Parsing");
  //   } else {
  //     throw Exception("Failed to fetch");
  //   }
  // }

  /// Using manual isolate spawning to parse in isolate
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if (response.statusCode == 200) {
      final jsonString = response.body;

      /// ٢) نعمل بوابة استلام (ReceivePort)
      final receivePort = ReceivePort();

      await Isolate.spawn(productIsolateEntryPoint, [jsonString, receivePort.sendPort]);

      /// ٤) نستقبل النتيجة من البوابة
      final productsData = await receivePort.first as List<dynamic>;
      return List<Product>.from(productsData.map((item) => Product.fromMap(item)));
    } else {
      throw Exception("Failed to fetch");
    }
  }
}
