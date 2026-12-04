import 'package:app/src/core/consts/app_colors.dart';
import 'package:app/src/features/home/provider/home_provider.dart';
import 'package:app/src/features/home/widget/add_widget.dart';
import 'package:app/src/features/home/widget/katolog_widjet.dart';
import 'package:app/src/features/home/widget/logo_widjet.dart';
import 'package:app/src/features/home/widget/product_widjet.dart';
import 'package:app/src/features/home/widget/showDialog_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider()..getLaptops(),
      child: Builder(
        builder: (context) {
          final provider = context.watch<HomeProvider>();
          return Scaffold(
            backgroundColor: Colors.white,
            floatingActionButton: kIsWeb
                ? null
                : FloatingActionButton(
                    backgroundColor: AppColors.primary,
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => ShowdialogWidget(
                          provider: context.read<HomeProvider>(),
                        ),
                      );
                    },
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: kIsWeb ? 140 : 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 8),
                    Expanded(
                      child: provider.status == HomeStatus.loading
                          ? const Center(child: CircularProgressIndicator())
                          : provider.status == HomeStatus.error
                              ? const Center(child: Text("Xatolik yuz berdi"))
                              : SingleChildScrollView(
                                  child: Center(
                                    child: ConstrainedBox(
                                      constraints: const BoxConstraints(
                                        maxWidth: 1200,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            height: 40,
                                            child: LogoWidjet(),
                                          ),
                                          const SizedBox(height: 12),
                                          if (kIsWeb)
                                            const SizedBox(
                                              height: 32,
                                              child: KatologWidjet(),
                                            ),
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: SizedBox(child: AdWidget()),
                                          ),
                                          const SizedBox(height: 32),
                                          Text(
                                            "Arzon narxlar >",
                                            style: GoogleFonts.inter(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Wrap(
                                            spacing: 16,
                                            runSpacing: 16,
                                            crossAxisAlignment:
                                                WrapCrossAlignment.start,
                                            children: provider.data.map((item) {
                                              return SizedBox(
                                                width: 227,
                                                child: ProductCard(
                                                  key: ValueKey(item["id"]),
                                                  item: item,
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                          const SizedBox(height: 40),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}