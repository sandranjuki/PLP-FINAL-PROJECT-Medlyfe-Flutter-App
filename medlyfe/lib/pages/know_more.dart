import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'haemogram_ranges.dart';
import 'liver_function.dart';
import 'renal_function.dart';
import 'urinalysis.dart';
import 'pregnancy_info.dart';

class KnowMorePage extends StatelessWidget {
  const KnowMorePage({super.key});

  Widget _tile(
    BuildContext ctx,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return FadeInUp(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.all(14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () =>
            Navigator.push(ctx, MaterialPageRoute(builder: (_) => page)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.white),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    final cross = wide ? 3 : 2;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text(
              'Knowledge Hub',
              style: TextStyle(fontFamily: 'Poppins'),
            ),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 60 : 14,
              vertical: 18,
            ),
            child: Column(
              children: [
                FadeInDown(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: wide ? 120 : 88,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Clinical Reference Dashboard',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: wide ? 20 : 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: cross,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    children: [
                      _tile(
                        context,
                        'Full Haemogram',
                        Icons.bloodtype,
                        Colors.red.shade400,
                        const HaemogramPage(),
                      ),
                      _tile(
                        context,
                        'Liver Function (LFTs)',
                        Icons.medical_information,
                        Colors.orange.shade400,
                        const LiverFunctionPage(),
                      ),
                      _tile(
                        context,
                        'Kidney Function (RFTs)',
                        Icons.science,
                        Colors.teal.shade400,
                        const RenalFunctionPage(),
                      ),
                      _tile(
                        context,
                        'Urinalysis',
                        Icons.water_drop,
                        Colors.blue.shade400,
                        const UrinalysisPage(),
                      ),
                      _tile(
                        context,
                        'Pregnancy (Trimester)',
                        Icons.pregnant_woman,
                        Colors.pink.shade400,
                        const PregnancyInfoPage(),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Values adapted from KNH/MOH clinical references — verify with local lab reports.',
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
