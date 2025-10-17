import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'status_chip.dart';

class KandangCard extends StatelessWidget {
  final String nama;
  final bool aktif;
  final bool bertelur;
  final int jumlahBebek;
  final int telur;
  final String jenis;
  final String umur;

  const KandangCard({
    super.key,
    required this.nama,
    required this.aktif,
    required this.bertelur,
    required this.jumlahBebek,
    required this.telur,
    required this.jenis,
    required this.umur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header kandang
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(FontAwesomeIcons.warehouse,
                      color: aktif ? Colors.green : Colors.grey, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    nama,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
              const Icon(FontAwesomeIcons.ellipsisVertical, size: 18),
            ],
          ),
          const SizedBox(height: 8),

          // Status
          Row(
            children: [
              StatusChip(
                text: aktif ? "Aktif" : "Tidak Aktif",
                color: aktif ? Colors.green : Colors.red,
              ),
              const SizedBox(width: 6),
              StatusChip(
                text: bertelur ? "Bertelur" : "Tidak Bertelur",
                color: bertelur ? Colors.green[200]! : Colors.red[200]!,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Detail
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text.rich(TextSpan(children: [
                const TextSpan(text: "Jumlah Bebek\n"),
                TextSpan(
                    text: "$jumlahBebek Ekor",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ])),
              Text.rich(TextSpan(children: [
                const TextSpan(text: "Telur Hari Ini\n"),
                TextSpan(
                  text: "$telur Butir",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: telur > 0 ? Colors.green : Colors.red,
                  ),
                ),
              ])),
            ],
          ),
          const SizedBox(height: 8),
          Text("Jenis Bebek: $jenis"),
          Text("Umur: $umur"),
        ],
      ),
    );
  }
}
