# Flutter Smart Recipe App - Student Task

Smart Recipe App built with Flutter using Clean Architecture principles, Cubit/BLoC, Dio, and Sqflite.

## Overview

This project implements a recipe browsing application that fetches meals from TheMealDB API, shows them in list and grid layouts, supports a detailed recipe screen, and allows users to save/remove favorites locally using SQLite.

## Learning Objectives Covered

1. API integration using Dio
2. Working with ListView and GridView
3. Image loading and caching
4. Using Sqflite for offline storage
5. Gesture handling in Flutter
6. Applying clean architecture principles

## API Integration

- API provider: TheMealDB
- Endpoint:
  - `GET https://www.themealdb.com/api/json/v1/1/search.php?s=chicken`
- Networking package:
  - `dio`

## Data Model Task

The recipe model and JSON mapping were designed and implemented manually based on TheMealDB response:

- `Recipe` entity in domain layer
- `RecipeModel.fromJson(...)` for API mapping
- ingredient/measure extraction logic for up to 20 ingredient fields

## Local Database (Sqflite)

Favorites are stored locally using `sqflite` with the required schema:

```sql
CREATE TABLE favorites (
  id TEXT PRIMARY KEY,
  title TEXT,
  image TEXT,
  category TEXT
);
```

## Required Features Status

1. Display recipes in grid and list view: ✅
2. Recipe details screen: ✅
3. Add/remove favorites: ✅
4. Store favorites locally: ✅
5. Gesture interactions (`tap`, `long press`): ✅

## UI Requirements Status

### Home Screen

- Image: ✅
- Title: ✅
- Category: ✅

### Details Screen

- Image: ✅
- Title: ✅
- Category: ✅
- Area: ✅
- Instructions: ✅
- Ingredients: ✅

### Favorites Screen

- Image: ✅
- Title: ✅

## Gesture Requirements

The app supports the required interactions:

- `onTap`: open recipe details
- `onLongPress`: quick add/remove favorite
- dedicated favorite button on cards
- favorite toggle on details app bar

## Required Packages

1. `dio` ✅
2. `cached_network_image` ✅
3. `sqflite` ✅
4. `path` ✅

## Project Structure

```text
lib/
  features/
    recipes/
      domain/
        entities/
        repositories/
        usecases/
  data/
    database/
    network/
    models/
    datasources/
    repositories/
  presentation/
    cubit/
    pages/
    widgets/
```

## Architecture Notes

- **features/domain** contains business rules and contracts.
- **data** contains implementation details (API, DB, model mapping, repository impl).
- **presentation** contains UI and state management (Cubit states + screens + widgets).
- Dependency flow:
  - `presentation -> domain -> data`

## Error Handling

- Network and local DB operations use `try/catch`.
- Loading indicators are shown during async operations.
- Error messages are surfaced to UI.
- Retry action exists for recipe loading failures.

## Extra UI/UX Improvements

- Animated favorite heart pulse on button press.
- Snackbar feedback for add/remove favorite actions.
- Toggle between list and grid views.

## Bonus Tasks Status

1. Search functionality: ❌
2. Pagination: ❌
3. Offline caching for full recipe list: ⏳ (favorites only are cached)
4. UI improvements and animations: ✅

## Run the App

1. Install dependencies:
   - `flutter pub get`
2. Run app:
   - `flutter run`
3. Run tests:
   - `flutter test`
