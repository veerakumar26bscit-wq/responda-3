# Responda

**App Name:** Responda  
**Package / App ID:** `com.responda.legalawarness`  
**Platform:** Flutter (Android)

---

## Problem Statement

Legal information about road accident response in India is often presented in dense, formal statutory language. In high-stress moments, witnesses, drivers, and victims struggle to quickly understand their immediate duties, legal protections (such as Good Samaritan rights), insurance claims, and official reporting requirements.

## Solution

**Responda** delivers concise, plain-language legal awareness and topic-specific accident response references in a clean, offline-first mobile app. Users can read official Indian accident-related laws, follow a step-by-step witness checklist, dial emergency helplines directly, test their knowledge with an interactive quiz, and track their learning progress locally.

---

## Key Features

- **Modern Splash Screen & Branding** — Animated launch screen featuring the custom `RespondaLogo`.
- **Responsive Home Dashboard** — Red, white, and blue Material 3 theme with adaptive 2/4-column quick topic cards.
- **Bottom Navigation** — Instant access to **Home**, **Guides**, **Quiz**, and **Profile**.
- **Indian Legal Awareness Modules** — Expandable cards with concise summaries, key points, and official citations:
  - Good Samaritan Protection (*MV Amendment Act, 2019 — Section 134A*)
  - Duty to Stop & Report (*MV Act, 1988 — Section 134*)
  - Third-Party Insurance & MACT Claims (*MV Act, 1988 — Sections 146, 165 & 166*)
  - Hit-and-Run Compensation (*MV Act, 1988 — Section 161 & 2022 Scheme*)
  - Rash or Negligent Driving (*Bharatiya Nyaya Sanhita, 2023 — Sections 281, 125 & 106*)
- **Step-by-Step Witness Response Guide** — Interactive 6-step checklist with progress tracking and reset.
- **Emergency Contacts (Click-to-Call)** — Quick dialer access for `112` (National Emergency), `108` (Ambulance), `100` (Police), `1073` (Road Accident Helpline), `101` (Fire & Rescue), and `1091` (Women Helpline) via Android `Intent.ACTION_DIAL`, with clipboard fallback.
- **Interactive Legal Awareness Quiz** — 5 multiple-choice questions with live scoring, progress bar, answer review, correct answers, and explanations.
- **Learning Progress Tracker & Bookmarks** — Mark legal guides as completed, bookmark important guides, and filter by **All / Bookmarked**.
- **Bilingual Support (English & தமிழ்)** — Toggle between English and Tamil from the Profile screen.
- **Editable User Profile** — Update and validate display name with loading indicator and error handling.
- **Light, Dark & Auto Modes** — System-aware and manually selectable appearance settings.
- **Offline-First SQLite Storage** — All guides and emergency numbers are bundled offline; profile settings, bookmarks, completed topics, and quiz scores are persisted locally using SQLite (`sqflite`).
- **Legal Disclaimer & Official Sources** — Clear disclaimer citing `indiacode.nic.in` and `morth.nic.in`.

---

## End Users

- **Bystanders / Witnesses** who want to help accident victims safely while knowing their Good Samaritan rights.
- **Drivers & Commuters** seeking quick awareness of legal reporting duties and insurance claim steps.
- **Students & General Citizens** learning Indian road safety and accident response laws.
- **Volunteers & First Responders** who benefit from an offline-ready quick-reference checklist.

---

## Technology Stack

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (Dart SDK `^3.14.3`) |
| UI Library | Material 3 (`material_ui: ^1.14.0`) |
| Local Database | SQLite (`sqflite: ^2.4.1`, `path: ^1.9.1`) |
| State Management | `ChangeNotifier` + `ListenableBuilder` (`ProgressService`) |
| Android Integration | Kotlin `MethodChannel` (`com.responda.legalawarness/dialer` → `ACTION_DIAL`) |
| Testing | `flutter_test` & `flutter analyze` |

---

## Technical Flow

