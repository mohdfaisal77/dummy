# Flutter API App (Clean Architecture + GetX)

This project is a Flutter application built to demonstrate scalable architecture, clean code practices, and production-ready implementation using GetX and REST APIs.

---

## Overview

The application consists of authentication, paginated data fetching, and detailed view screens. It follows a structured and maintainable approach using Clean Architecture principles.

---

## Architecture

The project is structured using Clean Architecture to ensure separation of concerns and scalability.

Layers:

- Presentation Layer  
  Handles UI and state management using GetX controllers.

- Data Layer  
  Handles API calls and repository implementations.

- Core Layer  
  Contains reusable utilities such as API client, constants, and error handling.

---

## State Management

GetX is used for:

- State management
- Dependency injection
- Navigation

This ensures minimal boilerplate and high performance.

---

## Features

- Login using API
- Dashboard with paginated posts
- Infinite scroll (load more on reaching bottom)
- Pull to refresh functionality
- Detail screen for each post
- Logout with confirmation dialog
- Reusable UI components
- Consistent theme using centralized styles

---

## Pagination

Pagination is implemented using API query parameters:

- `_limit` → number of items per request
- `_start` → offset for next data

Key behavior:

- Initially loads 10 posts
- Loads next 10 when user scrolls to bottom
- Previously loaded data is preserved
- Duplicate prevention handled using unique IDs

---

## Error Handling

- Try-catch blocks in controllers
- Custom exception classes (ServerException, NetworkException)
- User feedback via Snackbar

---

## Reusable Components

The app uses reusable widgets for better scalability:

- CustomAppBar
- PostCard
- LogoutDialog
- Centralized AppColors
- Centralized AppStyles

---

## Tech Stack

- Flutter
- Dart
- GetX
- REST APIs
- HTTP package

---

## API Used

- Login API  
  https://dummyjson.com/auth/login

- Posts API  
  https://jsonplaceholder.typicode.com/posts

---

## Project Structure
lib/
│
├── core/
│ ├── constants/
│ │           │──app_color.dart
│ │           │──app_styles.dart
│ ├── network/
│ │           │──api_client.dart
│ ├── errors/
│ │           │──exceptions.dart
│ ├── repositories/
│ │           │──auth_repo.dart
│ │           │──post_repo.dart
├── models/
│         │──post_model.dart
│         │──user_model.dart
│
├── controllers/
│            ├── auth_controller.dart
│            ├── post_controller.dart
│
├── views/
│        ├── dashboard_page.dart
│        ├── detail_page.dart
│        ├── login_page.dart
│
├── widgets/
│        ├── custom_app_bar.dart
│        ├── logout_dialog.dart
│        ├── post_card_widget.dart
│
├── routes/
│         ├── app_route.dart
│
└── main.dart




---

## Setup Instructions

1. Clone the repository


git clone https://github.com/mohdfaisal77/dummy.git


2. Navigate to project directory


cd dummy/


3. Install dependencies


flutter pub get


4. Run the app


flutter run


---

## Key Highlights

- Clean Architecture implementation
- Modular and reusable UI
- Efficient pagination with duplicate handling
- Scalable and maintainable codebase
- Production-level structure

---

## Author

Developed as part of a Flutter technical assessment demonstrating real-world application architecture and best practices.