import 'package:flutter/material.dart';
import '../screens/home/home_screen.dart';
import '../screens/kandang/kandang_screen.dart';
import '../screens/settings/settings_screen.dart';
import '../core/app_colors.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  // ✅ Daftar halaman sesuai urutan menu
  final List<Widget> _pages = const [
    HomeScreen(), // index 0
    KandangScreen(), // index 1 (menu Gudang)
    Placeholder(), // index 2 (Produksi)
    Placeholder(), // index 3 (Pakan)
    SettingsScreen(), // index 4
  ];

  // ✅ Fungsi saat tombol menu diklik
  void _onItemTapped(int index) {
    print("Klik menu index: $index"); // debug
    setState(() {
      _selectedIndex = index;
    });
  }

  // ✅ Ikon menu sesuai urutan
  final List<IconData> _icons = [
    Icons.home, // index 0
    Icons.warehouse, // index 1 (Gudang/Kandang)
    Icons.egg, // index 2 (Produksi)
    Icons.grass, // index 3 (Pakan)
    Icons.settings, // index 4 (Settings)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_icons.length, (index) {
              final isActive = index == _selectedIndex;
              return IconButton(
                icon: Icon(
                  _icons[index],
                  color: isActive ? const Color.fromARGB(255, 164, 221, 8) : Colors.white,
                  size: isActive ? 28 : 24,
                ),
                onPressed: () => _onItemTapped(index),
              );
            }),
          ),
        ),
      ),
    );
  }
}
