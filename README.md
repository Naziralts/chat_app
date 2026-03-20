# 💬 Chat App (Flutter + Firebase)

🚀 A modern real-time chat application built with Flutter using Clean Architecture, BLoC, and Firebase.

---

## ✨ Features

* 🔐 Authentication (Login & Register)
* 💬 Real-time messaging (Cloud Firestore)
* 🟢 Online chat (1-to-1)
* 🎨 Clean and responsive UI
* ⚡ Fast and scalable architecture

---

## 🏗 Architecture

This project follows **Clean Architecture**:

```
lib/
├── core/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   ├── presentation/
│   ├── chat/
│   │   ├── data/
│   │   ├── domain/
│   │   ├── presentation/
├── main.dart
```

---

## 🧠 State Management

* BLoC (Business Logic Component)
* Equatable (for state comparison)

---

## 🔥 Technologies Used

### 📱 Frontend

* Flutter
* Dart
* Material 3 UI

### 🧠 Architecture & State

* Clean Architecture
* BLoC / Cubit
* Dependency Injection (GetIt)
* Equatable

### 🌐 Backend & Cloud

* Firebase Authentication
* Cloud Firestore
* Firebase Cloud Messaging (FCM)

### 💾 Storage

* Firebase (Cloud Firestore)
* Local storage (Hive / SQLite)

### 🧪 Testing

* Unit Tests
* Widget Tests
* Integration Tests

### 🛠 Tools

* Git & GitHub
* Android Studio / VS Code

---

## 📦 Installation

```bash
git clone https://github.com/yourusername/chat_app.git
cd chat_app
flutter pub get
```

---

## 📸 Screenshots

### 🔐 Authentication

![Auth Screen](assets/images/auth.png)

### 💬 Chat Screen

![Chat Screen](assets/images/message.png)

---
