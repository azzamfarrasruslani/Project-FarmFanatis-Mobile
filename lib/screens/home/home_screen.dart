import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import 'widgets/home_header.dart';
import 'widgets/stat_card.dart';
import 'widgets/quick_action_button.dart';
import 'widgets/activity_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const HomeHeader(),
              const SizedBox(height: 20),

              // Statistik
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: const [
                    StatCard(
                      icon: Icons.attach_money,
                      title: "Penghasilan",
                      value: "Rp.170.000",
                      subtitle: "Hari ini",
                    ),
                    StatCard(
                      icon: Icons.egg,
                      title: "Produksi Telur",
                      value: "100 Butir",
                      subtitle: "Hari ini",
                    ),
                    StatCard(
                      icon: Icons.shopping_cart,
                      title: "Telur Terjual",
                      value: "200 Butir",
                      subtitle: "Hari ini",
                    ),
                    StatCard(
                      icon: Icons.price_change,
                      title: "Harga Telur",
                      value: "Rp.2.800",
                      subtitle: "Perbutir",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Aksi Cepat
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Aksi Cepat',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        QuickActionButton(
                          icon: Icons.add,
                          label: "Tambah Telur",
                          onPressed: () {},
                        ),
                        const SizedBox(width: 10),
                        QuickActionButton(
                          icon: Icons.task_alt,
                          label: "Tambah Tugas",
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Aktivitas Terbaru
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Aktifitas Terbaru',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    ActivityItem(
                      success: true,
                      text: "Coop A1 - Eggs collected",
                      time: "2 hours ago",
                    ),
                    ActivityItem(
                      success: false,
                      text: "Feed restocked in Storage B",
                      time: "4 hours ago",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
