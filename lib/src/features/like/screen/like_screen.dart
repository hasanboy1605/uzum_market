import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:app/src/features/home/screens/home_screen.dart';
import 'package:app/src/features/home/widget/product_widjet.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LikedScreen extends StatelessWidget {
  const LikedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final liked = provider.likedProducts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Saralangan"),
      ),
      body: liked.isEmpty
          ? Center(child: Text("Saralangan mahsulotlar yo'q"))
          : SingleChildScrollView(
              child: Center(
                child: Container(
                  width: 1200,
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    crossAxisAlignment: WrapCrossAlignment.start,
                    children: liked.map((item) {
                      return SizedBox(
                        width: 227,
                        child: ProductCard(item: item),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
    );
  }
}