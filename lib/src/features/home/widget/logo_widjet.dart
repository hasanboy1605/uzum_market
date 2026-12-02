import 'package:app/src/core/consts/app_colors.dart';
import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:app/src/features/like/screen/like_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LogoWidjet extends StatefulWidget {
  const LogoWidjet({super.key});

  @override
  State<LogoWidjet> createState() => _LogoWidjetState();
}

class _LogoWidjetState extends State<LogoWidjet> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return Row(
      children: [
        // Logo
        SvgPicture.asset("assets/icons/logo.svg"),
        const SizedBox(width: 8),
        Text(
          "uzum market",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 24),

        // Katalog tugmasi
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFEAEAF9),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: [
              SvgPicture.asset("assets/icons/katalog.svg"),
              const SizedBox(width: 8),
              Text(
                "Katalog",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),

        // Search qismi (Expanded bo'lgani uchun sig'may qolmaydi)
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Mahsulotlar va turkumlar izlash",
                      hintStyle: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    // Qidiruv bosilganda bajariladigan amal
                  },
                  child: Container(
                    width: 72,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F4F7),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(3),
                        bottomRight: Radius.circular(3),
                      ),
                    ),
                    child: const Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),

        // Kirish
        Row(
          children: [
            SvgPicture.asset("assets/icons/person.svg"),
            const SizedBox(width: 8),
            Text("Kirish", style: GoogleFonts.inter(fontSize: 14)),
          ],
        ),
        const SizedBox(width: 18),

        // Saralangan
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChangeNotifierProvider.value(
                  value: provider,
                  child: const LikedScreen(),
                ),
              ),
            );
          },
          child: Row(
            children: [
              SvgPicture.asset("assets/icons/like.svg"),
              const SizedBox(width: 8),
              Text(
                "Saralangan (${provider.likedProducts.length})",
                style: GoogleFonts.inter(fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(width: 18),

        // Savat
        Row(
          children: [
            SvgPicture.asset("assets/icons/save.svg"),
            const SizedBox(width: 8),
            Text("Savat", style: GoogleFonts.inter(fontSize: 14)),
          ],
        ),
      ],
    );
  }
}