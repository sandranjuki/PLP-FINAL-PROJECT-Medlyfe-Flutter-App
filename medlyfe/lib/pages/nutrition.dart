import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key});

  Widget _card(String title, List<String> bullets) {
    return Card(
      color: Colors.white, // clean background for readability
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            ...bullets.map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '• $b',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text(
              'Nutrition',
              style: TextStyle(fontFamily: 'Poppins', color: Colors.black87),
            ),
          ],
        ),
      ),

      // ➤ UPDATED BACKGROUND FOR LEGIBILITY
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF7F7F7), Color(0xFFECECEC)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 80 : 18,
              vertical: 18,
            ),

            child: Column(
              children: [
                FadeInDown(
                  child: Image.asset(
                    'assets/images/logo.png',
                    height: wide ? 120 : 90,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'Clinical Nutrition Guidance',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: wide ? 22 : 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 12),

                FadeInUp(
                  child: _card('Balanced Diet', [
                    'Consume carbohydrates, proteins and healthy fats in proportion.',
                    'Include at least 5 servings of fruits/vegetables daily.',
                    'Prefer whole grains and lean proteins.',
                  ]),
                ),

                FadeInUp(
                  child: _card('Hydration', [
                    'Aim for 2–3 liters daily depending on activity and weather.',
                    'Limit sugary drinks and alcohol.',
                  ]),
                ),

                FadeInUp(
                  child: _card('Pregnancy Nutrition', [
                    'Increase protein and iron intake.',
                    'Folic acid 400 µg during the first trimester.',
                    'Avoid unpasteurized and raw foods; limit caffeine.',
                  ]),
                ),

                const SizedBox(height: 20),

                Text(
                  'Sources: Kenya MOH guidance & KNH Nutrition Notes (adapted).',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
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
