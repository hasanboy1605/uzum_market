import 'package:app/src/core/consts/app_colors.dart';
import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowdialogWidget extends StatefulWidget {
  final HomeProvider provider;

  const ShowdialogWidget({super.key, required this.provider});

  @override
  State<ShowdialogWidget> createState() => _AddProductDialogState();
}

class _AddProductDialogState extends State<ShowdialogWidget> {
  final name = TextEditingController();
  final image = TextEditingController();
  final rating = TextEditingController();
  final reviews = TextEditingController();
  final oldPrice = TextEditingController();
  final price = TextEditingController();
  String error = "";

  @override
  void dispose() {
    name.dispose();
    image.dispose();
    rating.dispose();
    reviews.dispose();
    oldPrice.dispose();
    price.dispose();
    super.dispose();
  }

  InputDecoration fieldStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: AppColors.primary, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Container(
        width: 340,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Add Product",
              style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(controller: name, decoration: fieldStyle("Name")),
            const SizedBox(height: 10),
            TextField(controller: image, decoration: fieldStyle("Image URL")),
            const SizedBox(height: 10),
            TextField(controller: rating, keyboardType: TextInputType.number, decoration: fieldStyle("Rating")),
            const SizedBox(height: 10),
            TextField(controller: reviews, keyboardType: TextInputType.number, decoration: fieldStyle("Comments")),
            const SizedBox(height: 10),
            TextField(controller: oldPrice, keyboardType: TextInputType.number, decoration: fieldStyle("Old price")),
            const SizedBox(height: 10),
            TextField(controller: price, keyboardType: TextInputType.number, decoration: fieldStyle("Price")),
            if (error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(error, style: const TextStyle(color: Colors.red)),
              ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Cancel", style: TextStyle(color: AppColors.primary)),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                  ),
                  onPressed: () {
                    if (name.text.isEmpty ||
                        image.text.isEmpty ||
                        rating.text.isEmpty ||
                        reviews.text.isEmpty ||
                        oldPrice.text.isEmpty ||
                        price.text.isEmpty) {
                      setState(() {
                        error = "Hamma maydonlarni to'ldiring";
                      });
                      return;
                    }
                    widget.provider.addProduct({
                      "name": name.text,
                      "image": image.text,
                      "reytingi": rating.text,
                      "sharhlar": reviews.text,
                      "eskiNarxi": oldPrice.text,
                      "narxi": price.text,
                      "isLiked": false,
                    });
                    Navigator.pop(context);
                  },
                  child: const Text("Save"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}