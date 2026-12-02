import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProductCard extends StatefulWidget {
  final Map item;
  const ProductCard({super.key, required this.item});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final FlipCardController _flipController = FlipCardController();
  bool _isDeleting = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();
    final id = widget.item["id"].toString();
    final liked = provider.isLiked(id);
    final price = double.tryParse(widget.item["narxi"].toString()) ?? 0;
    final monthly = (price / 12).round();

    return FlipCard(
      key: ValueKey(id),
      controller: _flipController,
      speed: 800, // Aylanish tezligi (millisekundda — qancha katta bo'lsa shuncha sekin)
      back: Container(
        height: 460,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 16,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 12,
          children: [
            IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: Colors.red),
              onPressed: _isDeleting
                  ? null
                  : () async {
                      setState(() {
                        _isDeleting = true;
                      });

                      await Future.delayed(const Duration(milliseconds: 500));
                      provider.deleteProduct(id);
                    },
              icon: _isDeleting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(CupertinoIcons.delete, color: Colors.white),
            ),
            IconButton.filled(
              style: IconButton.styleFrom(
                backgroundColor: liked ? Colors.red : const Color(0xFF7000FF),
              ),
              onPressed: () async {
                provider.toggleLike(id);
                await Future.delayed(const Duration(milliseconds: 400));
                if (!mounted) return;
                _flipController.toggleCard();
              },
              icon: Icon(
                liked ? CupertinoIcons.heart_fill : CupertinoIcons.heart,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      front: Container(
        height: 460,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              blurRadius: 16,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rasm qismi
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Container(
                    height: 300,
                    width: double.infinity,
                    color: Colors.white,
                    child: Image.network(
                      widget.item["image"].toString(),
                      height: 300,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.image, size: 56, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7000FF),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      "Aksiya",
                      style: GoogleFonts.inter(fontSize: 11, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            // Matn va narx qismi
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 36,
                      child: Text(
                        widget.item["name"].toString(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(fontSize: 13, height: 1.3),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        SvgPicture.asset("assets/icons/star.svg"),
                        Text(
                          " ${widget.item["reytingi"]} (${widget.item["sharhlar"]} sharh)",
                          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFF00),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        "$monthly so'm/oyiga",
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${widget.item["eskiNarxi"]} so'm",
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              "${widget.item["narxi"]} so'm",
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          padding: const EdgeInsets.all(7),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: SvgPicture.asset("assets/icons/save.svg"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}