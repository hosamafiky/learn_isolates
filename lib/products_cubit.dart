import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_isolates/product_model.dart';

import 'products_repository.dart';

class ProductsCubit extends Cubit<List<Product>> {
  ProductsCubit() : super([]);

  final repo = ProductsRepository();

  void loadProducts() async {
    emit([]);
    final products = await repo.fetchProducts();
    emit(products);
  }
}
