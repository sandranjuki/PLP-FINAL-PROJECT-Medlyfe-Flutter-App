import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'bmi_calculator.dart';
import 'pregnancy_tracker.dart';
import 'prescription_reminder.dart';
import 'my_medications_dashboard.dart';
import 'calendar_page.dart';
import 'about.dart';
import 'patients_personal_records.dart';
import 'nutrition.dart';
import 'know_more.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late String greeting;
  late String emoji;
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const _HomeDashboardBody(),
    const CalendarPage(),
    const PatientsPersonalRecordsPage(),
    const NutritionPage(),
    const AboutPage(),
    const KnowMorePage(),
  ];

  @override
  void initState() {
    super.initState();
    _setGreeting();
  }

  void _setGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      greeting = 'Good Morning, Sandra';
      emoji = '☀️';
    } else if (hour < 17) {
      greeting = 'Good Afternoon, Sandra';
      emoji = '🌼';
    } else if (hour < 21) {
      greeting = 'Good Evening, Sandra';
      emoji = '🌙';
    } else {
      greeting = 'Good Night, Sandra';
      emoji = '🌃';
    }
  }

  void _onTap(int idx) => setState(() => _selectedIndex = idx);

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 36),
            const SizedBox(width: 10),
            const Text(
              'MedLyfe Dashboard',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF2E9CCA), Color(0xFF81C784)],
            ),
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0D47A1),
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Patients'),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Nutrition',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'About',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Know More'),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Image.asset('assets/images/logo.png', height: 48),
                    const SizedBox(width: 10),
                    const Text(
                      'MedLyfe',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Settings'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Help'),
                onTap: () => Navigator.pop(context),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'v2.0.0 — MedLyfe',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeDashboardBody extends StatelessWidget {
  const _HomeDashboardBody();

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    final buttonWidth = wide ? 260.0 : double.infinity;

    Widget btn(
      BuildContext ctx,
      IconData icon,
      String label,
      Widget page,
      Color color,
    ) {
      return FadeInUp(
        duration: const Duration(milliseconds: 600),
        child: ElevatedButton.icon(
          icon: Icon(icon, size: 26),
          label: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              label,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 16),
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            minimumSize: Size(buttonWidth, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 4,
          ),
          onPressed: () =>
              Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
        ),
      );
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FadeInDown(
                child: Image.asset(
                  'assets/images/logo.png',
                  height: wide ? 140 : 100,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Live Well. Stay Healthy.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: wide ? 20 : 16,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 26),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  btn(
                    context,
                    Icons.calculate,
                    'BMI Calculator',
                    const BMICalculatorPage(),
                    Colors.blue.shade400,
                  ),
                  btn(
                    context,
                    Icons.pregnant_woman,
                    'Pregnancy Tracker',
                    const PregnancyTrackerPage(),
                    Colors.pink.shade300,
                  ),
                  btn(
                    context,
                    Icons.medication,
                    'Prescription Reminder',
                    const PrescriptionReminderPage(),
                    Colors.teal.shade400,
                  ),
                  btn(
                    context,
                    Icons.list_alt,
                    'Medications Dashboard',
                    const MyMedicationsDashboard(),
                    Colors.indigo.shade400,
                  ),
                  btn(
                    context,
                    Icons.calendar_month,
                    'Calendar',
                    const CalendarPage(),
                    Colors.orange.shade300,
                  ),
                  btn(
                    context,
                    Icons.info_outline,
                    'About MedLyfe',
                    const AboutPage(),
                    Colors.purple.shade300,
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
