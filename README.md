# Weather App (Flutter) - Split Version

## How to use this zip
1. Create a Flutter project:  flutter create weather_app
2. Open it in VS Code.
3. Delete the old `lib` folder and copy the `lib` folder from this zip into the project.
4. In the terminal run:  flutter pub add http intl
5. Run:  flutter run -d chrome   (or press F5)

## Folder structure
lib/
  main.dart                  - starts the app
  models/place.dart          - city data
  models/weather.dart        - Hour, Day, Weather data
  services/weather_service.dart - API calls + city search
  utils/look.dart            - icons, colours, text from weather code
  widgets/glass_card.dart    - reusable glass card
  widgets/hourly_card.dart   - 24-hour forecast
  widgets/daily_card.dart    - 7-day forecast
  widgets/details_grid.dart  - humidity, wind, UV tiles
  screens/home_page.dart     - main screen (joins everything)
  screens/search_sheet.dart  - city search

## How files connect (import)
main.dart -> home_page.dart -> service, look, cards, search_sheet -> models
  'folder/file.dart'     = folder next to this file
  '../folder/file.dart'  = go up one folder, then into that folder

## Optional: Android internet permission (needed for release APK)
Add this above <application> in android/app/src/main/AndroidManifest.xml:
  <uses-permission android:name="android.permission.INTERNET"/>
