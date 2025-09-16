import 'package:flutter/material.dart';

class KandangScreen extends StatelessWidget {
  const KandangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Ini adalah halaman Kandang',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
