# Resume Builder

## Overview

The Resume Builder feature allows students to create professional resumes with customizable templates. It provides an intuitive interface for entering personal information, education history, work experience, skills, and other relevant details.

## Features

- Multiple professional templates to choose from
- Section-based editor for easy organization
- Real-time preview of the resume
- Export options (PDF, DOCX)
- Save and load resume drafts

## User Flow

1. Select a resume template
2. Fill in personal information
3. Add education history
4. Add work experience
5. Add skills and other relevant sections
6. Preview the resume
7. Export or save the resume

## Implementation Details

### Screens

- **ResumeBuilderScreen**: Main screen showing available templates
- **ResumeEditorScreen**: Editor for entering resume details
- **ResumePreviewScreen**: Preview of the final resume

### Models

- **Resume**: Main model containing all resume data
- **Education**: Model for education entries
- **Experience**: Model for work experience entries
- **Skill**: Model for skills

### Services

- **ResumeService**: Handles saving and loading resumes
- **PDFService**: Handles exporting to PDF
- **DOCXService**: Handles exporting to DOCX

## Code Examples

### Creating a new resume

```dart
final resume = Resume(
  personalInfo: PersonalInfo(
    name: 'John Doe',
    email: 'john.doe@example.com',
    phone: '+1 234 567 890',
    address: '123 Main St, City, Country',
    linkedIn: 'linkedin.com/in/johndoe',
  ),
  educationList: [],
  experienceList: [],
  skillsList: [],
);
```

### Adding an education entry

```dart
resume.educationList.add(
  Education(
    institution: 'University of Example',
    degree: 'Bachelor of Science in Computer Science',
    startDate: DateTime(2018, 9),
    endDate: DateTime(2022, 6),
    description: 'Graduated with honors. GPA: 3.8/4.0',
  ),
);
```

### Adding a work experience entry

```dart
resume.experienceList.add(
  Experience(
    company: 'Tech Company Inc.',
    position: 'Software Developer Intern',
    startDate: DateTime(2021, 6),
    endDate: DateTime(2021, 8),
    description: 'Developed and maintained web applications using React and Node.js.',
    achievements: [
      'Implemented a feature that improved load times by 30%',
      'Collaborated with a team of 5 developers',
    ],
  ),
);
```

## Future Enhancements

- AI-powered resume suggestions
- ATS (Applicant Tracking System) optimization
- Integration with job search platforms
- More template options
- Cover letter builder

## Related Documentation

- [Document Converter](./document_converter.md) - For converting resume formats
- [AI Assistant](./ai_assistant.md) - For getting help with resume content