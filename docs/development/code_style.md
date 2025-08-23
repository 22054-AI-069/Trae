# Trae Code Style Guide

## Introduction

This document outlines the coding standards and best practices for the Trae project. Following these guidelines ensures consistency across the codebase and makes it easier for developers to understand and maintain the code.

## Dart Style Guide

We follow the official [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style) with some project-specific additions.

### Formatting

- Use 2 spaces for indentation
- Maximum line length of 80 characters
- Use `dart format` to automatically format code

### Naming Conventions

- **Classes, enums, typedefs, extensions**: `UpperCamelCase`
  ```dart
  class StudentProfile { }
  enum DocumentType { }
  ```

- **Libraries, packages, directories, source files**: `lowercase_with_underscores`
  ```dart
  import 'package:student_essentials/features/resume_builder/domain/models/resume.dart';
  ```

- **Variables, constants, parameters, and named parameters**: `lowerCamelCase`
  ```dart
  var studentName;
  const defaultTimeout = 1000;
  void submit(String documentName, {bool forceSave = false}) { }
  ```

- **Private identifiers**: Start with underscore
  ```dart
  class _PrivateWidget extends StatelessWidget { }
  final _internalValue = 10;
  ```

### Comments

- Use `///` for documentation comments
- Write documentation for all public APIs
- Use `//` for implementation comments
- Keep comments up-to-date with code changes

```dart
/// A service that handles resume creation and management.
///
/// This service provides methods to create, update, and export resumes.
class ResumeService {
  // Internal cache of resume templates
  final _templateCache = <String, ResumeTemplate>{};
  
  /// Creates a new resume with the specified template.
  ///
  /// Returns a [Resume] instance that can be modified.
  /// Throws [TemplateNotFoundException] if the template doesn't exist.
  Resume createResume(String templateId) {
    // Implementation
  }
}
```

## Project-Specific Guidelines

### File Organization

- One class per file for most cases
- File name should match the primary class name (snake_case)
- Group related files in appropriate directories

### Import Ordering

Imports should be ordered as follows, with a blank line between each group:

1. Dart SDK imports
2. Flutter imports
3. Third-party package imports
4. Project imports (absolute)
5. Relative imports

```dart
// Dart imports
import 'dart:async';
import 'dart:io';

// Flutter imports
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Third-party imports
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

// Project imports
import 'package:student_essentials/core/router/app_router.dart';
import 'package:student_essentials/theme/app_theme.dart';

// Relative imports
import '../models/user_profile.dart';
import './widgets/profile_card.dart';
```

### State Management

- Use Riverpod for state management
- Keep providers in a separate file named `providers.dart`
- Use `StateNotifier` for complex state
- Use `ref.watch` for reactive state
- Use `ref.read` for one-time state access

### Widget Structure

- Use `const` constructors whenever possible
- Extract reusable widgets into separate classes
- Keep widget methods in a logical order:
  1. Constructors
  2. Static properties/methods
  3. Final properties
  4. Override properties
  5. Private properties
  6. `initState`, `dispose`, and other lifecycle methods
  7. Custom methods
  8. `build` method (last)

### Error Handling

- Use typed exceptions for domain errors
- Handle errors at the appropriate level
- Provide user-friendly error messages
- Log errors for debugging

### Testing

- Write tests for all business logic
- Name test files with `_test.dart` suffix
- Group related tests with `group()`
- Use descriptive test names that explain the expected behavior

## Performance Considerations

- Avoid expensive operations in the build method
- Use `const` constructors for immutable widgets
- Implement `==` and `hashCode` for custom classes used in collections
- Use lazy loading for expensive resources
- Minimize rebuilds with proper state management

## Accessibility

- Use semantic labels for UI elements
- Ensure sufficient color contrast
- Support screen readers
- Make touch targets at least 48x48 pixels
- Test with accessibility tools

## Internationalization

- Use the `intl` package for localization
- Extract all user-facing strings to ARB files
- Use the generated `AppLocalizations` class for accessing translations

## Conclusion

Following these guidelines will help maintain a consistent, high-quality codebase. If you have questions or suggestions for improving these guidelines, please open an issue or pull request.