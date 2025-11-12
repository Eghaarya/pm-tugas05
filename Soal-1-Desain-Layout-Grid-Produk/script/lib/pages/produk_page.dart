import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/animated_appbar.dart';
import '../widgets/produk_card.dart';
import '../widgets/produk_modal.dart';
import '../widgets/pesan_alert.dart';
import '../utils/currency_formatter.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  List<dynamic> produkList = [];
  List<dynamic> filteredProduk = [];
  List<String> kategoriList = [];
  String selectedKategori = 'Semua';
  String searchQuery = '';

  final formatRupiah = FormatRupiah.rupiah;

  @override
  void initState() {
    super.initState();
    loadProduk();
  }

  Future<void> loadProduk() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/produk_data.json',
    );
    final data = json.decode(jsonString);
    setState(() {
      produkList = data;
      filteredProduk = produkList;
      kategoriList = [
        'Semua',
        ...{...produkList.map((p) => p['kategori'] as String)},
      ];
    });
  }

  void filterProduk(String query, String kategori) {
    setState(() {
      searchQuery = query;
      filteredProduk = produkList.where((produk) {
        final matchNama = produk['nama'].toLowerCase().contains(
          query.toLowerCase(),
        );
        final matchKategori =
            kategori == 'Semua' || produk['kategori'] == kategori;
        return matchNama && matchKategori;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final double tinggiLayar = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AnimatedAppBar(),
      body: Stack(
        children: [
          Container(height: tinggiLayar * 0.05, color: Colors.orange[700]),
          Positioned(
            top: 0,
            left: 20,
            right: 20,
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Cari produk...',
                  prefixIcon: Icon(Icons.search, color: Colors.orange),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(14),
                ),
                onChanged: (value) => filterProduk(value, selectedKategori),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 70.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: kategoriList.length,
                    itemBuilder: (context, index) {
                      final kategori = kategoriList[index];
                      final bool aktif = kategori == selectedKategori;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: ChoiceChip(
                          label: Text(
                            kategori,
                            style: TextStyle(
                              color: aktif ? Colors.white : Colors.black87,
                              fontWeight: aktif
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          selected: aktif,
                          backgroundColor: Colors.white,
                          selectedColor: Colors.orange,
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: aktif
                                  ? Colors.orange.shade700
                                  : Colors.grey.shade300,
                              width: aktif ? 2 : 1,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          onSelected: (_) {
                            setState(() {
                              selectedKategori = kategori;
                            });
                            filterProduk(searchQuery, kategori);
                          },
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: GridView.builder(
                      itemCount: filteredProduk.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.85,
                          ),
                      itemBuilder: (context, index) {
                        final p = filteredProduk[index];
                        return ProdukCard(
                          produk: p,
                          formatRupiah: formatRupiah,
                          onTap: () {
                            showProdukModal(
                              context,
                              p,
                              formatRupiah,
                              showPesanAlert,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
