import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:animate_do/animate_do.dart';
import 'dart:convert';

class PatientsPersonalRecordsPage extends StatefulWidget {
  const PatientsPersonalRecordsPage({super.key});

  @override
  State<PatientsPersonalRecordsPage> createState() =>
      _PatientsPersonalRecordsPageState();
}

class _PatientsPersonalRecordsPageState
    extends State<PatientsPersonalRecordsPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _conditionController = TextEditingController();
  List<Map<String, String>> _records = [];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('patient_records');
    if (data != null) {
      setState(() {
        _records = List<Map<String, String>>.from(jsonDecode(data));
      });
    }
  }

  Future<void> _saveRecords() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('patient_records', jsonEncode(_records));
  }

  void _addRecord() {
    if (_formKey.currentState!.validate()) {
      final record = {
        "name": _nameController.text,
        "age": _ageController.text,
        "condition": _conditionController.text,
      };
      setState(() {
        _records.add(record);
      });
      _saveRecords();
      _nameController.clear();
      _ageController.clear();
      _conditionController.clear();
    }
  }

  void _deleteRecord(int index) {
    setState(() {
      _records.removeAt(index);
    });
    _saveRecords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Patients / Personal Records"),
        backgroundColor: Colors.teal.shade600,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 11, 12),
              Color.fromARGB(255, 0, 13, 22),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                FadeInDown(
                  duration: const Duration(milliseconds: 800),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _nameController,
                          label: "Full Name",
                          icon: Icons.person_outline,
                        ),
                        _buildTextField(
                          controller: _ageController,
                          label: "Age",
                          icon: Icons.calendar_today_outlined,
                          inputType: TextInputType.number,
                        ),
                        _buildTextField(
                          controller: _conditionController,
                          label: "Condition / Diagnosis",
                          icon: Icons.medical_services_outlined,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text("Add Record"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade600,
                            foregroundColor: const Color.fromARGB(
                              255,
                              24,
                              1,
                              1,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _addRecord,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: FadeInUp(
                    duration: const Duration(milliseconds: 900),
                    child: ListView.builder(
                      itemCount: _records.length,
                      itemBuilder: (context, index) {
                        final record = _records[index];
                        return Card(
                          color: Colors.white.withOpacity(0.9),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: const Icon(
                              Icons.person,
                              color: Colors.teal,
                            ),
                            title: Text(
                              record["name"] ?? "",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                fontFamily: 'Poppins',
                              ),
                            ),
                            subtitle: Text(
                              "Age: ${record["age"]} | Condition: ${record["condition"]}",
                              style: const TextStyle(fontFamily: 'Poppins'),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () => _deleteRecord(index),
                            ),
                          ),
                        );
                      },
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType inputType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        keyboardType: inputType,
        validator: (value) =>
            value == null || value.isEmpty ? 'Enter $label' : null,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.teal),
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        style: const TextStyle(fontFamily: 'Poppins'),
      ),
    );
  }
}
