import 'package:flutter/material.dart';
import 'package:student_essentials/features/home/presentation/widgets/feature_card.dart';
import 'package:student_essentials/features/home/presentation/widgets/welcome_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WelcomeHeader(username: 'Student'),
            const SizedBox(height: 24),
            Text(
              'Essential Tools',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  FeatureCard(
                    title: 'Resume Builder',
                    icon: Icons.description,
                    color: Colors.blue.shade700,
                    onTap: () {
                      // TODO: Navigate to Resume Builder
                    },
                  ),
                  FeatureCard(
                    title: 'Document Converter',
                    icon: Icons.transform,
                    color: Colors.green.shade700,
                    onTap: () {
                      // TODO: Navigate to Document Converter
                    },
                  ),
                  FeatureCard(
                    title: 'Notes Dashboard',
                    icon: Icons.note_alt,
                    color: Colors.orange.shade700,
                    onTap: () {
                      // TODO: Navigate to Notes Dashboard
                    },
                  ),
                  FeatureCard(
                    title: 'Smart Timetable',
                    icon: Icons.calendar_today,
                    color: Colors.purple.shade700,
                    onTap: () {
                      // TODO: Navigate to Smart Timetable
                    },
                  ),
                  FeatureCard(
                    title: 'AI Assistant',
                    icon: Icons.smart_toy,
                    color: Colors.red.shade700,
                    onTap: () {
                      // TODO: Navigate to AI Assistant
                    },
                  ),
                  FeatureCard(
                    title: 'Resource Hub',
                    icon: Icons.book,
                    color: Colors.teal.shade700,
                    onTap: () {
                      // TODO: Navigate to Resource Hub
                    },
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