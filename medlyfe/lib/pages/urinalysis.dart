import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class UrinalysisPage extends StatelessWidget {
  const UrinalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool wide = MediaQuery.of(context).size.width > 700;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 34),
            const SizedBox(width: 8),
            const Text('Urinalysis & Dipstick'),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: wide ? 80 : 12,
              vertical: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInDown(
                  child: Center(
                    child: Text(
                      'Urinalysis — Quick Clinical Reference',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: wide ? 22 : 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade900,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                /// SECTION 1: GENERAL NOTES
                FadeInLeft(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Purpose of Urinalysis',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Urinalysis provides vital clues to renal and systemic diseases. '
                            'It involves three key components: macroscopic (appearance), '
                            'chemical (dipstick), and microscopic examination.',
                            style: TextStyle(fontFamily: 'Poppins'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// SECTION 2: MACROSCOPIC
                FadeInUp(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Macroscopic (Physical Examination)',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '• Colour: Normally pale yellow to amber (urochrome).',
                          ),
                          Text(
                            '   - Dark yellow: concentrated urine or bilirubin.',
                          ),
                          Text(
                            '   - Red/pink: haematuria, beetroot, or rifampicin.',
                          ),
                          Text(
                            '   - Brown/black: myoglobin, melanin, or oxidized blood.',
                          ),
                          Text(
                            '• Clarity: Clear is normal; turbidity may suggest infection, crystals, or pus.',
                          ),
                          Text(
                            '• Odour: Strong/foul in infection, fruity in ketonuria.',
                          ),
                          Text(
                            '• Specific gravity: Reflects urine concentration (normal: 1.005–1.030).',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// SECTION 3: DIPSTICK
                FadeInUp(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Dipstick Interpretation',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '• pH: Normal 4.5–8.0; alkaline suggests UTI or vegetarian diet.',
                          ),
                          Text(
                            '• Leukocyte esterase: Indicates presence of WBCs (pyuria).',
                          ),
                          Text(
                            '• Nitrites: Suggests gram-negative bacteriuria (E. coli, Klebsiella).',
                          ),
                          Text(
                            '• Protein: Persistent proteinuria requires quantification (ACR or 24-hour collection).',
                          ),
                          Text(
                            '• Glucose: Seen in diabetes mellitus, stress, pregnancy.',
                          ),
                          Text(
                            '• Ketones: Found in starvation, DKA, vomiting, low-carb diet.',
                          ),
                          Text(
                            '• Blood: Haematuria, haemoglobinuria, or myoglobinuria — confirm by microscopy.',
                          ),
                          Text(
                            '• Bilirubin & Urobilinogen: Suggest hepatic or biliary disease.',
                          ),
                          Text(
                            '• Specific Gravity: Reflects concentrating ability; low in renal failure.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// SECTION 4: MICROSCOPY
                FadeInUp(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Microscopy & Sediment Examination',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('• Cells:'),
                          Text(
                            '   - RBCs: Haematuria (glomerular vs. non-glomerular).',
                          ),
                          Text(
                            '   - WBCs: Pyuria (infection or inflammation).',
                          ),
                          Text(
                            '   - Epithelial cells: Few are normal; many indicate contamination or tubular damage.',
                          ),
                          Text('• Casts:'),
                          Text('   - Hyaline: Normal or dehydration.'),
                          Text('   - Red cell casts: Glomerulonephritis.'),
                          Text(
                            '   - White cell casts: Pyelonephritis, interstitial nephritis.',
                          ),
                          Text('   - Granular/Waxy: Chronic renal disease.'),
                          Text('• Crystals:'),
                          Text(
                            '   - Calcium oxalate: Normal or ethylene glycol poisoning.',
                          ),
                          Text('   - Uric acid: Gout or tumour lysis.'),
                          Text(
                            '   - Triple phosphate: Alkaline urine, infection.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// SECTION 5: CULTURE
                FadeInUp(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Urine Culture & Sensitivity',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '- Indicated in suspected urinary tract infection (UTI).',
                          ),
                          Text(
                            '- Positive culture: ≥10⁵ CFU/mL (midstream specimen) with symptoms.',
                          ),
                          Text(
                            '- Always correlate with dipstick, microscopy, and clinical findings.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                /// SECTION 6: CLINICAL CORRELATION
                FadeInUp(
                  child: Card(
                    color: Colors.white.withOpacity(0.95),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Clinical Correlation & Key Pearls',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '• Always interpret results in clinical context — asymptomatic bacteriuria may not need antibiotics.',
                          ),
                          Text(
                            '• Repeat abnormal dipstick results to confirm persistence (e.g., protein, blood).',
                          ),
                          Text(
                            '• Early morning midstream urine (MSU) is ideal for microscopy and culture.',
                          ),
                          Text(
                            '• Contamination may cause false positives for WBCs or bacteria.',
                          ),
                          Text(
                            '• In pregnancy, screen for protein and glucose routinely.',
                          ),
                          Text(
                            '• Persistent haematuria or proteinuria warrants nephrology review.',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                FadeInUp(
                  child: Center(
                    child: Text(
                      '© 2025 MedLyfe | Urinalysis Reference Guide',
                      style: TextStyle(
                        color: Colors.blueGrey.shade700,
                        fontSize: 13,
                        fontFamily: 'Poppins',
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
