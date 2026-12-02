import 'package:app/src/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class KatologWidjet extends StatefulWidget {
  const KatologWidjet({super.key});

  @override
  State<KatologWidjet> createState() => _KatologWidjetState();
}

class _KatologWidjetState extends State<KatologWidjet> {
  String selectedCategory = "Muddatli to'lov";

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

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: () {
            setState(() {
              selectedCategory = "Muddatli to'lov";
            });
          },
          child: Row(
            children: [
              SvgPicture.asset("assets/icons/union.svg"),
              const SizedBox(width: 6),
              Text(
                "Muddatli to'lov",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: selectedCategory == "Muddatli to'lov"
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: selectedCategory == "Muddatli to'lov"
                      ? AppColors.black
                      : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        ...categories.map((e) {
          final isSelected = selectedCategory == e;
          return InkWell(
            onTap: () {
              setState(() {
                selectedCategory = e;
              });
            },
            child: Text(
              e,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? AppColors.black : Colors.grey.shade600,
              ),
            ),
          );
        }),
        InkWell(
          onTap: () {
            setState(() {
              selectedCategory = "Yana";
            });
          },
          child: Row(
            children: [
              Text(
                "Yana",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: selectedCategory == "Yana"
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: selectedCategory == "Yana"
                      ? AppColors.black
                      : Colors.grey.shade600,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: selectedCategory == "Yana"
                    ? AppColors.black
                    : Colors.grey.shade600,
              ),
            ],
          ),
        ),
      ],
    );
  }
}