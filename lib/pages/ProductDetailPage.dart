
import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/Product.dart';
import '../services/ApiService.dart';

class ProductDetailPage extends StatefulWidget {
  final int productId;
  const ProductDetailPage({required this.productId, Key? key}) : super(key: key);

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  late Future<Product> futureProduct;
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    // Panggil API untuk mendapatkan detail produk saat halaman dimuat
    futureProduct = apiService.getProductDetail(widget.productId);
  }

  @override
  Widget build(BuildContext context) {

     

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: FutureBuilder<Product>(
        future: futureProduct,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            final product = snapshot.data!;

            String cleanBase64 = product.image.replaceAll(RegExp(r'^data:image/[^;]+;base64,'), '');
            cleanBase64 = cleanBase64.replaceAll(RegExp(r'\s+'), '');
            final imageBytes = base64.decode(cleanBase64);

            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Image.memory(
                        imageBytes,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                            return const Center(child: Icon(Icons.broken_image, size: 60, color: Colors.grey));
                        },
                    ),
                    const SizedBox(height: 20),
                    Text(
                      product.nama,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Harga: Rp ${product.harga.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontSize: 24,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    // ... (bagian deskripsi dan tombol lainnya)
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child: const Text('Beli Sekarang', style: TextStyle(fontSize: 18)),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return const Center(child: Text('Produk tidak ditemukan.'));
          }
        },
      ),
    );
  }
}