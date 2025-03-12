import 'package:flutter/material.dart';
import 'product_list_page.dart';

class Product {
  final String name;
  final String brand;
  final int sold;
  final double price;
  final double rating;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final String imageUrl;

  Product({
    required this.name,
    required this.brand,
    required this.sold,
    required this.price,
    required this.rating,
    required this.category,
    required this.sizes,
    required this.colors,
    required this.imageUrl,
  });
}

class ProductDetailPage extends StatelessWidget {
  final Product product;

  ProductDetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Produk"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(product.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.name,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Rp${product.price}",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  Text(
                    "⭐ ${product.rating} | Terjual ${product.sold} buah",
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                  SizedBox(height: 16),

                  Text(
                    "Kategori: ${product.category}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Brand: ${product.brand}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Ukuran: ${product.sizes.join(', ')}",
                    style: TextStyle(fontSize: 16),
                  ),
                  Text(
                    "Warna: ${product.colors.join(', ')}",
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        "Beli Sekarang",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
