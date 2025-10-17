import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../core/app_colors.dart';
import 'summary_card.dart';

class KandangHeader extends StatelessWidget {
  const KandangHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        top: 50,
        left: 20,
        right: 20,
        bottom: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF004D40), Color(0xFF00332E)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul & Ikon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Manajemen Kandang",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(FontAwesomeIcons.warehouse, color: Colors.white, size: 26),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            "Kelola informasi kandang dan populasi bebek",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),

          // Summary cards
          Row(
            children: const [
              SummaryCard("12 Kandang", "Total Kandang", FontAwesomeIcons.warehouse),
              SummaryCard("800 Ekor", "Jumlah Bebek", FontAwesomeIcons.drumstickBite),
              SummaryCard("3 Kandang", "Kandang Bertelur", FontAwesomeIcons.egg),
            ],
          ),
        ],
      ),
    );
  }
}
