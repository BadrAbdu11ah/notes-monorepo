# 📝 NoteApp  
**Full Stack Notes Application – Flutter & Laravel REST API**

A production-ready Notes application built using **Flutter** for the mobile frontend and **Laravel 11** as a RESTful backend API.

This project demonstrates clean architecture principles, structured state management, secure authentication, and proper API handling.

---

## 🔗 Repositories

- **Frontend (Flutter):**  
  https://github.com/BadrAbdu11ah/notes-flutter

- **Backend (Laravel API):**  
  https://github.com/BadrAbdu11ah/notes-api

---

## 🚀 Features

- Full Notes Management (Create, Read, Update, Delete)
- Secure Authentication using Laravel Sanctum (Token-Based)
- Clean Separation of Concerns (UI / Controller / Service / Model)
- Structured State Handling (Loading / Success / Failure / No Data)
- Stable API Response Handling using Functional Programming (`fold`)
- Pull-to-Refresh Support
- Scalable and Extendable Architecture

---

## 🛠 Tech Stack

### Frontend
- Flutter (Dart)
- GetX (State Management)
- Dartz (Functional Programming)

### Backend
- Laravel 11
- RESTful API
- Laravel Sanctum Authentication

### Database
- MySQL

---

## 🏗 Architecture Overview

The application follows a structured architecture with a **single source of truth** inside controllers.

### Key Architectural Principles:

- UI layer is fully separated from business logic
- Controllers manage:
  - API calls
  - State transitions
  - Model transformation
- API responses handled using `fold` to prevent crashes
- No duplicated state across layers
- Explicit handling of:
  - Loading
  - Offline failure
  - Server failure
  - No data
  - Success

---

## 📦 Setup & Installation

### 1️⃣ Clone Frontend

- git clone https://github.com/BadrAbdu11ah/notes-flutter.git
- cd notes-flutter
- flutter pub get
- flutter run

### 2️⃣ Clone Backend

- git clone https://github.com/BadrAbdu11ah/notes-api.git
- cd notes-api
- composer install

### 3️⃣ Configure Environment

- Create .env file
- Set database credentials
- Run migrations:
  - php artisan migrate

- Serve the API:
  - php artisan serve
- Update the Base URL inside Flutter project.

### 🔐 Security
- Token-based authentication (Sanctum)
- Protected API routes
- Clean separation between frontend and backend
- Secure request handling

### 🌱 Future Improvements
- Tags & Categories
- Search functionality
- User roles
- Cloud sync
- Push notifications
- SaaS-ready multi-user system

### 👨‍💻 Author
- Badr Abdullah
- GitHub: https://github.com/BadrAbdu11ah
