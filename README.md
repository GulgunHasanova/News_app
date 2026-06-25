# News Reader App

A complete, production-ready Flutter application built using **Clean Architecture** and **Riverpod** for state management. It fetches news from [NewsAPI.org](https://newsapi.org).

## Features

- **Top Headlines**: Displays the top breaking news.
- **Country Filter**: Filter news by top countries (US, UK, Turkey, Russia, etc.).
- **Category Tabs**: Switch between Business, Technology, Sports, Health, Entertainment, etc.
- **Search**: Infinite scrolling search with 500ms debounce.
- **Article Details**: View featured image, author, source, date, description, and reading time.
- **WebView**: Read the full article directly inside the app.
- **Bookmarking**: Save articles locally using Hive and view them in a dedicated screen.
- **Onboarding**: A one-time screen where users can personalize their favorite categories.
- **Read Tracking**: Tracks opened articles and visually reduces their opacity on the home feed.
- **Share**: Share the article title and URL natively.
- **Reading Time**: Automatically calculates estimated reading time.
- **Notifications**: Local daily reminders for top headlines using `flutter_local_notifications` and `timezone`.
- **Font Size Controller**: Change text size (Small, Medium, Large) dynamically inside article details.
- **UI/UX**: Material 3 design, complete with Dark/Light mode support based on system theme.

## Architecture

This project strictly follows Clean Architecture principles:
- **Core**: Error handling, network configurations, constants, theme, and utility functions.
- **Domain**: Entities, abstract repositories.
- **Data**: Remote and Local datasources, models, and repository implementations.
- **Presentation**: UI screens, widgets, and Riverpod providers.

## Technologies Used

- Flutter & Dart
- **State Management**: `flutter_riverpod`
- **Networking**: `dio`
- **Local Storage**: `hive`, `hive_flutter`, `shared_preferences`
- **Utilities**: `webview_flutter`, `flutter_local_notifications`, `share_plus`, `google_fonts`, `cached_network_image`, `dartz`, `timeago`.

## Installation & API Setup

1. **Clone the repository.**
2. **Get an API Key**: Sign up at [NewsAPI.org](https://newsapi.org) to get a free API key.
3. **Environment Setup**: 
   Create a `.env` file at the root of the project:
   ```env
   NEWS_API_KEY=YOUR_API_KEY_HERE
   ```
4. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
5. **Generate Code**:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
6. **Run the App**:
   ```bash
   flutter run
   ```

## Testing
Run unit and widget tests using:
```bash
flutter test
```
# News_app
