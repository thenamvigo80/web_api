import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/product_api.dart';
import '../widgets/product_card.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      appBar: AppBar(
        title: const Text(
          "Danh sách sản phẩm",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: FutureBuilder<List<Product>>(
        future: ProductApi.fetchProducts(),
        builder: (context, snapshot) {
          // 1️⃣ Đang tải dữ liệu
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // 2️⃣ Lỗi khi gọi API
          if (snapshot.hasError) {
            return const Center(
              child: Text(
                "❌ Lỗi tải dữ liệu từ WebAPI",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          // 3️⃣ Không có dữ liệu
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "Không có sản phẩm",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          // 4️⃣ Có dữ liệu
          final List<Product> products = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(12),
            child: GridView.builder(
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,       // 2 cột – giống trang TMĐT
                childAspectRatio: 0.62,  // tỉ lệ thẻ sản phẩm
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
