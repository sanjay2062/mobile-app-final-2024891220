# RecipeVault (Flutter 3.50.1)

A recipe explorer for the Mobile App Design final project.

| Item | Details |
| --- | --- |
| Student name | Shrestha Sanjay |
| Student ID | 2024891220 |
| App name | RecipeVault |
| Flutter | 3.50.1, stable channel |
| Dart | 3.14.0 |

First line of `flutter --version` from the development setup:

```text
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
```

## Features

- Browse food categories with pictures.
- View meals in a selected category.
- Read a recipe's image, category, area/country, ingredients, quantities, and instructions.
- Search meals by name, with a message when nothing is found.
- Add and remove favorites using the heart button.
- Save favorite meal summaries locally with shared_preferences.
- Switch between Home, Search, and Favorites with bottom navigation.
- Show loading indicators, error messages, and Retry buttons.
- View the student's name, ID, and photo on the About screen.

## Run the app

Install Flutter 3.50.1. Open the project folder containing pubspec.yaml, then run:

```bash
flutter pub get
```

### Chrome

```bash
flutter run -d web-server --web-hostname localhost --web-port 8080 --target lib/main.dart
```

Keep the terminal running and open [http://localhost:8080](http://localhost:8080)
in a regular Chrome window. Use the same browser profile and address when
checking saved favorites after restarting. Full recipe details and online images
require an internet connection.

### Android or iOS emulator

Start an emulator with its required platform tools installed, then run:

```bash
flutter devices
flutter run
```

Select the emulator if Flutter asks which device to use. Native emulator
verification is still pending.

## Packages and organization

- http: requests to TheMealDB.
- shared_preferences: local favorite storage with SharedPreferencesAsync.
- material_ui: Material widgets.
- models: Category and Meal data classes.
- services: API requests and favorite storage.
- screens: Home, meal list, recipe details, Search, Favorites, and About.
- widgets: the reusable meal card.

The profile photo is configured in lib/app_info.dart and registered through
pubspec.yaml's assets section.

To use the student's own photo, replace assets/image.jpg with the intended JPG
image while keeping the same filename.

## Code checks

```bash
flutter analyze
flutter test
```

Latest reported results:

- flutter analyze: No issues found.
- flutter test: 5 tests passed.

The tests cover ingredient quantities, blank and missing fields, country
fallback, and JSON encoding and decoding of favorite summaries. They use sample
data without making API requests.

## Manual checks before submission

- [ ] Run a fresh GitHub clone on an Android or iOS emulator.
- [ ] Save a favorite, fully close and reopen the app, and confirm it remains.
- [ ] Remove a favorite, restart again, and confirm the removal remains.
- [ ] Disable the emulator's network, trigger a request, and confirm a readable
      error and Retry button appear. Restore the network and confirm Retry works.
- [ ] Confirm the About screen shows the intended student photo.

## Screenshots

The screenshots below show the category grid, full recipe, and saved favorites.

### Home

![Home categories](docs/screenshots/home.png)

### Recipe details

![Recipe details](docs/screenshots/recipe.png)

### Favorites

![Saved favorites](docs/screenshots/favorites.png)

## Optional extensions

None implemented. The app focuses on the required recipe features and student
personalization.

## Data source

Recipe information and food images come from
[TheMealDB](https://www.themealdb.com/api.php), using its public educational test
key, 1.
