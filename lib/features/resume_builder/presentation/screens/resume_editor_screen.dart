import 'package:flutter/material.dart';
import 'package:student_essentials/features/resume_builder/presentation/widgets/resume_section.dart';

class ResumeEditorScreen extends StatefulWidget {
  final String templateType;

  const ResumeEditorScreen({super.key, required this.templateType});

  @override
  State<ResumeEditorScreen> createState() => _ResumeEditorScreenState();
}

class _ResumeEditorScreenState extends State<ResumeEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Personal Information
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _summaryController = TextEditingController();
  
  // Education
  final List<Map<String, TextEditingController>> _educationList = [
    {
      'institution': TextEditingController(),
      'degree': TextEditingController(),
      'field': TextEditingController(),
      'startDate': TextEditingController(),
      'endDate': TextEditingController(),
      'gpa': TextEditingController(),
    }
  ];
  
  // Experience
  final List<Map<String, TextEditingController>> _experienceList = [
    {
      'company': TextEditingController(),
      'position': TextEditingController(),
      'startDate': TextEditingController(),
      'endDate': TextEditingController(),
      'description': TextEditingController(),
    }
  ];
  
  // Skills
  final List<TextEditingController> _skillsList = [TextEditingController()];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _summaryController.dispose();
    
    for (var education in _educationList) {
      education.values.forEach((controller) => controller.dispose());
    }
    
    for (var experience in _experienceList) {
      experience.values.forEach((controller) => controller.dispose());
    }
    
    for (var skill in _skillsList) {
      skill.dispose();
    }
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.templateType.capitalize()} Resume'),
        actions: [
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: _previewResume,
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveResume,
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            ResumeSection(
              title: 'Personal Information',
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Full Name'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: 'Phone'),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(labelText: 'Address'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _summaryController,
                  decoration: const InputDecoration(labelText: 'Professional Summary'),
                  maxLines: 3,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildEducationSection(),
            const SizedBox(height: 24),
            _buildExperienceSection(),
            const SizedBox(height: 24),
            _buildSkillsSection(),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _generateResume,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12.0),
                child: Text('Generate Resume'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationSection() {
    return ResumeSection(
      title: 'Education',
      children: [
        ..._educationList.asMap().entries.map((entry) {
          final index = entry.key;
          final education = entry.value;
          
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (index > 0) const Divider(height: 32),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Education ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (_educationList.length > 1)
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _removeEducation(index),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: education['institution'],
                decoration: const InputDecoration(labelText: 'Institution'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: education['degree'],
                decoration: const InputDecoration(labelText: 'Degree'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: education['field'],
                decoration: const InputDecoration(labelText: 'Field of Study'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: education['startDate'],
                      decoration: const InputDecoration(labelText: 'Start Date'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: education['endDate'],
                      decoration: const InputDecoration(labelText: 'End Date'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: education['gpa'],
                decoration: const InputDecoration(labelText: 'GPA'),
                keyboardType: TextInputType.number,
              ),
            ],
          );
        }).toList(),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: _addEducation,
          icon: const Icon(Icons.add),
          label: const Text('Add Education'),
        ),
      ],
    );
  }

  Widget _buildExperienceSection() {
    return ResumeSection(
      title: 'Experience',
      children: [
        ..._experienceList.asMap().entries.map((entry) {
          final index = entry.key;
          final experience = entry.value;
          
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (index > 0) const Divider(height: 32),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Experience ${index + 1}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  if (_experienceList.length > 1)
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _removeExperience(index),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: experience['company'],
                decoration: const InputDecoration(labelText: 'Company'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: experience['position'],
                decoration: const InputDecoration(labelText: 'Position'),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: experience['startDate'],
                      decoration: const InputDecoration(labelText: 'Start Date'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: experience['endDate'],
                      decoration: const InputDecoration(labelText: 'End Date'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: experience['description'],
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
            ],
          );
        }).toList(),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: _addExperience,
          icon: const Icon(Icons.add),
          label: const Text('Add Experience'),
        ),
      ],
    );
  }

  Widget _buildSkillsSection() {
    return ResumeSection(
      title: 'Skills',
      children: [
        ..._skillsList.asMap().entries.map((entry) {
          final index = entry.key;
          final skill = entry.value;
          
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: skill,
                    decoration: InputDecoration(labelText: 'Skill ${index + 1}'),
                  ),
                ),
                if (_skillsList.length > 1)
                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => _removeSkill(index),
                  ),
              ],
            ),
          );
        }).toList(),
        OutlinedButton.icon(
          onPressed: _addSkill,
          icon: const Icon(Icons.add),
          label: const Text('Add Skill'),
        ),
      ],
    );
  }

  void _addEducation() {
    setState(() {
      _educationList.add({
        'institution': TextEditingController(),
        'degree': TextEditingController(),
        'field': TextEditingController(),
        'startDate': TextEditingController(),
        'endDate': TextEditingController(),
        'gpa': TextEditingController(),
      });
    });
  }

  void _removeEducation(int index) {
    setState(() {
      final education = _educationList.removeAt(index);
      education.values.forEach((controller) => controller.dispose());
    });
  }

  void _addExperience() {
    setState(() {
      _experienceList.add({
        'company': TextEditingController(),
        'position': TextEditingController(),
        'startDate': TextEditingController(),
        'endDate': TextEditingController(),
        'description': TextEditingController(),
      });
    });
  }

  void _removeExperience(int index) {
    setState(() {
      final experience = _experienceList.removeAt(index);
      experience.values.forEach((controller) => controller.dispose());
    });
  }

  void _addSkill() {
    setState(() {
      _skillsList.add(TextEditingController());
    });
  }

  void _removeSkill(int index) {
    setState(() {
      final skill = _skillsList.removeAt(index);
      skill.dispose();
    });
  }

  void _generateResume() {
    if (_formKey.currentState!.validate()) {
      // TODO: Generate resume PDF
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Generating resume...')),
      );
    }
  }

  void _previewResume() {
    if (_formKey.currentState!.validate()) {
      // TODO: Show resume preview
    }
  }

  void _saveResume() {
    if (_formKey.currentState!.validate()) {
      // TODO: Save resume data
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Resume saved')),
      );
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}