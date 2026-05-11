import 'package:flutter/material.dart';

import '../../../theme/app_colors.dart';

class PrescriptionView extends StatelessWidget {
  const PrescriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    final prescriptions = [
      {
        'patient': 'Andi Saputra',
        'ocr': 'Amoxicillin 500mg, 3x1 selama 5 hari',
        'status': 'Menunggu',
      },
      {
        'patient': 'Siti Rahma',
        'ocr': 'Paracetamol 500mg, 3x1',
        'status': 'Disetujui',
      },
      {
        'patient': 'Budi Santoso',
        'ocr': 'Cefixime 200mg, 2x1',
        'status': 'Ditolak',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      appBar: AppBar(
        title: const Text('Verifikasi Resep'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // HEADER SUMMARY
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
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
                    'Resep Menunggu',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '12 Resep',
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

            // LIST
            Expanded(
              child: ListView.builder(
                itemCount: prescriptions.length,
                itemBuilder: (context, index) {
                  final item = prescriptions[index];
                  final status =
                      item['status'] as String;

                  Color statusColor;
                  switch (status) {
                    case 'Disetujui':
                      statusColor = AppColors.success;
                      break;
                    case 'Ditolak':
                      statusColor = AppColors.danger;
                      break;
                    default:
                      statusColor = AppColors.warning;
                  }

                  return Container(
                    margin:
                        const EdgeInsets.only(
                            bottom: 14),
                    padding:
                        const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(
                              24),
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
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        // HEADER
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item['patient']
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
                            ),
                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration:
                                  BoxDecoration(
                                color: statusColor
                                    .withOpacity(
                                        0.1),
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            20),
                              ),
                              child: Text(
                                status,
                                style:
                                    TextStyle(
                                  color:
                                      statusColor,
                                  fontWeight:
                                      FontWeight
                                          .w600,
                                  fontSize:
                                      12,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // OCR BOX
                        Container(
                          width: double.infinity,
                          padding:
                              const EdgeInsets.all(
                                  14),
                          decoration:
                              BoxDecoration(
                            color: const Color(
                                0xFFF8FAFC),
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        16),
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              const Text(
                                'Hasil OCR',
                                style:
                                    TextStyle(
                                  fontWeight:
                                      FontWeight
                                          .w600,
                                  fontSize:
                                      12,
                                  color:
                                      AppColors
                                          .grey,
                                ),
                              ),
                              const SizedBox(
                                  height: 6),
                              Text(
                                item['ocr']
                                    as String,
                              ),
                            ],
                          ),
                        ),

                        if (status ==
                            'Menunggu') ...[
                          const SizedBox(
                              height: 16),
                          Row(
                            children: [
                              Expanded(
                                child:
                                    OutlinedButton(
                                  onPressed:
                                      () {
                                    ScaffoldMessenger.of(
                                            context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content:
                                            Text(
                                          'Resep ditolak',
                                        ),
                                      ),
                                    );
                                  },
                                  style:
                                      OutlinedButton.styleFrom(
                                    foregroundColor:
                                        AppColors
                                            .danger,
                                  ),
                                  child:
                                      const Text(
                                    'Tolak',
                                  ),
                                ),
                              ),
                              const SizedBox(
                                  width: 12),
                              Expanded(
                                child:
                                    ElevatedButton(
                                  onPressed:
                                      () {
                                    ScaffoldMessenger.of(
                                            context)
                                        .showSnackBar(
                                      const SnackBar(
                                        content:
                                            Text(
                                          'Resep disetujui',
                                        ),
                                      ),
                                    );
                                  },
                                  child:
                                      const Text(
                                    'Setujui',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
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
}