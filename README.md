# 🎬 Movie App

A Flutter application for exploring movies and TV shows using **The Movie Database (TMDB) API**.

This project was developed primarily to practice and apply **Clean Architecture** principles in Flutter, with a focus on code organization, separation of concerns, API integration, and state management.

## 📱 Screenshots

| Movies | TV Shows | Movie Details |
|:---:|:---:|:---:|
| ![Movies Screen](screenshots/movies.png) | ![TV Shows Screen](screenshots/tv_shows.png) | ![Movie Details Screen](screenshots/movie_details.png) |

## Demo 
[the video](https://github.com/user-attachments/assets/16b019ec-daf6-457d-833a-1d687cb6452e)
## ✨ Features

- **Movies:** Browse Now Playing, Popular, and Top-Rated movies.
- **TV Shows:** Explore On Air, Popular, and Top-Rated TV shows.
- **Movie Details:** View detailed information about a selected movie.
- **Bottom Navigation:** Easily switch between Movies and TV Shows sections.
- **API Integration:** Fetch real-time data from TMDB API.
- **Loading & Error Handling:** Handle different API request states.

## 🛠️ Tech Stack

- **Flutter & Dart:** Cross-platform application development.
- **Clean Architecture:** Separation of presentation, domain, and data layers.
- **BLoC / Cubit:** State management.
- **Dio:** HTTP client for API communication.
- **GetIt:** Dependency injection.
- **Dartz:** Functional error handling using Either.
- **Equatable:** Simplifying value equality.
- **Cached Network Image:** Loading and caching network images.
- **Shimmer:** Loading placeholders.
- **Flutter Dotenv:** Environment variable management.

## 🏗️ Architecture

The project follows **Clean Architecture**, organized into three main layers:

- **Presentation Layer:** Responsible for the UI, BLoC state management, and user interactions.
- **Domain Layer:** Contains business logic, entities, use cases, and repository contracts.
- **Data Layer:** Handles API communication, remote data sources, models, and repository implementations.

This structure helps maintain separation of concerns, improves testability, and makes the code easier to maintain and extend.

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Git

### 1. Clone the Repository

```bash
git clone https://github.com/Manarabdelhalem/moview_app.git
```

### 2. Navigate to the Project Directory

```bash
cd movie_app
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Configure Environment Variables

The application uses a `.env` file to manage the TMDB API key.

- Obtain your API key from [TMDB](https://www.themoviedb.org/).
- Create a `.env` file in the project root directory.
- Copy the contents of `.env.example` into `.env`.
- Replace the placeholder with your own API key.

Example `.env` configuration:

```env
TMDB_API_KEY=your_api_key_here
```

**Note:** The `.env` file is excluded from version control, while `.env.example` is included to show the required environment variable configuration.

### 5. Run the Application

```bash
flutter run
```

## 🔐 API & Security

This project uses the [TMDB API](https://developer.themoviedb.org/docs) to retrieve movie and TV show data.

The API key is managed through environment variables rather than being hardcoded directly into the source code.

**Note:** Environment variables in client-side Flutter applications do not provide complete protection for API keys. Sensitive secrets should be handled through a secure backend when stronger protection is required.

## 👩‍💻 Author

**Manar Abdelhalem**

Flutter Developer

- [GitHub](https://github.com/Manarabdelhalem)
- [LinkedIn](https://www.linkedin.com/in/manar-abd-el-halem-646857265/)

---

*Developed as a practical project to strengthen Flutter development skills and apply Clean Architecture principles.*
