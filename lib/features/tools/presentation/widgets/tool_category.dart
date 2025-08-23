import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ToolCategory extends StatelessWidget {
  final String title;
  final List<ToolItem> tools;

  const ToolCategory({
    super.key,
    required this.title,
    required this.tools,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ...tools.map((tool) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ToolItemCard(tool: tool),
            )),
      ],
    );
  }
}

class ToolItem {
  final String name;
  final String description;
  final IconData icon;
  final String route;

  const ToolItem({
    required this.name,
    required this.description,
    required this.icon,
    required this.route,
  });
}

class ToolItemCard extends StatelessWidget {
  final ToolItem tool;

  const ToolItemCard({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // TODO: Implement navigation to the tool
          // context.go(tool.route);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  tool.icon,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tool.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tool.description,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}