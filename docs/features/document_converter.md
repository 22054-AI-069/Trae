# Document Converter

## Overview

The Document Converter feature allows students to convert documents between different formats, making it easier to work with various file types required for academic submissions, job applications, and other purposes.

## Features

- Convert between multiple document formats (PDF, DOCX, TXT, etc.)
- Batch conversion for multiple files
- Preserve document formatting during conversion
- Preview converted documents before saving
- Compression options for reducing file size

## User Flow

1. Select or drag-and-drop the source file(s)
2. Choose the target format
3. Configure conversion options (if applicable)
4. Initiate conversion
5. Preview the converted document
6. Save the converted file

## Implementation Details

### Screens

- **DocumentConverterScreen**: Main screen for file selection and conversion options
- **ConversionPreviewScreen**: Preview of the converted document

### Widgets

- **FileUploadArea**: Widget for selecting or dragging files
- **ConversionOptionCard**: Widget for selecting conversion type
- **FormatSelector**: Widget for choosing output format

### Services

- **ConversionService**: Handles the actual file conversion
- **FileService**: Handles file operations (read, write, etc.)

## Supported Conversions

| From | To |
|------|----|
| PDF  | DOCX, TXT, JPG |
| DOCX | PDF, TXT |
| TXT  | PDF, DOCX |
| JPG  | PDF |
| PNG  | PDF |

## Code Examples

### Converting a file

```dart
final converter = DocumentConverter();

final result = await converter.convert(
  sourceFile: File('path/to/source.docx'),
  targetFormat: 'pdf',
  options: ConversionOptions(
    preserveFormatting: true,
    quality: ConversionQuality.high,
  ),
);

if (result.success) {
  final convertedFile = result.file;
  // Use the converted file
} else {
  // Handle error
  print('Conversion failed: ${result.errorMessage}');
}
```

### Batch conversion

```dart
final converter = DocumentConverter();

final files = [
  File('path/to/file1.docx'),
  File('path/to/file2.docx'),
  File('path/to/file3.docx'),
];

final results = await converter.convertBatch(
  sourceFiles: files,
  targetFormat: 'pdf',
  options: ConversionOptions(
    preserveFormatting: true,
    quality: ConversionQuality.medium,
  ),
);

for (final result in results) {
  if (result.success) {
    // Use the converted file
    print('Converted: ${result.file.path}');
  } else {
    // Handle error
    print('Conversion failed: ${result.errorMessage}');
  }
}
```

## Future Enhancements

- Support for more file formats (PPT, XLS, etc.)
- OCR (Optical Character Recognition) for scanned documents
- Cloud-based conversion for large files
- Watermarking options
- Batch processing improvements

## Related Documentation

- [Resume Builder](./resume_builder.md) - For creating resumes that can be converted
- [Resource Hub](./resource_hub.md) - For accessing educational resources in various formats