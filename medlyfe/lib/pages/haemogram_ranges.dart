import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class HaemogramPage extends StatelessWidget {
  const HaemogramPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    final Map<String, Map<String, String>> ranges = {
      'Hemoglobin (g/dL)': {'Male': '13.0 - 17.5', 'Female': '12.0 - 15.5'},
      'RBC (×10^12/L)': {'Male': '4.5 - 6.0', 'Female': '3.9 - 5.2'},
      'WBC (×10^9/L)': {'All': '4.0 - 11.0'},
      'Platelets (×10^9/L)': {'All': '150 - 450'},
      'MCV (fL)': {'All': '80 - 100'},
    };

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text('Full Haemogram'),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF3E0), Color(0xFFFFFDE7)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 80 : 12,
              vertical: 16,
            ),
            child: Column(
              children: [
                FadeInDown(
                  child: Text(
                    'Haematology Reference Ranges (Adult)',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: wide ? 20 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView(
                    children: ranges.entries
                        .map(
                          (e) => FadeInUp(
                            child: Card(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      e.key,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...e.value.entries.map(
                                      (kv) => Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              kv.key,
                                              style: const TextStyle(
                                                fontFamily: 'Poppins',
                                              ),
                                            ),
                                          ),
                                          Text(
                                            kv.value,
                                            style: const TextStyle(
                                              fontFamily: 'Poppins',
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (e.key == 'Hemoglobin (g/dL)')
                                      const SizedBox(height: 6),
                                    if (e.key == 'Hemoglobin (g/dL)')
                                      Text(
                                        'Note: Ranges vary with altitude and population. Adapt to local lab reference.',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          color: Colors.red.shade700,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Source: KNH / MOH adapted ranges. Verify with local laboratory.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
