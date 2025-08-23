# Trae Testing Guide

## Introduction

This guide outlines the testing strategy and practices for the Trae project. Comprehensive testing is essential for maintaining code quality and preventing regressions.

## Testing Levels

Trae employs multiple levels of testing to ensure quality:

### Unit Tests

Unit tests verify that individual components work as expected in isolation.

- **Target**: Individual classes, functions, and methods
- **Tools**: `flutter_test` package
- **Location**: `test/unit/` directory

```dart
void main() {
  group('ResumeService', () {
    late ResumeService resumeService;
    late MockResumeRepository mockRepository;
    
    setUp(() {
      mockRepository = MockResumeRepository();
      resumeService = ResumeService(repository: mockRepository);
    });
    
    test('createResume should return a new resume with the given template', () {
      // Arrange
      const templateId = 'template1';
      final expectedResume = Resume(templateId: templateId);
      when(mockRepository.getTemplate(templateId))
          .thenReturn(ResumeTemplate(id: templateId));
      
      // Act
      final result = resumeService.createResume(templateId);
      
      // Assert
      expect(result.templateId, equals(templateId));
      verify(mockRepository.getTemplate(templateId)).called(1);
    });
  });
}
```

### Widget Tests

Widget tests verify that UI components render correctly and respond to interactions.

- **Target**: Individual widgets and screens
- **Tools**: `flutter_test` package
- **Location**: `test/widget/` directory

```dart
void main() {
  group('ProfileMenuItem', () {
    testWidgets('should display title and icon', (WidgetTester tester) async {
      // Arrange
      const title = 'Settings';
      const icon = Icons.settings;
      
      // Act
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ProfileMenuItem(
            title: title,
            icon: icon,
            onTap: () {},
          ),
        ),
      ));
      
      // Assert
      expect(find.text(title), findsOneWidget);
      expect(find.byIcon(icon), findsOneWidget);
    });
    
    testWidgets('should call onTap when tapped', (WidgetTester tester) async {
      // Arrange
      bool wasTapped = false;
      
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ProfileMenuItem(
            title: 'Settings',
            icon: Icons.settings,
            onTap: () {
              wasTapped = true;
            },
          ),
        ),
      ));
      
      // Act
      await tester.tap(find.byType(ProfileMenuItem));
      
      // Assert
      expect(wasTapped, isTrue);
    });
  });
}
```

### Integration Tests

Integration tests verify that different parts of the application work together correctly.

- **Target**: Feature flows and interactions between components
- **Tools**: `integration_test` package
- **Location**: `integration_test/` directory

```dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  group('Resume Builder Flow', () {
    testWidgets('should create and preview a resume', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();
      
      // Navigate to Resume Builder
      await tester.tap(find.text('Resume Builder'));
      await tester.pumpAndSettle();
      
      // Select a template
      await tester.tap(find.text('Professional'));
      await tester.pumpAndSettle();
      
      // Fill personal information
      await tester.enterText(find.byKey(const Key('name_field')), 'John Doe');
      await tester.enterText(find.byKey(const Key('email_field')), 'john@example.com');
      // ... more form filling
      
      // Save and preview
      await tester.tap(find.text('Preview'));
      await tester.pumpAndSettle();
      
      // Verify preview contains the entered information
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('john@example.com'), findsOneWidget);
    });
  });
}
```

### Golden Tests

Golden tests verify that the UI looks as expected by comparing rendered widgets with reference images.

- **Target**: UI appearance and layout
- **Tools**: `flutter_test` package with `matchesGoldenFile`
- **Location**: `test/golden/` directory

```dart
void main() {
  group('ResumeTemplateCard Golden Tests', () {
    testWidgets('should match golden file', (WidgetTester tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: Center(
            child: ResumeTemplateCard(
              title: 'Professional',
              imagePath: 'assets/images/templates/professional.png',
              onTap: () {},
            ),
          ),
        ),
      ));
      
      await expectLater(
        find.byType(ResumeTemplateCard),
        matchesGoldenFile('resume_template_card.png'),
      );
    });
  });
}
```

## Mocking

We use `mockito` for mocking dependencies in tests.

```dart
@GenerateMocks([ResumeRepository])
void main() {
  // Tests using MockResumeRepository
}
```

## Test Coverage

We aim for high test coverage, especially for business logic and critical paths.

- Run coverage analysis: `flutter test --coverage`
- Generate coverage report: `genhtml coverage/lcov.info -o coverage/html`
- View report: Open `coverage/html/index.html` in a browser

## Continuous Integration

All tests are run in CI for every pull request and merge to main.

- Unit and widget tests
- Integration tests on emulators/simulators
- Coverage reporting

## Best Practices

### General Testing Principles

1. **Arrange-Act-Assert**: Structure tests with clear setup, action, and verification phases
2. **Single Responsibility**: Each test should verify one specific behavior
3. **Descriptive Names**: Test names should describe the expected behavior
4. **Independence**: Tests should not depend on each other
5. **Fast Execution**: Tests should run quickly to encourage frequent testing

### Flutter-Specific Best Practices

1. Use `testWidgets` for widget testing
2. Use `pumpAndSettle` to wait for animations to complete
3. Use `find` finders to locate widgets
4. Use `tester.tap`, `tester.enterText`, etc. for interactions
5. Use `expect` with appropriate matchers for assertions

### Common Pitfalls

1. **Flaky Tests**: Tests that sometimes pass and sometimes fail
   - Solution: Ensure proper waiting for asynchronous operations

2. **Over-mocking**: Mocking too many dependencies
   - Solution: Use real implementations for simple dependencies

3. **Brittle Tests**: Tests that break with minor changes
   - Solution: Test behavior, not implementation details

4. **Slow Tests**: Tests that take too long to run
   - Solution: Minimize external dependencies, use mocks appropriately

## Conclusion

A comprehensive testing strategy is essential for maintaining code quality and preventing regressions. By following these guidelines, we can ensure that Trae remains stable and reliable as it evolves.