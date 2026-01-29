# 📁 Projects Manager

A modern, feature-rich **Project Management Application** built with Flutter, following Clean Architecture principles. This app allows teams and individuals to efficiently manage projects, tasks, and user assignments with a beautiful, intuitive interface.

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-3.6.1-02569B?style=for-the-badge&logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.6.1-0175C2?style=for-the-badge&logo=dart)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

</div>

---

## ✨ Features

### 🔐 Authentication
- **User Registration** - Create new accounts with email and password validation
- **Secure Login** - JWT-based authentication with secure storage
- **Session Persistence** - Automatic login with saved sessions
- **Beautiful Splash Screen** - Animated loading screen with smooth transitions

### 📊 Project Management
- **Create Projects** - Add new projects with tasks in a single workflow
- **Task Management** - Create, view, and organize tasks within projects
- **User Assignment** - Assign team members to specific tasks
- **Status Tracking** - Monitor task completion with status badges (Open/Completed)
- **Real-time Updates** - Instant UI updates using BLoC state management

### 🎨 User Experience
- **Material Design 3** - Modern, clean interface with consistent theming
- **Responsive Layouts** - Optimized for various screen sizes
- **Form Validation** - Real-time input validation with helpful error messages
- **Smooth Animations** - Delightful transitions and loading states
- **Error Handling** - Graceful error messages and fallback states

---

## 🏗️ Architecture

This project follows **Clean Architecture** principles with a clear separation of concerns:

```
lib/
├── core/
│   ├── api_helper/          # API client configuration
│   ├── app/                 # App initialization and routing
│   ├── config/              # Configuration files
│   ├── di/                  # Dependency injection setup
│   ├── errors/              # Error handling
│   └── storage/             # Secure storage management
│
├── features/
│   ├── auth/
│   │   ├── data/            # Data sources, models, repositories
│   │   ├── domain/          # Business logic, entities, validators
│   │   └── presentation/    # UI, BLoC, widgets
│   │
│   └── projects/
│       ├── data/            # Project & task data layer
│       ├── domain/          # Project business logic
│       └── presentation/    # Project UI components
│
└── main.dart                # App entry point
```

### Architecture Layers

#### 📦 Data Layer
- API clients using Retrofit
- Data Transfer Objects (DTOs) with JSON serialization
- Repository implementations
- Secure storage for tokens and sessions

#### 🧠 Domain Layer
- Business entities
- Use cases and business rules
- Input validators (email, password, etc.)
- Repository interfaces

#### 🎨 Presentation Layer
- BLoC pattern for state management
- Reusable widget components
- Screen layouts and navigation
- Form handling and validation

---

## 🚀 Getting Started

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK** (≥ 3.6.1) - [Install Flutter](https://docs.flutter.dev/get-started/install)
- **Dart SDK** (≥ 3.6.1) - Included with Flutter
- **Android Studio** or **VS Code** with Flutter extensions
- **Git** for version control

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/_8com_project.git
   cd _8com_project
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code** (for JSON serialization and Retrofit)
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Configure API endpoint**
   
   Update the base URL in `lib/core/api_helper/` to point to your backend server.

5. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### Android
- Minimum SDK: 21 (Android 5.0)
- Target SDK: 34

#### iOS
- Minimum iOS version: 12.0
- Requires Xcode 14.0+

#### Web
- Run with: `flutter run -d chrome`

---

## 📱 How to Use

### First Time Setup

1. **Launch the app** - You'll see an animated splash screen
2. **Register** - Create a new account with your username, email, and password
3. **Login** - Sign in with your credentials

### Managing Projects

1. **Create a Project**
   - Tap the **+** button on the Projects screen
   - Enter project details
   - Add tasks directly during project creation
   - Submit to create the project with all tasks

2. **View Projects**
   - All your projects are listed on the main screen
   - Each card shows project name and description

3. **Access Tasks**
   - Tap on any project to view its tasks
   - See task details, status, and assigned users

### Managing Tasks

1. **Task Status**
   - 🟢 **Open** - Task is active and in progress
   - 🔵 **Completed** - Task has been finished

2. **Complete a Task**
   - Tap **Mark Complete** button on any open task
   - Status badge updates automatically

3. **Assign Users**
   - Tap **Assign User** on any open task
   - Enter the user ID to assign
   - Receive confirmation when assignment succeeds

---

## 🛠️ Tech Stack

### Core Technologies
- **Flutter** - UI framework
- **Dart** - Programming language
- **Material Design 3** - Design system

### State Management
- **flutter_bloc** (^9.0.0) - BLoC pattern implementation
- **get_it** (^8.0.0) - Dependency injection

### Networking
- **dio** (^5.9.1) - HTTP client
- **retrofit** (^4.4.2) - Type-safe REST client
- **pretty_dio_logger** (^1.4.0) - Request/response logging

### Code Generation
- **build_runner** (^2.4.15) - Code generation runner
- **retrofit_generator** (^9.2.0) - Retrofit code generation
- **json_annotation** (^4.9.0) - JSON serialization annotations

### Storage
- **flutter_secure_storage** (^9.2.2) - Secure credential storage

---

## 🎨 Design Highlights

### Color Scheme
- **Primary**: Blue Accent (#1E88E5 → #42A5F5)
- **Text**: White on colored backgrounds, dark on light surfaces
- **Status Colors**: 
  - Open tasks: Green
  - Completed tasks: Blue

### Animations
- **Splash Screen**: Fade-in, scale, and rotation transitions
- **Loading States**: Circular progress indicators
- **Form Interactions**: Smooth keyboard handling and validation

### UI Components
- Custom status badges with color coding
- Reusable dialog components
- Responsive form layouts with validation
- Empty state illustrations

---

## 📚 Project Documentation

Additional documentation is available:

- [Clean Architecture Guide](CLEAN_ARCHITECTURE.md) - Detailed architecture explanation
- [API Integration Guide](API_INTEGRATION_GUIDE.md) - Backend integration details

---

## 🧪 Testing

Run tests with:

```bash
flutter test
```

### Test Coverage
- Widget tests for UI components
- Unit tests for business logic
- Integration tests for complete workflows

---

## 🔧 Development Workflow

### Code Generation

When you modify DTOs or API clients, regenerate code:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Clean Build

If you encounter build issues:

```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Analyzing Code

Check for code issues:

```bash
flutter analyze
```

---

## 📝 Code Style

This project follows Dart and Flutter best practices:

- **Naming Conventions**: PascalCase for classes, camelCase for variables
- **File Organization**: Feature-based folder structure
- **Comments**: Clear documentation for complex logic
- **Formatting**: Consistent 2-space indentation

Format code with:

```bash
dart format lib/
```

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### Code Review Checklist
- [ ] Code follows project style guidelines
- [ ] New features include tests
- [ ] Documentation is updated
- [ ] No linting errors (`flutter analyze`)
- [ ] Code is formatted (`dart format`)

---

## 🐛 Known Issues

- Disk space issues during build require running `flutter clean`
- Ensure sufficient storage on system drive for Gradle cache

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 👥 Authors

- **Your Name** - Initial work

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- BLoC library maintainers for excellent state management
- Material Design team for design guidelines
- All contributors who help improve this project

---

## 📞 Support

If you encounter any issues or have questions:

- **Open an issue** on GitHub
- **Email**: your.email@example.com
- **Documentation**: Check the docs folder for detailed guides

---

<div align="center">

**⭐ Star this repository if you find it helpful!**

Made with ❤️ using Flutter

</div>
