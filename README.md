# Book Haven 📚

**Book Haven** is a Flutter bookstore application that allows users to explore books, search for titles, browse categories, and manage their favorite books and shopping cart.

## Features

- **User Authentication:** Sign up and log in using Firebase Authentication.
- **Browse Books:** Retrieve book information using the Google Books API.
- **Search:** Search for books by title, author, or keyword.
- **Categories:** Browse books by Fiction, Education, Self-Help, and Fantasy.
- **Pagination:** Load additional books while scrolling.
- **Favorites:** Add and remove books from favorites.
- **Shopping Cart:** Add and remove books from the cart.
- **Local Storage:** Store favorites and cart items locally using Hive.
- **Navigation:** Navigate between the Home, Favorites, and Cart screens.

## Technologies Used

- **Flutter & Dart** – Application development.
- **Firebase Authentication** – User registration and login.
- **Google Books API** – Retrieving book information.
- **Hive** – Local storage for favorites and cart items.
- **Flutter Bloc / Cubit** – State management.
- **GetIt** – Dependency injection.
- **HTTP** – API communication.
- **Google Fonts** – Application typography.

## Architecture

The project follows **Clean Architecture**, separating the application into three main layers:

### 1. Presentation Layer
Contains the screens, reusable widgets, Cubits, and states. It is responsible for displaying the user interface and responding to user interactions.

### 2. Domain Layer
Contains the business logic, entities, use cases, and abstract repository contracts. It is independent of external data sources and UI implementation.

### 3. Data Layer
Contains the repository implementations, data models, and data sources. It handles communication with the Google Books API and local Hive storage.

### State Management and Dependency Injection
Cubit is used to manage application states such as loading, success, empty results, and errors. GetIt is used to register and provide dependencies throughout the application.

## Project Structure

The project is organized by features, with each feature following the Clean Architecture layers:

```text
lib/
├── core/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── home/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
├── service_locator.dart
└── main.dart
```







