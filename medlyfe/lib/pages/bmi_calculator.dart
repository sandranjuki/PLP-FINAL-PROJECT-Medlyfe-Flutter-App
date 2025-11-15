import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController _heightCtrl = TextEditingController();
  final TextEditingController _weightCtrl = TextEditingController();

  double? _bmi;
  String _status = '';

  @override
  void initState() {
    super.initState();
    _loadLast();
  }

  Future<void> _loadLast() async {
    final prefs = await SharedPreferences.getInstance();
    final lastBMI = prefs.getDouble('medlyfe_bmi_last');
    final lastHeight = prefs.getDouble('medlyfe_bmi_height');
    final lastWeight = prefs.getDouble('medlyfe_bmi_weight');

    if (lastHeight != null) _heightCtrl.text = lastHeight.toString();
    if (lastWeight != null) _weightCtrl.text = lastWeight.toString();

    if (lastBMI != null) {
      setState(() {
        _bmi = lastBMI;
        _status = _interpret(lastBMI);
      });
    }
  }

  Future<void> _save(double bmi, double height, double weight) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('medlyfe_bmi_last', bmi);
    await prefs.setDouble('medlyfe_bmi_height', height);
    await prefs.setDouble('medlyfe_bmi_weight', weight);
  }

  String _interpret(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal weight';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  void _calculate() {
    final double? h = double.tryParse(_heightCtrl.text);
    final double? w = double.tryParse(_weightCtrl.text);

    if (h == null || w == null || h <= 0) return;

    final bmi = w / ((h / 100) * (h / 100));

    setState(() {
      _bmi = bmi;
      _status = _interpret(bmi);
    });

    _save(bmi, h, w);
  }

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 650;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'BMI Calculator',
          style: TextStyle(fontFamily: 'Poppins'),
        ),
      ),

      // -------- NEW HIGH-CONTRAST BACKGROUND --------
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF7F7F7), Color(0xFFEFEFEF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 80 : 20,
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
                const SizedBox(height: 12),

                FadeInUp(
                  child: Card(
                    color: Colors.white, // clean readable bg
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          // -------- TextField Styling Fixed --------
                          TextField(
                            controller: _heightCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Height (cm)',
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          TextField(
                            controller: _weightCtrl,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Weight (kg)',
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),

                          ElevatedButton.icon(
                            onPressed: _calculate,
                            icon: const Icon(Icons.calculate),
                            label: const Text('Calculate BMI'),
                          ),

                          const SizedBox(height: 14),

                          if (_bmi != null)
                            Column(
                              children: [
                                Text(
                                  'BMI: ${_bmi!.toStringAsFixed(1)}',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _status,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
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
