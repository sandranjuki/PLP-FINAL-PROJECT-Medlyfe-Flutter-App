import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class RenalFunctionPage extends StatelessWidget {
  const RenalFunctionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tests = [
      {
        "name": "Creatinine",
        "range": "0.6–1.3 mg/dL",
        "description":
            "Reflects kidney filtration efficiency. Elevated levels suggest impaired renal function.",
        "icon": Icons.science,
      },
      {
        "name": "Urea",
        "range": "7–20 mg/dL",
        "description":
            "Indicates how effectively kidneys remove waste. High levels may point to dehydration or kidney disease.",
        "icon": Icons.bloodtype,
      },
      {
        "name": "Sodium",
        "range": "135–145 mmol/L",
        "description":
            "Essential for fluid balance and nerve function. Abnormal levels may indicate kidney or hormonal imbalance.",
        "icon": Icons.water_drop,
      },
      {
        "name": "Potassium",
        "range": "3.5–5.0 mmol/L",
        "description":
            "Vital for muscle and heart function. High or low levels can be life-threatening.",
        "icon": Icons.favorite,
      },
      {
        "name": "Chloride",
        "range": "98–106 mmol/L",
        "description":
            "Maintains acid-base and fluid balance. Often mirrors changes in sodium levels.",
        "icon": Icons.bubble_chart,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Renal Function Tests",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
        elevation: 4,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FadeInDown(
            duration: const Duration(milliseconds: 900),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Colors.green.shade700, Colors.green.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Overview",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Renal function tests assess how well your kidneys filter blood, maintain electrolyte balance, and remove waste products.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...tests.map(
            (test) => FadeInUp(
              duration: const Duration(milliseconds: 800),
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 5,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.green.shade100,
                    child: Icon(
                      test["icon"] as IconData,
                      color: Colors.green.shade700,
                      size: 26,
                    ),
                  ),
                  title: Text(
                    test["name"].toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Normal Range: ${test["range"]}",
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        test["description"].toString(),
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FadeInUp(
            duration: const Duration(milliseconds: 1000),
            child: Center(
              child: Text(
                "💧 Healthy kidneys, healthy you!",
                style: TextStyle(
                  color: Colors.green.shade800,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
