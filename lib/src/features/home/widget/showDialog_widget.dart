import 'dart:io';

import 'package:app/src/core/consts/app_colors.dart';
import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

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

  final ImagePicker _picker = ImagePicker();
  File? selectedImage;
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

  Future<void> pickImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
        image.clear();
      });
    }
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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Add Product",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              TextField(controller: name, decoration: fieldStyle("Name")),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: pickImage,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: selectedImage != null
                                ? AppColors.primary
                                : Colors.black,
                            width: selectedImage != null ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (selectedImage != null) ...[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.file(
                                  selectedImage!,
                                  width: 28,
                                  height: 28,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Flexible(
                                child: Text(
                                  "Tanlandi",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13),
                                ),
                              ),
                            ] else ...[
                              const Icon(Icons.photo_library_outlined, size: 18),
                              const SizedBox(width: 6),
                              const Flexible(
                                child: Text(
                                  "Rasm tanlang",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 13),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: image,
                      onChanged: (value) {
                        if (value.isNotEmpty && selectedImage != null) {
                          setState(() {
                            selectedImage = null;
                          });
                        }
                      },
                      decoration: fieldStyle("URL"),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: rating,
                keyboardType: TextInputType.number,
                decoration: fieldStyle("Rating"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: reviews,
                keyboardType: TextInputType.number,
                decoration: fieldStyle("Comments"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: oldPrice,
                keyboardType: TextInputType.number,
                decoration: fieldStyle("Old price"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: price,
                keyboardType: TextInputType.number,
                decoration: fieldStyle("Price"),
              ),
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
                    child: Text(
                      "Cancel",
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                    ),
                    onPressed: () {
                      final imageValue = selectedImage != null
                          ? selectedImage!.path
                          : image.text.trim();

                      if (name.text.isEmpty ||
                          imageValue.isEmpty ||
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
                        "image": imageValue,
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
      ),
    );
  }
}