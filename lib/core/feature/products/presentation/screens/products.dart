import 'package:flutter/material.dart';
import 'package:productsapp/core/feature/products/data/model/product_model.dart';
import 'package:productsapp/core/feature/products/presentation/screens/product_details.dart';
import 'package:productsapp/core/feature/services/serices.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  List<ProductModel> productts = [];
  bool isloading = true;
  bool haserror = false;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future<void> loadProducts() async {
    setState(() {
      isloading = true;
      haserror = false;
    });

    try {
      productts = await Service().fetchproduct();
    } catch (e) {
      haserror = true;
    }

    if (!mounted) return;
    setState(() => isloading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products'), centerTitle: true),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (isloading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (haserror) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Something went wrong'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: loadProducts,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      separatorBuilder: (context, index) => const Divider(height: 13),
      itemCount: productts.length,
      itemBuilder: (context, index) {
        final product = productts[index];
        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetails(
                  title: product.title,
                  price: product.price,
                  thumbnail: product.thumbnail,
                  description: product.description,
                  brand: product.brand,
                  rating: product.rating,
                ),
              ),
            );
          },
          child: ListTile(
            leading: Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.network(product.thumbnail),
            ),
            title: Text(product.title),
            subtitle: Text('\$${product.price}'),
            trailing: const Icon(Icons.arrow_forward_ios),
          ),
        );
      },
    );
  }
}