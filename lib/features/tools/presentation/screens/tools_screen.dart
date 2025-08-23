import 'package:flutter/material.dart';
import 'package:student_essentials/features/tools/presentation/widgets/tool_category.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tools',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Boost your productivity with these tools',
              style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: const [
                  ToolCategory(
                    title: 'Document Tools',
                    tools: [
                      ToolItem(
                        name: 'Resume Builder',
                        description: 'Create professional resumes',
                        icon: Icons.description,
                        route: '/resume-builder',
                      ),
                      ToolItem(
                        name: 'Document Converter',
                        description: 'Convert between document formats',
                        icon: Icons.transform,
                        route: '/document-converter',
                      ),
                      ToolItem(
                        name: 'Notes Dashboard',
                        description: 'Organize and manage your notes',
                        icon: Icons.note_alt,
                        route: '/notes',
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  ToolCategory(
                    title: 'Planning Tools',
                    tools: [
                      ToolItem(
                        name: 'Smart Timetable',
                        description: 'Organize your schedule efficiently',
                        icon: Icons.calendar_today,
                        route: '/timetable',
                      ),
                      ToolItem(
                        name: 'Task Manager',
                        description: 'Track and manage your tasks',
                        icon: Icons.task_alt,
                        route: '/tasks',
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  ToolCategory(
                    title: 'AI Tools',
                    tools: [
                      ToolItem(
                        name: 'AI Assistant',
                        description: 'Get help with your assignments',
                        icon: Icons.smart_toy,
                        route: '/ai-assistant',
                      ),
                      ToolItem(
                        name: 'Ask Doubts',
                        description: 'Get answers to your questions',
                        icon: Icons.question_answer,
                        route: '/ask-doubts',
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  ToolCategory(
                    title: 'Resources',
                    tools: [
                      ToolItem(
                        name: 'Resource Hub',
                        description: 'Access educational resources',
                        icon: Icons.book,
                        route: '/resources',
                      ),
                      ToolItem(
                        name: 'College Social',
                        description: 'Connect with your college community',
                        icon: Icons.people,
                        route: '/social',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}