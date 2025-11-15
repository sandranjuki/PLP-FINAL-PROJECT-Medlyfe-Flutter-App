MedLyfe

MedLyfe is a modern, Flutter-based mobile and desktop application designed to help users track medications, monitor BMI, and follow clinical nutrition guidance. The app combines health tracking, reminders, and educational guidance in a clean, user-friendly interface.

Pitch Deck Link https://www.canva.com/design/DAG4yT8ChRY/izftsB9e0n_87H5Koy4R3A/edit?utm_content=DAG4yT8ChRY&utm_campaign=designshare&utm_medium=link2&utm_source=sharebutton

📌 Features
1.Medications Dashboard

Track all your medications for the day.

View progress via animated circular charts.

Quick toggle doses as taken/untaken.

Reset daily adherence.

Shows total medications and doses scheduled.

2.BMI Calculator

Input height and weight to calculate BMI.

Stores last entered height, weight, and BMI locally.

Provides interpretation: Underweight, Normal, Overweight, Obese.

Clean, high-contrast interface for legibility.

3.Nutrition Guidance

Clinical nutrition tips for general health.

Includes balanced diet recommendations, hydration, and pregnancy nutrition.

Readable cards with bullet points.

Sources: Kenya MOH guidance & KNH Nutrition Notes.

🎨 Design

Consistent use of Poppins font for readability.

Gradient backgrounds with high-contrast cards.

Responsive layout for wide screens and mobile.

Animated components using animate_do for smooth UI effects.

📦 Dependencies

Flutter SDK (>=3.0.0)

animate_do – for animation effects

shared_preferences – to store BMI data locally

Add these in pubspec.yaml:

dependencies:
  flutter:
    sdk: flutter
  animate_do: ^3.0.0
  shared_preferences: ^2.1.1

🚀 Installation & Running

Clone the repository:

git clone https://github.com/sandranjuki/PLP-FINAL-PROJECT-Medlyfe-Flutter-App.git
cd medlyfe

Get packages:

flutter pub get

Run the app:

For desktop:

flutter run -d windows

For web:

flutter run -d chrome

For mobile:

flutter run -d <device-id>

📂 Project Structure
lib/
 ├─ main.dart                  # App entry point
 ├─ pages/
 │   ├─ my_medications_dashboard.dart
 │   ├─ bmi_calculator_page.dart
 │   └─ nutrition_page.dart
 ├─ widgets/                   # Custom reusable widgets (optional)
assets/
 ├─ images/                     # Logo and image assets
 |-- Fonts

✅ Usage Tips

Medications Dashboard: Tap on a medication to mark doses. Use the "Mark Next" button to quickly update your adherence.

BMI Calculator: Enter height in cm and weight in kg. Results persist for your next visit.

Nutrition Page: Scroll through categories for tips; each card is easy to read with high contrast.

🔗 Future Enhancements

Notifications for medication reminders.

Track BMI trends over time with charts.

Expandable nutrition tips with images.

Dark mode support.

AI Chatbox

Multi-language support.

📜 License

This project is open-source under the MIT License.