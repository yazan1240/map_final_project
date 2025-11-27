# TaxiGo – Electric Car Rental Experience

TaxiGo is a Flutter application that showcases a polished electric car rental experience.  
It combines a minimalist login, a data‑driven home feed, and immersive car detail screens, all powered by GetX controllers and JSON assets.

## ✨ Highlights
- **Onboarding → Login → Home flow** built with GetX navigation and middleware.
- **JSON-driven content**: brands, car cards, and navigation items are loaded from `assets/data/homepage.json`, making UI updates simple.
- **Modular widgets** for sliders, cards, bottom navigation, and detail sections to keep the codebase tidy.
- **Car detail page** with specifications grid, feature chips, and gallery preview.

## 📁 Project Structure
```
lib/
 ├─ controller/            # GetX controllers (home, onboarding)
 ├─ view/
 │   ├─ screens/           # login, onboarding, home, car detail
 │   ├─ widgets/           # reusable UI components
 │   └─ widgets/car_detail # detail-specific widgets
 ├─ core/
 │   ├─ constant/          # colors, images, routes
 │   ├─ middleWare/        # onboarding middleware
 │   └─ services/          # shared preferences bootstrap
assets/
 ├─ images/                # Tesla artwork
 └─ data/homepage.json     # brands, cars, nav items, detail specs
```

## 🚀 Getting Started
1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Run the app**
   ```bash
   flutter run
   ```
3. **Update JSON content**
   - Edit `assets/data/homepage.json` to change brands, cars, or detail specs.
   - Run `flutter pub get` if you add new asset folders.

## 🧩 Tech Stack
- Flutter 3.x
- GetX (state management & routing)
- Shared Preferences (to persist onboarding state)

Feel free to tailor the JSON data, colors, or widgets to align TaxiGo with your own fleet branding or coursework requirements. Have fun building! 🚗⚡
