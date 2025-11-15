import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'patients_personal_records.dart';
import 'bmi_calculator.dart';
import 'calendar_page.dart';
import 'pregnancy_tracker.dart';
import 'prescription_reminder.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF90CAF9), Color(0xFFA5D6A7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // LOGO + APP NAME
                    FadeInDown(
                      duration: const Duration(milliseconds: 900),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/logo.png',
                            height: isWide ? 140 : 100,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            "MedLyfe",
                            style: TextStyle(
                              fontSize: isWide ? 42 : 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade900,
                              fontFamily: 'Poppins',
                            ),
                          ),
                          Text(
                            "Your Digital Health Companion",
                            style: TextStyle(
                              fontSize: isWide ? 20 : 16,
                              fontStyle: FontStyle.italic,
                              color: Colors.blueGrey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),

                    // ABOUT CARD
                    FadeInUp(
                      duration: const Duration(milliseconds: 1000),
                      child: Card(
                        color: Colors.white.withOpacity(0.9),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 6,
                        child: Padding(
                          padding: EdgeInsets.all(isWide ? 28 : 18),
                          child: Text(
                            "MedLyfe is your modern mobile health companion. It helps users monitor, manage, and understand their personal health journey — all in one place.",
                            style: TextStyle(
                              fontSize: isWide ? 18 : 15,
                              color: Colors.grey.shade800,
                              height: 1.6,
                              fontFamily: 'Poppins',
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // CORE FEATURES TITLE
                    FadeInRight(
                      duration: const Duration(milliseconds: 1100),
                      child: Text(
                        "✨ Core Features",
                        style: TextStyle(
                          fontSize: isWide ? 24 : 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // FEATURES GRID / LIST
                    isWide
                        ? Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 15,
                            runSpacing: 15,
                            children: [
                              _buildFeatureCard(
                                context,
                                Icons.alarm,
                                "Prescription Reminders",
                                "Stay consistent with your medications.",
                                const PrescriptionReminderPage(),
                              ),
                              _buildFeatureCard(
                                context,
                                Icons.calculate_outlined,
                                "BMI Calculator",
                                "Monitor your body wellness levels.",
                                const BMICalculatorPage(),
                              ),
                              _buildFeatureCard(
                                context,
                                Icons.calendar_month,
                                "Health Calendar",
                                "Organize appointments and schedules.",
                                const CalendarPage(),
                              ),
                              _buildFeatureCard(
                                context,
                                Icons.pregnant_woman,
                                "Pregnancy Tracker",
                                "Follow weekly pregnancy milestones.",
                                const PregnancyTrackerPage(),
                              ),
                              _buildFeatureCard(
                                context,
                                Icons.people_outline,
                                "Patients Records",
                                "Store and update health records securely.",
                                const PatientsPersonalRecordsPage(),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              _buildFeature(
                                context,
                                Icons.alarm,
                                "Prescription Reminders",
                                "Stay consistent with your medications.",
                                const PrescriptionReminderPage(),
                              ),
                              _buildFeature(
                                context,
                                Icons.calculate_outlined,
                                "BMI Calculator",
                                "Monitor your body wellness levels.",
                                const BMICalculatorPage(),
                              ),
                              _buildFeature(
                                context,
                                Icons.calendar_month,
                                "Health Calendar",
                                "Organize appointments and schedules.",
                                const CalendarPage(),
                              ),
                              _buildFeature(
                                context,
                                Icons.pregnant_woman,
                                "Pregnancy Tracker",
                                "Follow weekly pregnancy milestones.",
                                const PregnancyTrackerPage(),
                              ),
                              _buildFeature(
                                context,
                                Icons.people_outline,
                                "Patients Records",
                                "Store and update health records securely.",
                                const PatientsPersonalRecordsPage(),
                              ),
                            ],
                          ),

                    const SizedBox(height: 35),

                    // CONTACT BUTTON
                    FadeInUp(
                      duration: const Duration(milliseconds: 1200),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue.shade800,
                          padding: EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: isWide ? 40 : 28,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () => _showContactDialog(context),
                        icon: const Icon(
                          Icons.mail_outline,
                          color: Colors.white,
                        ),
                        label: const Text(
                          "Contact Us",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // VERSION INFO
                    FadeInUp(
                      duration: const Duration(milliseconds: 1300),
                      child: Column(
                        children: [
                          Text(
                            "Version 2.0.0",
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "© 2025 MedLyfe | All Rights Reserved",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blueGrey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeature(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Widget page,
  ) {
    return FadeInUp(
      duration: const Duration(milliseconds: 900),
      child: Card(
        color: Colors.white.withOpacity(0.95),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: const EdgeInsets.symmetric(vertical: 6),
        elevation: 4,
        child: ListTile(
          leading: Icon(icon, color: Colors.blue.shade700, size: 28),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
              fontSize: 16,
              fontFamily: 'Poppins',
            ),
          ),
          subtitle: Text(subtitle, style: const TextStyle(fontSize: 14)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 18),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => page),
      ),
      child: Container(
        width: 260,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.blue.shade700, size: 38),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade800,
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Contact Us",
          style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.email_outlined, color: Colors.blue),
              title: const Text(
                "Email",
                style: TextStyle(fontFamily: 'Poppins'),
              ),
              subtitle: const Text("swambuinjuki@gmail.com"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.web_outlined, color: Colors.green),
              title: const Text(
                "Website",
                style: TextStyle(fontFamily: 'Poppins'),
              ),
              subtitle: const Text("www.medlyfe.com"),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.phone_outlined, color: Colors.orange),
              title: const Text(
                "Phone",
                style: TextStyle(fontFamily: 'Poppins'),
              ),
              subtitle: const Text("+254 706 421 585"),
              onTap: () {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Close",
              style: TextStyle(color: Colors.blue, fontFamily: 'Poppins'),
            ),
          ),
        ],
      ),
    );
  }
}
