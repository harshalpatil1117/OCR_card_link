# 📇 OCR Card Link App

A Flutter application that allows users to scan business cards using OCR (Optical Character Recognition) and store the extracted contact information in **Firebase Realtime Database** for easy access and management.

---

## ✨ Features
- 📸 **OCR-based Scanning** – Extracts text from business cards using Google ML Kit.
- ☁️ **Firebase Integration** – Stores scanned contact details in Firebase Realtime Database.
- 📂 **Contact List** – Displays all saved contacts from the database.
- 🔍 **Detailed View** – Tap on a contact to view full details.
- 🌐 **Connectivity Check** – Ensures internet availability before fetching data.

---

## 🛠️ Tech Stack
- **Framework:** Flutter
- **State Management:** Riverpod
- **Backend:** Firebase Realtime Database
- **OCR Engine:** Google ML Kit (Text Recognition)
- **Language:** Dart

---

## 📦 Installation

### 1️⃣ Clone the Repository
```bash
git clone https://github.com/harshalpatil1117/OCR_card_link.git
cd OCR_card_link

2️⃣ Install Dependencies
flutter pub get

3️⃣ Setup Firebase

Create a Firebase project at Firebase Console.

Enable Realtime Database and set up rules.

Download your google-services.json file and place it inside:

android/app/

4️⃣ Run the App
flutter run

📱 Download APK

You can download the latest release APK here:
👉 Download APK

🚀 Build Release APK

To generate a release APK:

flutter build apk --release


The APK will be available at:

build/app/outputs/flutter-apk/app-release.apk

📂 Project Structure
lib/
  ├── models/           # Data models (ContactModel, etc.)
  ├── services/         # Firebase services
  ├── providers/        # Riverpod providers
  ├── screens/          # UI Screens
  └── main.dart         # Entry point

🤝 Contributing

Pull requests are welcome!
If you find any bugs or have suggestions, feel free to open an issue.
