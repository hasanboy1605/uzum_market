import 'package:app/src/core/consts/app_colors.dart';
import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:app/src/features/like/screen/like_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  InputDecoration fieldStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.black),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
    );
  }

  void showAddDialog(BuildContext context) {
    final provider = context.read<HomeProvider>();
    final name = TextEditingController();
    final image = TextEditingController();
    final rating = TextEditingController();
    final reviews = TextEditingController();
    final oldPrice = TextEditingController();
    final price = TextEditingController();
    String error = "";

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Container(
                width: 340,
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Add Product", style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 12),
                    TextField(controller: name, decoration: fieldStyle("Name")),
                    SizedBox(height: 10),
                    TextField(controller: image, decoration: fieldStyle("Image URL")),
                    SizedBox(height: 10),
                    TextField(controller: rating, keyboardType: TextInputType.number, decoration: fieldStyle("Rating")),
                    SizedBox(height: 10),
                    TextField(controller: reviews, keyboardType: TextInputType.number, decoration: fieldStyle("Comments")),
                    SizedBox(height: 10),
                    TextField(controller: oldPrice, keyboardType: TextInputType.number, decoration: fieldStyle("Old price")),
                    SizedBox(height: 10),
                    TextField(controller: price, keyboardType: TextInputType.number, decoration: fieldStyle("Price")),
                    if (error != "")
                      Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(error, style: TextStyle(color: Colors.red)),
                      ),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                          },
                          child: Text("Cancel", style: TextStyle(color: AppColors.primary)),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                          ),
                          onPressed: () {
                            if (name.text.isEmpty || image.text.isEmpty || rating.text.isEmpty || reviews.text.isEmpty || oldPrice.text.isEmpty || price.text.isEmpty) {
                              setState(() {
                                error = "Hamma maydonlarni to'ldiring";
                              });
                              return;
                            }
                            provider.addProduct({
                              "name": name.text,
                              "image": image.text,
                              "reytingi": rating.text,
                              "sharhlar": reviews.text,
                              "eskiNarxi": oldPrice.text,
                              "narxi": price.text,
                              "isLiked": false,
                            });
                            Navigator.pop(dialogContext);
                          },
                          child: Text("Save"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = [
      "Elektronika",
      "Maishiy texnika",
      "Kiyim",
      "Poyabzallar",
      "Aksessuarlar",
      "Go'zallik va parvarish",
      "Salomatlik",
      "Uy-ro'zg'or buyumlari",
      "Qurilish va ta'mirlash",
    ];

    return ChangeNotifierProvider(
      create: (context) => HomeProvider()..getLaptops(),
      child: Builder(
        builder: (context) {
          final provider = context.watch<HomeProvider>();
          return Scaffold(
            backgroundColor: Colors.white,
            floatingActionButton: FloatingActionButton(
              backgroundColor: AppColors.primary,
              onPressed: () {
                showAddDialog(context);
              },
              child: Icon(Icons.add, color: Colors.white),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 50),
                Container(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset("assets/icons/logo.svg"),
                      Text("uzum market", style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      SizedBox(width: 32),
                      Container(
                        width: 120,
                        child: Row(children: [
                          SvgPicture.asset("assets/icons/katalog.svg"),
                          Text("Katolog", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight(500), color: AppColors.primary)),
                        ]),
                      ),
                      Container(
                        width: 528,
                        child: TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: "Mahsulotlar va turkumlar izlash",
                          ),
                        ),
                      ),
                      SizedBox(width: 24),
                      Container(
                        width: 87,
                        child: Row(children: [
                          SvgPicture.asset("assets/icons/person.svg"),
                          SizedBox(width: 14),
                          Text("Kirish", style: GoogleFonts.inter(fontSize: 14)),
                        ]),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ChangeNotifierProvider.value(
                                value: provider,
                                child: LikedScreen(),
                              ),
                            ),
                          );
                        },
                        child: Row(children: [
                          SvgPicture.asset("assets/icons/like.svg"),
                          SizedBox(width: 14),
                          Text("Saralangan (${provider.likedProducts.length})", style: GoogleFonts.inter(fontSize: 14)),
                        ]),
                      ),
                      SizedBox(width: 24),
                      Container(
                        width: 87,
                        child: Row(children: [
                          SvgPicture.asset("assets/icons/save.svg"),
                          SizedBox(width: 14),
                          Text("Savat", style: GoogleFonts.inter(fontSize: 14)),
                        ]),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12),
                Container(
                  width: 1200,
                  height: 32,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 16,
                            height: 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.red, width: 2),
                            ),
                          ),
                          SizedBox(width: 6),
                          Text("Muddatli to'lov", style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      ...categories.map((e) {
                        return Text(e, style: GoogleFonts.inter(fontSize: 12, color: Colors.black87));
                      }),
                      Row(
                        children: [
                          Text("Yana", style: GoogleFonts.inter(fontSize: 12, color: Colors.black87)),
                          Icon(Icons.keyboard_arrow_down, size: 16),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Expanded(
                  child: provider.status == HomeStatus.loading
                      ? Center(child: CircularProgressIndicator())
                      : provider.status == HomeStatus.error
                          ? Center(child: Text("Xatolik yuz berdi"))
                          : SingleChildScrollView(
                              child: Center(
                                child: Container(
                                  width: 1200,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: Container(
                                          height: 400,
                                          width: 1200,
                                          child: Image.asset("assets/images/imege1.png", fit: BoxFit.cover),
                                        ),
                                      ),
                                      SizedBox(height: 32),
                                      Text("Arzon narxlar >", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold)),
                                      SizedBox(height: 16),
                                      Wrap(
                                        spacing: 16,
                                        runSpacing: 16,
                                        crossAxisAlignment: WrapCrossAlignment.start,
                                        children: provider.data.map((item) {
                                          return SizedBox(
                                            width: 227,
                                            child: ProductCard(item: item),
                                          );
                                        }).toList(),
                                      ),
                                      SizedBox(height: 40),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Map item;
  const ProductCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final id = item["id"].toString();
    final liked = provider.isLiked(id);
    final price = double.tryParse(item["narxi"].toString()) ?? 0;
    final monthly = (price / 12).round();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                height: 232,
                width: double.infinity,
                color: Color(0xFFF2F2F2),
                child: Image.network(
                  item["image"].toString(),
                  height: 232,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;
                    return Center(child: CircularProgressIndicator());
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Center(child: Icon(Icons.image, size: 56, color: Colors.grey));
                  },
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              child: IconButton(
                onPressed: () {
                  provider.deleteProduct(id);
                },
                icon: Icon(Icons.delete_outline, color: Colors.red),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () {
                  provider.toggleLike(id);
                },
                icon: Icon(
                  liked ? Icons.favorite : Icons.favorite_border,
                  color: liked ? Colors.red : Colors.black54,
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Color(0xFF7000FF),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text("Aksiya", style: GoogleFonts.inter(fontSize: 11, color: Colors.white)),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Text(
          item["name"].toString(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.inter(fontSize: 13),
        ),
        SizedBox(height: 4),
        Row(
          children: [
            SvgPicture.asset("assets/icons/star.svg"),
            Text(" ${item["reytingi"]} (${item["sharhlar"]} sharh)", style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
          ],
        ),
        SizedBox(height: 6),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          color: Color(0xFFFFFF00),
          child: Text("$monthly so'm/oyiga", style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500)),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${item["eskiNarxi"]} so'm",
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.grey, decoration: TextDecoration.lineThrough),
                ),
                Text(
                  "${item["narxi"]} so'm",
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(18),
              ),
              child: SvgPicture.asset("assets/icons/save.svg"),
            ),
          ],
        ),
      ],
    );
  }
}