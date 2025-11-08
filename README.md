# Flutter CRUD App

A simple Flutter app for managing a list of items with full CRUD functionality and theme switching.

## Features

- Add, edit, and delete items
- Swipe to delete
- Light/Dark theme toggle
- Data persists locally

## Tools & Libraries Used

**State Management:**
- **GetX** - For reactive state management, navigation, and dependency injection

**Storage:**
- **shared_preferences** - For local data persistence

**UI:**
- **google_fonts** - For custom typography

## Project Structure

```
lib/
├── main.dart
├── controllers/      # State management (GetX)
├── models/           # Data models
├── services/         # Storage service
└── views/            # UI screens
```

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```