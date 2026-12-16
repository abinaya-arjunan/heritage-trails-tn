# Heritage Trails TN

A Flutter app to explore the temples, forts and palaces of Tamil Nadu.
Built as a learning project to practise Flutter animations, state management and clean project structure.

## Features

- Animated splash screen with a gopuram drawn using `CustomPainter`
- Onboarding with parallax swipe
- Place list with category filters and staggered card animations
- Detail page with Hero transition and a collapsing photo header
- Favorites saved on the device with Hive
- Travel passport with animated stamps and haptic feedback
- Map of places with animated pins (OpenStreetMap)
- Heritage quiz with confetti
- Shimmer loading and bottom navigation

## Tech stack

Flutter, Dart, Provider, Hive, flutter_animate, flutter_map, google_fonts, shimmer, confetti

## Project structure

```
lib/
  main.dart
  data/        loads places from JSON
  models/      Place model
  providers/   favorites and passport state
  screens/     splash, onboarding, home, detail, map, quiz, passport, favorites
  widgets/     place card, image, stamp, shimmer list
  theme/       colors and fonts
assets/
  data/        places.json
  images/      place photos and CREDITS.md
```

## Run it locally

```
git clone https://github.com/abinaya-arjunan/heritage-trails-tn.git
cd heritage-trails-tn
flutter pub get
flutter run
```

## Credits

Photo credits are listed in [assets/images/CREDITS.md](assets/images/CREDITS.md).
Photos are displayed cropped to fit the app layout. No other changes were made.
Map data © OpenStreetMap contributors.
