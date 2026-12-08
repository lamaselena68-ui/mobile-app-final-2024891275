# Recipe Explorer

A Flutter recipe application that helps users discover meals, explore recipes, search for dishes, and save their favorite meals.

## Student Information

- **Name:** Serina
- **Student ID:** 2024891275
- **App Name:** Recipe Explorer

## About the App

Recipe Explorer uses TheMealDB API to display meal categories and recipes. Users can view recipe details, search for meals, and save their favorite recipes for later.

## Features

- Browse meal categories with images.
- Explore meals by category.
- View recipe details, ingredients, measurements, and cooking instructions.
- Search for meals by name.
- Save and remove favorite recipes.
- Keep favorites saved after restarting the app.
- Random Meal button to discover a recipe.
- Pull-to-Refresh on meal lists.
- Loading indicators and error messages with retry options.
- About screen with student information.

## Technologies Used

- Flutter 3.50.1
- Dart 3.14.0
- Material UI
- TheMealDB API
- HTTP package
- Shared Preferences

## Installation and Running

1. Install Flutter and set up an Android emulator.
2. Clone or download this repository.
3. Open the project folder in VS Code.
4. Open the terminal and run:

```bash
flutter pub get
```

5. Start the application:

```bash
flutter run
```

For iOS, open the project on macOS with Xcode installed and run `flutter run` using an available iOS simulator.

## Screenshots

### 1. Home Screen

![Home Screen](screenshots/home.png)

### 2. Recipe Details

![Recipe Details](screenshots/recipe_details.png)

### 3. Favorites Screen

![Favorites Screen](screenshots/favorites.png)

## API

Recipe data is provided by [TheMealDB](https://www.themealdb.com/).

## Testing

Run automated tests:

```bash
flutter test
```

The tests cover:

- App startup
- Meal JSON parsing
- Category JSON parsing
- Favorites storage

Run code analysis:

```bash
flutter analyze
```

## Platform Support

The application is developed using Flutter for Android and iOS.

Running the iOS version requires macOS and Xcode.

## Author

Serina  
Kyungsung University