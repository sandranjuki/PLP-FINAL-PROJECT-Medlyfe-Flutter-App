import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class PregnancyInfoPage extends StatelessWidget {
  const PregnancyInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final trimesters = [
      {
        "title": "First Trimester (Weeks 1–12)",
        "info":
            "🩷 **Overview:** Major organ formation begins — the heart starts beating by week 6. "
            "The baby grows from a cluster of cells into a recognizable embryo.\n\n"
            "🤰 **Mother’s Changes:** Fatigue, nausea, breast tenderness, mood swings, frequent urination.\n\n"
            "🍎 **Nutrition:** Take folic acid (400 mcg daily), iron, and eat foods rich in protein, fruits, and leafy greens.\n\n"
            "🩺 **Clinical Notes:** Schedule your **first antenatal visit** by week 8. Get baseline tests — Hb, blood group, HIV, urine, and blood pressure.\n\n"
            "⚠️ **Watch Out For:** Severe vomiting, bleeding, or abdominal pain — these need urgent medical review.",
      },
      {
        "title": "Second Trimester (Weeks 13–27)",
        "info":
            "💚 **Overview:** The ‘honeymoon phase’ of pregnancy — energy returns and the bump becomes visible. The baby starts moving around week 18–20.\n\n"
            "🤰 **Mother’s Changes:** Reduced nausea, increased appetite, mild backache, skin changes, and leg cramps.\n\n"
            "🧬 **Baby’s Development:** Organs mature, fingerprints form, and the baby can hear your voice!\n\n"
            "🩺 **Tests & Care:** Hb recheck, anomaly ultrasound (week 20), and urinalysis for sugar/protein. Continue iron and folate supplements.\n\n"
            "🍽️ **Nutrition Tips:** Add calcium and vitamin D sources — milk, sardines, eggs, or fortified cereals.\n\n"
            "⚠️ **Watch Out For:** Headache, blurred vision, or swelling — signs of preeclampsia.",
      },
      {
        "title": "Third Trimester (Weeks 28–40)",
        "info":
            "💙 **Overview:** The baby gains most of its weight; lungs mature by week 36. Prepare emotionally and physically for delivery.\n\n"
            "🤰 **Mother’s Changes:** Back pain, breathlessness, ankle swelling, Braxton Hicks contractions, and difficulty sleeping.\n\n"
            "🧸 **Baby’s Development:** Rapid brain growth, fat accumulation, and positioning for birth.\n\n"
            "🩺 **Tests & Care:** Regular ANC visits every 2 weeks, Hb check, urine test, blood pressure monitoring, and tetanus booster.\n\n"
            "🧘 **Preparation:** Pack your hospital bag, discuss birth plan, and learn breathing techniques.\n\n"
            "⚠️ **Danger Signs:** Reduced fetal movement, vaginal bleeding, severe headaches, leaking fluid — seek care immediately.",
      },
    ];

    final extraInfo = [
      {
        "title": "Antenatal Care (ANC)",
        "icon": Icons.local_hospital,
        "details":
            "Regular ANC visits help track fetal growth, detect complications early, and provide essential supplements. Minimum of 4 visits — ideally 8 (as per WHO).",
      },
      {
        "title": "Nutrition & Supplements",
        "icon": Icons.restaurant_rounded,
        "details":
            "Eat balanced meals — include fruits, vegetables, proteins, and whole grains. Stay hydrated. Take prescribed iron, folate, and calcium supplements daily.",
      },
      {
        "title": "Exercise & Rest",
        "icon": Icons.self_improvement,
        "details":
            "Engage in light activities like walking, stretching, or prenatal yoga. Avoid strenuous exercise. Rest well and sleep on your left side to improve blood flow.",
      },
      {
        "title": "Emotional Wellbeing",
        "icon": Icons.favorite_rounded,
        "details":
            "Mood changes are normal. Talk to your partner, family, or counselor. Practice relaxation, prayer, or journaling to stay emotionally grounded.",
      },
      {
        "title": "Warning Signs to Watch",
        "icon": Icons.warning_amber_rounded,
        "details":
            "⚠️ Seek urgent care if you experience bleeding, severe headache, blurred vision, high fever, abdominal pain, swelling, or decreased fetal movement.",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pregnancy Information",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            fontFamily: 'Poppins',
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink.shade400,
        elevation: 4,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF0F5), Color(0xFFE8F5E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            FadeInDown(
              duration: const Duration(milliseconds: 900),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [Colors.pink.shade300, Colors.pink.shade200],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade100,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "🌸 Pregnancy Overview",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Pregnancy lasts about 40 weeks and is divided into three trimesters. Each stage brings unique changes for the mother and baby. "
                      "Proper nutrition, rest, emotional support, and regular ANC visits are key to a healthy pregnancy.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        height: 1.5,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...trimesters.map(
              (trimester) => FadeInUp(
                duration: const Duration(milliseconds: 800),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  color: Colors.white.withOpacity(0.95),
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          trimester["title"]!,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink.shade800,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          trimester["info"]!,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade800,
                            height: 1.5,
                            fontFamily: 'Poppins',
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
              duration: const Duration(milliseconds: 900),
              child: const Divider(thickness: 1.5),
            ),
            const SizedBox(height: 10),
            ...extraInfo.map(
              (item) => FadeInRight(
                duration: const Duration(milliseconds: 700),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  color: Colors.white,
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.pink.shade100,
                      child: Icon(
                        item["icon"] as IconData,
                        color: Colors.pink.shade600,
                      ),
                    ),
                    title: Text(
                      item["title"].toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.pink.shade700,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    subtitle: Text(
                      item["details"].toString(),
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.4,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            FadeInUp(
              duration: const Duration(milliseconds: 1000),
              child: Center(
                child: Text(
                  "👶 Every pregnancy is unique — cherish the journey 💕",
                  style: TextStyle(
                    color: Colors.pink.shade800,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    fontFamily: 'Poppins',
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
