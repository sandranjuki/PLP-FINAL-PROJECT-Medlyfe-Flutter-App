import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class MyMedicationsDashboard extends StatefulWidget {
  const MyMedicationsDashboard({super.key});

  @override
  State<MyMedicationsDashboard> createState() => _MyMedicationsDashboardState();
}

class _MyMedicationsDashboardState extends State<MyMedicationsDashboard> {
  // Example medication list; replace with your real data source later.
  final List<Map<String, dynamic>> medications = [
    {
      "id": 1,
      "name": "Amoxicillin 500mg",
      "dose": "1 capsule every 8 hours",
      "times": ["08:00", "16:00", "00:00"],
      "takenForToday": 0, // how many doses taken today for this med
      "totalToday": 3,
    },
    {
      "id": 2,
      "name": "Paracetamol 1g",
      "dose": "1 tablet every 6 hours",
      "times": ["06:00", "12:00", "18:00", "00:00"],
      "takenForToday": 1,
      "totalToday": 4,
    },
    {
      "id": 3,
      "name": "Ferrous Sulphate",
      "dose": "1 tablet daily after breakfast",
      "times": ["09:00"],
      "takenForToday": 1,
      "totalToday": 1,
    },
  ];

  // compute progress as ratio of all taken doses / all scheduled doses for today
  double get progress {
    final totalScheduled = medications.fold<int>(
      0,
      (prev, med) => prev + (med['totalToday'] as int),
    );
    if (totalScheduled == 0) return 0.0;
    final totalTaken = medications.fold<int>(
      0,
      (prev, med) => prev + (med['takenForToday'] as int),
    );
    return totalTaken / totalScheduled;
  }

  void _toggleDose(int medIndex, int timeIndex) {
    // A simple toggle that marks one scheduled dose as taken/untaken.
    // For demo purposes we flip the number taken by +1 or -1 depending on state.
    // In a real app you would record per-time states, timestamps, and persist them.
    setState(() {
      final med = medications[medIndex];
      // If the med already has all doses marked taken, unmark one; otherwise mark one as taken.
      if ((med['takenForToday'] as int) >= (med['totalToday'] as int)) {
        med['takenForToday'] = (med['takenForToday'] as int) - 1;
        if (med['takenForToday'] as int < 0) med['takenForToday'] = 0;
      } else {
        med['takenForToday'] = (med['takenForToday'] as int) + 1;
      }
    });
  }

  void _resetDay() {
    setState(() {
      for (var med in medications) {
        med['takenForToday'] = 0;
      }
    });
  }

  void _markNextUntakenDose() {
    // Find the first medication with untaken doses and mark one dose as taken.
    for (var med in medications) {
      final taken = med['takenForToday'] as int;
      final total = med['totalToday'] as int;
      if (taken < total) {
        setState(() {
          med['takenForToday'] = taken + 1;
        });
        return;
      }
    }
    // If all are taken, optionally reset or show a message. For now we'll do nothing.
  }

  Widget _smallStat(IconData icon, String value, String label) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 18, color: Colors.teal.shade700),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final takenCount = medications.fold<int>(
      0,
      (prev, med) => prev + (med['takenForToday'] as int),
    );
    final scheduledCount = medications.fold<int>(
      0,
      (prev, med) => prev + (med['totalToday'] as int),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Medications Dashboard',
          style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal.shade700,
        actions: [
          IconButton(
            tooltip: 'Reset today',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _resetDay,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8F6F3), Color(0xFFFFFFFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Top summary + animated circular progress
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 18.0,
                      horizontal: 16.0,
                    ),
                    child: Row(
                      children: [
                        // Animated circular progress using TweenAnimationBuilder
                        TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0.0, end: progress),
                          duration: const Duration(milliseconds: 700),
                          builder: (context, value, child) {
                            return SizedBox(
                              width: 96,
                              height: 96,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 10,
                                    valueColor: AlwaysStoppedAnimation(
                                      Colors.teal.shade700,
                                    ),
                                    backgroundColor: Colors.teal.shade100,
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '${(value * 100).toStringAsFixed(0)}%',
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      const Text(
                                        'Today',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 16),
                        // Stats column
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today: $takenCount of $scheduledCount doses',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.teal.shade900,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Adherence: ${(progress * 100).toStringAsFixed(0)}%',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  _smallStat(
                                    Icons.medication_liquid_outlined,
                                    '${medications.length}',
                                    'Medications',
                                  ),
                                  const SizedBox(width: 12),
                                  _smallStat(
                                    Icons.schedule,
                                    '$scheduledCount',
                                    'Doses',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Quick action
                        ElevatedButton.icon(
                          onPressed: () {
                            // quick mark next untaken dose as taken
                            _markNextUntakenDose();
                          },
                          icon: const Icon(Icons.check),
                          label: const Text('Mark next'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade700,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                // Medication list header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Medications',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.teal.shade900,
                      ),
                    ),
                    Text(
                      'Tap a med to toggle a dose taken',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Expanded list
                Expanded(
                  child: ListView.separated(
                    itemCount: medications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final med = medications[index];
                      final int taken = med['takenForToday'] as int;
                      final int total = med['totalToday'] as int;

                      return FadeIn(
                        duration: Duration(milliseconds: 200 + index * 50),
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () {
                              // Toggle a dose for this medication on tap
                              _toggleDose(index, 0);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12.0,
                                horizontal: 12.0,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Icon + progress badge
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: Colors.teal.shade50,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: Icon(
                                        Icons.medication_outlined,
                                        color: Colors.teal.shade700,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Details
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                med['name'] as String,
                                                style: const TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontWeight: FontWeight.w700,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  '$taken / $total',
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    fontSize: 12,
                                                    color: Colors.teal.shade700,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  med['dose'] as String,
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    fontSize: 11,
                                                    color: const Color.fromARGB(
                                                      255,
                                                      20,
                                                      20,
                                                      20,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        // Times as chips
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 6,
                                          children: (med['times'] as List<String>)
                                              .asMap()
                                              .entries
                                              .map((entry) {
                                                final tIndex = entry.key;
                                                final tVal = entry.value;
                                                // Simple visual: if med has any taken counts,
                                                // highlight the first N chips as taken (demo).
                                                final isTaken =
                                                    tIndex <
                                                    (med['takenForToday']
                                                        as int);
                                                return GestureDetector(
                                                  onTap: () {
                                                    // For simplicity, toggles a dose on med tap
                                                    _toggleDose(index, tIndex);
                                                  },
                                                  child: Chip(
                                                    label: Text(tVal),
                                                    backgroundColor: isTaken
                                                        ? Colors.teal.shade200
                                                        : Colors.grey.shade200,
                                                  ),
                                                );
                                              })
                                              .toList(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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
