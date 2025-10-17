import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/app_colors.dart';
import 'widgets/kandang_header.dart';
import 'widgets/kandang_card.dart';

class KandangScreen extends StatelessWidget {
  const KandangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const KandangHeader(),
            const SizedBox(height: 16),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Cari nama kandang",
                          icon: Icon(FontAwesomeIcons.magnifyingGlass, size: 18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 46,
                    width: 46,
                    decoration: BoxDecoration(
                      color: Color(0xFFB6FF5C),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(FontAwesomeIcons.sliders,
                        color: Colors.black87, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Daftar Kandang
            const KandangCard(
              nama: "Kandang 1",
              aktif: true,
              bertelur: true,
              jumlahBebek: 40,
              telur: 12,
              jenis: "Mojosari",
              umur: "14 Minggu",
            ),
            const KandangCard(
              nama: "Kandang 2",
              aktif: false,
              bertelur: false,
              jumlahBebek: 0,
              telur: 0,
              jenis: "-",
              umur: "-",
            ),
          ],
        ),
      ),

      // Tombol Tambah
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFB6FF5C),
        onPressed: () {},
        child: const Icon(FontAwesomeIcons.plus, color: Colors.black),
      ),
    );
  }
}
