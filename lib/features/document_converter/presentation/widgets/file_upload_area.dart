import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class FileUploadArea extends StatelessWidget {
  final PlatformFile? selectedFile;
  final VoidCallback onFilePicked;

  const FileUploadArea({
    super.key,
    required this.selectedFile,
    required this.onFilePicked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          if (selectedFile == null) ...[  
            Icon(
              Icons.upload_file,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Drag and drop your file here',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Supported formats: PDF, DOCX, PPTX, XLSX, JPG, PNG',
              style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onFilePicked,
              icon: const Icon(Icons.file_upload),
              label: const Text('Browse Files'),
            ),
          ] else ...[  
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _getFileIcon(selectedFile!.extension ?? ''),
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedFile!.name,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_formatFileSize(selectedFile!.size)} • ${selectedFile!.extension?.toUpperCase() ?? 'Unknown'}',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    // Clear selected file
                    onFilePicked();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onFilePicked,
              icon: const Icon(Icons.file_upload),
              label: const Text('Change File'),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getFileIcon(String extension) {
    switch (extension.toLowerCase()) {
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'docx':
        return Icons.description;
      case 'pptx':
        return Icons.slideshow;
      case 'xlsx':
        return Icons.table_chart;
      case 'jpg':
      case 'jpeg':
      case 'png':
        return Icons.image;
      default:
        return Icons.insert_drive_file;
    }
  }

  String _formatFileSize(int size) {
    const int kb = 1024;
    const int mb = kb * 1024;
    
    if (size < kb) {
      return '$size B';
    } else if (size < mb) {
      return '${(size / kb).toStringAsFixed(2)} KB';
    } else {
      return '${(size / mb).toStringAsFixed(2)} MB';
    }
  }
}