// ignore_for_file: invalid_widget_preview_application

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_isolates/product_model.dart';

import 'products_cubit.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  bool _showToTop = false;
  bool _showToBottom = true;
  late final ScrollController _scrollController = ScrollController()
    ..addListener(() {
      final canScrollToTop = _scrollController.hasClients && _scrollController.offset > 0;
      final canScrollToBottom = _scrollController.hasClients && _scrollController.offset < _scrollController.position.maxScrollExtent;
      if (canScrollToTop != _showToTop || canScrollToBottom != _showToBottom) {
        setState(() {
          _showToTop = canScrollToTop;
          _showToBottom = canScrollToBottom;
        });
      }
    });

  void _scrollToTop() async {
    await _scrollController.animateTo(0, duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
    print("Scrolled to top");
  }

  void _scrollToBottom() async {
    await _scrollController.animateTo(_scrollController.position.maxScrollExtent, duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
    print("Scrolled to bottom");
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProductsCubit()..loadProducts(),
      child: Scaffold(
        appBar: AppBar(title: const Text("Products")),
        body: BlocBuilder<ProductsCubit, List<Product>>(
          builder: (context, products) {
            if (products.isEmpty) {
              return const Center(child: CircularProgressIndicator.adaptive());
            }

            return ListView.builder(
              controller: _scrollController,
              itemCount: products.length,
              itemExtent: 80, // لو كل العناصر نفس الارتفاع
              itemBuilder: (context, index) {
                return ProductView(products[index]);
              },
            );
          },
        ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_showToTop && !_showToBottom) ...[
              FloatingActionButton(onPressed: _scrollToTop, child: const Icon(Icons.arrow_upward)),
            ] else if (!_showToTop && _showToBottom) ...[
              FloatingActionButton(onPressed: _scrollToBottom, child: const Icon(Icons.arrow_downward)),
            ],
          ],
        ),
      ),
    );
  }
}

class ProductView extends StatelessWidget {
  final Product product;

  const ProductView(this.product, {super.key});

  @override
  Widget build(BuildContext context) {
    final Product product = Product(id: '1', title: 'title', description: 'description', category: 'category', price: 0.0, imageUrl: 'imageUrl');
    return ListTile(title: Text(product.title), subtitle: Text("${product.price} \$"));
  }
}
