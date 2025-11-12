import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProdukCard extends StatefulWidget {
  final Map<String, dynamic> produk;
  final NumberFormat formatRupiah;
  final VoidCallback onTap;

  const ProdukCard({
    super.key,
    required this.produk,
    required this.formatRupiah,
    required this.onTap,
  });

  @override
  State<ProdukCard> createState() => _ProdukCardState();
}

class _ProdukCardState extends State<ProdukCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.produk;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: hovered ? Colors.orange.shade300 : Colors.grey.shade300,
                blurRadius: hovered ? 10 : 4,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Center(
                    child: Image.asset(p['gambar'], fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  p['nama'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  widget.formatRupiah.format(p['harga']),
                  style: const TextStyle(
                    color: Colors.orange,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      '${p['rating']} (${(p['jumlah_rating'] / 1000).toStringAsFixed(1)}k)',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
