import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class LiverFunctionPage extends StatelessWidget {
  const LiverFunctionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tests = [
      {"name": "ALT", "range": "7–56 U/L"},
      {"name": "AST", "range": "10–40 U/L"},
      {"name": "ALP", "range": "44–147 U/L"},
      {"name": "Bilirubin", "range": "0.1–1.2 mg/dL"},
      {"name": "Albumin", "range": "3.4–5.4 g/dL"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Liver Function Tests"),
        backgroundColor: Colors.blue.shade700,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...tests.map(
            (test) => FadeInUp(
              duration: const Duration(milliseconds: 800),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(
                    test["name"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text("Normal Range: ${test["range"]}"),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
