# Trae - Student Essentials App

A comprehensive Flutter application designed to help students manage their academic life efficiently. Trae combines essential productivity tools in one place, making it easier for students to organize their studies, create professional documents, and access resources.

## Features

### Document Tools
- **Resume Builder**: Create professional resumes with customizable templates
- **Document Converter**: Convert between different document formats
- **Notes Dashboard**: Organize and manage your study notes

### Planning Tools
- **Smart Timetable**: Organize your schedule efficiently
- **Task Manager**: Track and manage your academic tasks

### AI Tools
- **AI Assistant**: Get help with your assignments
- **Ask Doubts**: Get answers to your academic questions

### Resources
- **Resource Hub**: Access educational resources in one place

## Tech Stack

- **Framework**: Flutter
- **State Management**: Riverpod
- **Navigation**: Go Router
- **UI**: Material Design 3
- **Fonts**: Google Fonts (Inter)

## Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code
- Git

### Installation

1. Clone the repository
   ```
   git clone https://github.com/yourusername/trae.git
   ```

2. Navigate to the project directory
   ```
   cd trae
   ```

3. Install dependencies
   ```
   flutter pub get
   ```

4. Run the app
   ```
   flutter run
   ```

## Project Structure

```
lib/
├── core/            # Core functionality
│   └── router/      # App navigation
├── features/        # App features
│   ├── ai_assistant/
│   ├── document_converter/
│   ├── home/
│   ├── notes/
│   ├── profile/
│   ├── resource_hub/
│   ├── resume_builder/
│   ├── timetable/
│   └── tools/
├── shared/          # Shared components
│   └── presentation/
├── theme/           # App theming
├── utils/           # Utility functions
└── widgets/         # Common widgets
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
