# 🎬 Smart Movie Discovery Platform

A production-quality Flutter application for discovering movies, viewing details, and managing personal collections (Favorites & Watchlist). Built with **Clean Architecture** and **Provider** for state management.

## ✨ Features

- **Discover Movies**: Browse popular movies fetched from real-time TMDB API.
- **Search**: Find movies instantly with optimized debounced search.
- **Detailed View**: View movie synopsis, ratings, genres, and cast info with beautiful Hero animations.
- **Personalization**:
    - **Favorites**: Save movies you love.
    - **Watchlist**: Keep track of what you want to watch.
    - *Data is persisted locally on the device.*
- **Modern UI**: Dark mode design, responsive grid layouts, and smooth transitions.

## 🏗️ Architecture

The app follows **Clean Architecture** principles to ensure scalability and testability.

```text
lib/
├── core/            # Error handling, constants, utilities
├── data/            # Data Layer (API Implementation, Models, Local Storage)
├── domain/          # Domain Layer (Entities, Use Cases, Repository Interfaces)
└── presentation/    # Presentation Layer (Screens, Widgets, Providers)
```

- **Domain Layer**: Contains pure business logic (e.g., `GetPopularMovies` use case). Independent of external libraries.
- **Data Layer**: Handles data retrieval. implments repository interfaces defined in Domain.
- **Presentation Layer**: UI compoments and State Management (`MovieProvider`, `UserLibraryProvider`).

## 🚀 Getting Started

### Prerequisites
- Flutter SDK installed.
- TMDB API Key (Optional but recommended for real data).

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/shreya03-shr/lenskart.git
    cd lenskart
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the app**:
    ```bash
    flutter run
    ```

### 🔑 API Configuration
The app uses a demo API key. To use your own:
1.  Open `lib/data/datasources/tmdb_api_service.dart`.
2.  Replace `_apiKey` with your TMDB API Key.

## 📱 Screenshots
*(Add screenshots here)*

## 🤝 Contributing
1.  Fork the Project
2.  Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3.  Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4.  Push to the Branch (`git push origin feature/AmazingFeature`)
5.  Open a Pull Request
