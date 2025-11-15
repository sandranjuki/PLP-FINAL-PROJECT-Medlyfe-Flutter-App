import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:animate_do/animate_do.dart';

class PregnancyTrackerPage extends StatefulWidget {
  const PregnancyTrackerPage({super.key});

  @override
  State<PregnancyTrackerPage> createState() => _PregnancyTrackerPageState();
}

class _PregnancyTrackerPageState extends State<PregnancyTrackerPage> {
  DateTime? _lmp;
  int? _weeks;
  String? _dueDate;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLmp = prefs.getString('lmp');
    if (savedLmp != null) {
      setState(() {
        _lmp = DateTime.parse(savedLmp);
        _weeks = DateTime.now().difference(_lmp!).inDays ~/ 7;
        _dueDate = _lmp!
            .add(const Duration(days: 280))
            .toLocal()
            .toString()
            .split(' ')[0];
      });
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    if (_lmp != null) {
      await prefs.setString('lmp', _lmp!.toIso8601String());
    }
  }

  Future<void> _pickLMPDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _lmp ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _lmp = picked;
        _weeks = DateTime.now().difference(picked).inDays ~/ 7;
        _dueDate = picked
            .add(const Duration(days: 280))
            .toLocal()
            .toString()
            .split(' ')[0];
      });
      _save();
    }
  }

  @override
  Widget build(BuildContext context) {
    const fontFamily = 'Poppins'; // Using your local Poppins font

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF64B5F6), Color(0xFFB2EBF2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                FadeInDown(
                  duration: const Duration(milliseconds: 900),
                  child: Column(
                    children: [
                      Image.asset('assets/images/logo.png', height: 100),
                      const SizedBox(height: 10),
                      Text(
                        "Pregnancy Tracker",
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "Monitor your pregnancy progress week by week 🩷",
                        style: TextStyle(
                          fontFamily: fontFamily,
                          color: Colors.blueGrey.shade700,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                FadeInUp(
                  duration: const Duration(milliseconds: 1000),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 6,
                    color: Colors.white.withOpacity(0.95),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            _lmp == null
                                ? "No LMP date selected"
                                : "Last Menstrual Period (LMP): ${_lmp!.toLocal().toString().split(' ')[0]}",
                            style: const TextStyle(
                              fontFamily: fontFamily,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal.shade400,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.calendar_today),
                            label: const Text("Select LMP Date"),
                            onPressed: _pickLMPDate,
                          ),
                          const SizedBox(height: 25),
                          if (_weeks != null && _dueDate != null)
                            Column(
                              children: [
                                Text(
                                  "🩵 Current Week: $_weeks weeks",
                                  style: TextStyle(
                                    fontFamily: fontFamily,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade900,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Expected Due Date: $_dueDate",
                                  style: TextStyle(
                                    fontFamily: fontFamily,
                                    fontSize: 16,
                                    color: Colors.teal.shade700,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                FadeInRight(
                  duration: const Duration(milliseconds: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "🍼 Pregnancy Milestones",
                        style: TextStyle(
                          fontFamily: fontFamily,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _buildMilestoneCard(
                        "First Trimester (0–13 weeks)",
                        "Baby’s organs start forming. Focus on folic acid, iron, and rest.",
                        Colors.pink.shade100,
                      ),
                      _buildMilestoneCard(
                        "Second Trimester (14–26 weeks)",
                        "You’ll start feeling movements. Eat protein-rich foods and stay hydrated.",
                        Colors.green.shade100,
                      ),
                      _buildMilestoneCard(
                        "Third Trimester (27–40 weeks)",
                        "Baby gains weight and prepares for birth. Rest often and monitor movements.",
                        Colors.orange.shade100,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                FadeInUp(
                  duration: const Duration(milliseconds: 1200),
                  child: Text(
                    "🩷 Data is automatically saved.\nYou can close and reopen anytime!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: fontFamily,
                      color: Colors.blueGrey.shade700,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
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

  Widget _buildMilestoneCard(String title, String subtitle, Color color) {
    const fontFamily = 'Poppins';
    return Card(
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.favorite, color: Colors.redAccent),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: fontFamily,
            fontWeight: FontWeight.bold,
            color: Colors.blue.shade900,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontFamily: fontFamily, fontSize: 14),
        ),
      ),
    );
  }
}
