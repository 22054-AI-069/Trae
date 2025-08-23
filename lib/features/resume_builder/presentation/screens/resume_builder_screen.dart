import 'package:flutter/material.dart';
import 'package:student_essentials/features/resume_builder/presentation/widgets/resume_template_card.dart';

class ResumeBuilderScreen extends StatelessWidget {
  const ResumeBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Builder'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select a Template',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    ResumeTemplateCard(
                      title: 'Minimal',
                      imagePath: 'assets/images/resume_minimal.png',
                      onTap: () => _navigateToEditor(context, 'minimal'),
                    ),
                    ResumeTemplateCard(
                      title: 'Professional',
                      imagePath: 'assets/images/resume_professional.png',
                      onTap: () => _navigateToEditor(context, 'professional'),
                    ),
                    ResumeTemplateCard(
                      title: 'Creative',
                      imagePath: 'assets/images/resume_creative.png',
                      onTap: () => _navigateToEditor(context, 'creative'),
                    ),
                    ResumeTemplateCard(
                      title: 'Academic',
                      imagePath: 'assets/images/resume_academic.png',
                      onTap: () => _navigateToEditor(context, 'academic'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToEditor(BuildContext context, String templateType) {
    // TODO: Navigate to resume editor with selected template
    // context.push('/resume-builder/editor?template=$templateType');
  }
}