import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:student_essentials/features/document_converter/presentation/widgets/conversion_option_card.dart';
import 'package:student_essentials/features/document_converter/presentation/widgets/file_upload_area.dart';

class DocumentConverterScreen extends StatefulWidget {
  const DocumentConverterScreen({super.key});

  @override
  State<DocumentConverterScreen> createState() => _DocumentConverterScreenState();
}

class _DocumentConverterScreenState extends State<DocumentConverterScreen> {
  PlatformFile? _selectedFile;
  String? _selectedConversionType;
  bool _isConverting = false;

  final List<Map<String, dynamic>> _conversionOptions = [
    {
      'from': 'DOCX',
      'to': 'PDF',
      'icon': Icons.picture_as_pdf,
      'color': Colors.red,
    },
    {
      'from': 'PDF',
      'to': 'DOCX',
      'icon': Icons.description,
      'color': Colors.blue,
    },
    {
      'from': 'PPTX',
      'to': 'PDF',
      'icon': Icons.picture_as_pdf,
      'color': Colors.red,
    },
    {
      'from': 'XLSX',
      'to': 'PDF',
      'icon': Icons.picture_as_pdf,
      'color': Colors.red,
    },
    {
      'from': 'JPG',
      'to': 'PDF',
      'icon': Icons.picture_as_pdf,
      'color': Colors.red,
    },
    {
      'from': 'PNG',
      'to': 'PDF',
      'icon': Icons.picture_as_pdf,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Converter'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Convert your documents',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'Select a file and conversion type',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 24),
              FileUploadArea(
                selectedFile: _selectedFile,
                onFilePicked: _pickFile,
              ),
              const SizedBox(height: 24),
              Text(
                'Conversion Type',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemCount: _conversionOptions.length,
                  itemBuilder: (context, index) {
                    final option = _conversionOptions[index];
                    final conversionType = '${option['from']} to ${option['to']}';
                    
                    return ConversionOptionCard(
                      from: option['from'],
                      to: option['to'],
                      icon: option['icon'],
                      color: option['color'],
                      isSelected: _selectedConversionType == conversionType,
                      onTap: () {
                        setState(() {
                          _selectedConversionType = conversionType;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_selectedFile != null && _selectedConversionType != null && !_isConverting)
                      ? _convertDocument
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: _isConverting
                        ? const CircularProgressIndicator()
                        : const Text('Convert Document'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx', 'pptx', 'xlsx', 'jpg', 'png'],
      );

      if (result != null) {
        setState(() {
          _selectedFile = result.files.first;
          _selectedConversionType = null; // Reset conversion type
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking file: $e')),
      );
    }
  }

  Future<void> _convertDocument() async {
    if (_selectedFile == null || _selectedConversionType == null) return;

    setState(() {
      _isConverting = true;
    });

    try {
      // TODO: Implement actual document conversion
      // Simulate conversion process
      await Future.delayed(const Duration(seconds: 2));

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Document converted successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error converting document: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isConverting = false;
        });
      }
    }
  }
}