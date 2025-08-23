# Trae Troubleshooting Guide

## Introduction

This guide provides solutions for common issues you might encounter while using or developing the Trae Student Essentials application. If you're experiencing problems, follow the troubleshooting steps below before seeking additional support.

## Installation Issues

### Flutter SDK Not Found

**Symptoms:**
- Error messages about Flutter SDK not being found
- Commands like `flutter doctor` fail

**Solutions:**
1. Verify Flutter is installed correctly:
   ```bash
   flutter --version
   ```
2. Ensure Flutter is in your PATH:
   - Windows: Check Environment Variables
   - macOS/Linux: Check your `.bashrc`, `.zshrc`, or equivalent
3. Run Flutter doctor to identify issues:
   ```bash
   flutter doctor -v
   ```

### Dependency Resolution Failures

**Symptoms:**
- `flutter pub get` fails
- Error messages about conflicting dependencies

**Solutions:**
1. Update Flutter:
   ```bash
   flutter upgrade
   ```
2. Clear pub cache:
   ```bash
   flutter pub cache clean
   ```
3. Check `pubspec.yaml` for dependency conflicts
4. Try specifying exact versions for problematic dependencies

## Build Errors

### Android Build Failures

**Symptoms:**
- Gradle build errors
- Android SDK issues

**Solutions:**
1. Update Gradle wrapper:
   ```bash
   cd android
   ./gradlew wrapper --gradle-version=7.5
   ```
2. Check Android SDK installation:
   ```bash
   flutter doctor --android-licenses
   ```
3. Verify build.gradle configurations
4. Clean the build:
   ```bash
   flutter clean
   flutter build apk
   ```

### iOS Build Failures

**Symptoms:**
- Xcode build errors
- CocoaPods issues

**Solutions:**
1. Update CocoaPods:
   ```bash
   sudo gem install cocoapods
   ```
2. Clean Pods:
   ```bash
   cd ios
   pod deintegrate
   pod setup
   pod install
   ```
3. Check Xcode version compatibility
4. Verify signing certificates and provisioning profiles

## Runtime Issues

### App Crashes on Startup

**Symptoms:**
- App closes immediately after launch
- Error messages in console/logs

**Solutions:**
1. Check error logs:
   ```bash
   flutter run --verbose
   ```
2. Verify initialization code in `main.dart`
3. Check for null safety issues
4. Ensure all required resources (images, fonts) are available

### Performance Issues

**Symptoms:**
- Slow UI rendering
- Janky animations
- High memory usage

**Solutions:**
1. Run in profile mode to identify bottlenecks:
   ```bash
   flutter run --profile
   ```
2. Use Flutter DevTools to analyze performance:
   ```bash
   flutter pub global activate devtools
   flutter run --devtools
   ```
3. Check for unnecessary rebuilds in widget tree
4. Optimize image assets and reduce widget complexity
5. Use `const` constructors where possible

### State Management Issues

**Symptoms:**
- UI not updating when state changes
- Unexpected behavior after navigation
- Provider/Riverpod errors

**Solutions:**
1. Verify providers are properly registered
2. Check consumer widgets are correctly implemented
3. Ensure state is properly disposed when no longer needed
4. Use Flutter DevTools to inspect widget tree and state

## Feature-Specific Issues

### Resume Builder

**Symptoms:**
- Unable to save resume
- PDF export fails
- Template rendering issues

**Solutions:**
1. Check storage permissions
2. Verify PDF generation dependencies
3. Ensure template assets are correctly bundled
4. Check form validation logic

### Document Converter

**Symptoms:**
- Conversion fails
- Output file is corrupted
- Unsupported format errors

**Solutions:**
1. Verify input file format and integrity
2. Check conversion service configuration
3. Ensure required plugins are installed
4. Verify file permissions for input/output locations

### AI Assistant

**Symptoms:**
- No response from assistant
- Error messages during conversation
- Incorrect or irrelevant responses

**Solutions:**
1. Check network connectivity
2. Verify API keys and authentication
3. Check rate limiting on AI service
4. Ensure prompt formatting is correct

### Resource Hub

**Symptoms:**
- Resources not loading
- Search functionality not working
- Unable to save favorites

**Solutions:**
1. Check network connectivity
2. Verify API endpoints
3. Check local storage for favorites
4. Clear cache and retry

## Network Issues

**Symptoms:**
- API requests failing
- Timeout errors
- Connection refused errors

**Solutions:**
1. Check internet connectivity
2. Verify API endpoints in configuration
3. Check for CORS issues in web builds
4. Implement proper error handling and retry logic
5. Verify authentication tokens

## Database Issues

**Symptoms:**
- Data not persisting
- Database migration errors
- Corruption errors

**Solutions:**
1. Check database initialization code
2. Verify schema versions and migrations
3. Implement proper error handling for database operations
4. Consider clearing database and starting fresh

## Debugging Techniques

### Logging

Enable detailed logging to identify issues:

```dart
Logger.setLevel(LogLevel.debug);
Logger.debug('Detailed information: $value');
```

### Flutter DevTools

Use Flutter DevTools for comprehensive debugging:

1. Start DevTools:
   ```bash
   flutter run --devtools
   ```
2. Use the Network profiler to monitor API calls
3. Use the Performance view to identify bottlenecks
4. Inspect the Widget tree to understand rendering issues

### Debug Prints

Add strategic debug prints to trace execution flow:

```dart
void troubleshootFunction() {
  debugPrint('Starting function');
  // Function code
  debugPrint('Function completed with result: $result');
}
```

## Common Error Messages

### "Unhandled Exception: MissingPluginException"

**Cause:** Plugin not properly registered or initialized

**Solution:**
1. Restart the app completely (not hot reload)
2. Verify plugin installation in pubspec.yaml
3. Check platform-specific setup in Android/iOS folders

### "Error: Not found: 'dart:js'"

**Cause:** Attempting to use JS interop in a non-web platform

**Solution:**
1. Conditionally import JS libraries:
   ```dart
   import 'package:universal_platform/universal_platform.dart';
   
   if (UniversalPlatform.isWeb) {
     // Web-specific code
   }
   ```

### "setState() called after dispose()"

**Cause:** Attempting to update state after widget is disposed

**Solution:**
1. Add mounted checks before setState:
   ```dart
   if (mounted) {
     setState(() {
       // Update state
     });
   }
   ```
2. Cancel any active streams or futures in dispose()

## Getting Additional Help

If you've tried the troubleshooting steps above and still have issues:

1. Check the [GitHub Issues](https://github.com/yourusername/trae/issues) for similar problems
2. Search the [FAQ](./faq.md) for answers
3. Create a new issue with:
   - Detailed description of the problem
   - Steps to reproduce
   - Error messages and logs
   - Environment information (Flutter version, OS, device)
   - Screenshots or videos if applicable

## Contributing to Troubleshooting

If you've solved an issue not covered in this guide, consider contributing to the documentation:

1. Fork the repository
2. Add your solution to this troubleshooting guide
3. Submit a pull request

Your contributions help improve the experience for all Trae users!