```mermaid
flowchart TD
    A["App Start (main.dart)"] --> B["WidgetsFlutterBinding & ProgressService.load()"]
    B --> C["LocalDb (SQLite: responda.db)"]
    C --> D["RespondaApp (ThemeMode + ListenableBuilder)"]
    D --> E["SplashScreen (RespondaLogo)"]
    E --> F["Main Navigation Shell"]
    F --> G["Home Dashboard (dashboard_screen.dart)"]
    F --> H["Legal Guides (guide_screen.dart)"]
    F --> I["Quiz (quiz_screen.dart)"]
    F --> J["Profile (profile_screen.dart)"]
    H --> K["Witness Guide (witness_guide_screen.dart)"]
    H --> L["Emergency Contacts (emergency_contacts_screen.dart)"]
    L --> M["Android MethodChannel (ACTION_DIAL)"]
    H --> C
    I --> C
    J --> C
```

---

## Project Structure

```text
Source-Code/lib/
├── main.dart                         # Entry point & SQLite initialization
├── app.dart                          # MaterialApp, theme mode & bottom navigation
├── theme/
│   └── app_theme.dart                # Red, white & blue Material 3 light/dark themes
├── models/
│   └── legal_module.dart             # LegalModule data model
├── services/
│   ├── local_db.dart                 # SQLite database helper (responda.db)
│   └── progress_service.dart         # ChangeNotifier state & persistence
├── widgets/
│   └── responda_logo.dart            # Reusable RespondaLogo widget
└── screens/
    ├── splash_screen.dart            # Animated splash screen
    ├── dashboard_screen.dart         # Responsive home dashboard
    ├── guide_screen.dart             # Legal modules, bookmarks & Tamil/English labels
    ├── witness_guide_screen.dart     # Step-by-step witness checklist
    ├── emergency_contacts_screen.dart# Click-to-call Indian emergency numbers
    ├── quiz_screen.dart              # Interactive MCQ quiz & answer review
    └── profile_screen.dart           # Editable name, theme, language & progress tracker
```

---

## Repository Folder Structure

```text
.
├── README.md                         # Project documentation
├── Source-Code/                      # Flutter application source code
│   ├── android/                      # Android native config & MethodChannel dialer
│   ├── lib/                          # Dart source (screens, models, services, widgets)
│   ├── test/                         # Widget tests
│   └── pubspec.yaml                  # Flutter dependencies
├── apk/                              # Generated Android APK builds
├── assets/                           # App icons & screenshots
└── setup/                            # Environment setup scripts & agent wiring
```

---

## Installation Steps

1. **Prerequisites**
   - Flutter SDK (with Dart `^3.14.3`)
   - Android Studio / Android SDK (for Android emulator or device builds)
   - Git

2. **Clone the Repository**
   ```powershell
   git clone https://github.com/veerakumar26bscit-wq/responda-3.git
   cd responda-3/Source-Code
   ```

3. **Install Dependencies**
   ```powershell
   flutter pub get
   ```

4. **Verify & Run**
   ```powershell
   flutter analyze
   flutter test
   flutter run
   ```

---

## APK Build Instructions

Build a release APK from the `Source-Code/` directory:

```powershell
cd Source-Code
flutter build apk --release
```

The compiled APK will be generated at:

```text
Source-Code/build/app/outputs/flutter-apk/app-release.apk
```

For a smaller split APK per ABI (optional):

```powershell
flutter build apk --split-per-abi --release
```

---

## Developer Details

- **Project:** Responda (`com.responda.legalawarness`)
- **Repository:** `https://github.com/veerakumar26bscit-wq/responda-3`
- **Maintainer:** `veerakumar26bscit-wq`
- **License / Usage:** Educational & Legal Awareness Project

---

## Legal Disclaimer & Official Sources

Responda is provided for **general legal awareness only** and does not constitute formal legal advice. Consult a qualified advocate for case-specific guidance.

- Motor Vehicles Act, 1988 & Motor Vehicles (Amendment) Act, 2019 — `indiacode.nic.in`
- MoRTH Good Samaritan Rules, 2020 — `morth.nic.in`
- Compensation of Victims of Hit and Run Motor Accidents Scheme, 2022 — `morth.nic.in`
- Bharatiya Nyaya Sanhita (BNS), 2023 — `indiacode.nic.in`
