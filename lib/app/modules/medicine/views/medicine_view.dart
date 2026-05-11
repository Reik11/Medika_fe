import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class MedicineView extends StatelessWidget {
  const MedicineView({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = [
      {
        'name': 'Paracetamol',
        'category': 'Analgesik',
        'stock': 120,
        'price': 'Rp 3.000',
      },
      {
        'name': 'Amoxicillin',
        'category': 'Antibiotik',
        'stock': 12,
        'price': 'Rp 8.000',
      },
      {
        'name': 'Vitamin C',
        'category': 'Suplemen',
        'stock': 5,
        'price': 'Rp 15.000',
      },
      {
        'name': 'OBH Combi',
        'category': 'Sirup',
        'stock': 42,
        'price': 'Rp 18.000',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        title: const Text('Manajemen Obat'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Form tambah obat belum dibuat'),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // HEADER SUMMARY
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF1565C0),
                    Color(0xFF42A5F5),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Obat',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '248 Item',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // SEARCH
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Cari obat...',
                  prefixIcon: Icon(Icons.search),
                  suffixIcon:
                      Icon(Icons.filter_list),
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // FILTER CHIPS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip('Semua', true),
                  _chip('Stok Menipis', false),
                  _chip('Vitamin', false),
                  _chip('Antibiotik', false),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // LIST
            Expanded(
              child: ListView.builder(
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  final item = medicines[index];
                  final stock =
                      item['stock'] as int;
                  final lowStock = stock <= 20;

                  return Container(
                    margin:
                        const EdgeInsets.only(
                            bottom: 14),
                    padding:
                        const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                              22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.04),
                          blurRadius: 20,
                          offset:
                              const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration:
                              BoxDecoration(
                            color: AppColors
                                .primary
                                .withOpacity(
                                    0.08),
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        16),
                          ),
                          child: const Icon(
                            Icons
                                .medication_rounded,
                            color:
                                AppColors
                                    .primary,
                          ),
                        ),
                        const SizedBox(
                            width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              Text(
                                item['name']
                                    as String,
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                  fontSize:
                                      16,
                                ),
                              ),
                              const SizedBox(
                                  height: 4),
                              Text(
                                item['category']
                                    as String,
                                style:
                                    const TextStyle(
                                  color:
                                      AppColors
                                          .grey,
                                ),
                              ),
                              const SizedBox(
                                  height: 6),
                              Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal:
                                      10,
                                  vertical: 4,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color: lowStock
                                      ? Colors
                                          .red
                                          .withOpacity(
                                              0.1)
                                      : Colors
                                          .green
                                          .withOpacity(
                                              0.1),
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              20),
                                ),
                                child: Text(
                                  'Stok $stock',
                                  style:
                                      TextStyle(
                                    color: lowStock
                                        ? AppColors
                                            .danger
                                        : AppColors
                                            .success,
                                    fontSize:
                                        12,
                                    fontWeight:
                                        FontWeight
                                            .w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .end,
                          children: [
                            Text(
                              item['price']
                                  as String,
                              style:
                                  const TextStyle(
                                color: AppColors
                                    .primary,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                            PopupMenuButton(
                              itemBuilder:
                                  (context) =>
                                      const [
                                PopupMenuItem(
                                  child:
                                      Text(
                                          'Edit'),
                                ),
                                PopupMenuItem(
                                  child:
                                      Text(
                                          'Hapus'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(
      String label, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Chip(
        label: Text(label),
        side: BorderSide.none,
        backgroundColor: selected
            ? AppColors.primary
            : Colors.white,
        labelStyle: TextStyle(
          color:
              selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}