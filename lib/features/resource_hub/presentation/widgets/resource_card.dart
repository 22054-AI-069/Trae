import 'package:flutter/material.dart';
import 'package:student_essentials/features/resource_hub/domain/models/resource.dart';

class ResourceCard extends StatelessWidget {
  final Resource resource;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  const ResourceCard({
    super.key,
    required this.resource,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImageSection(context),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildCategoryChip(context),
                      const Spacer(),
                      _buildFavoriteButton(),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    resource.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    resource.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSection(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 120,
          width: double.infinity,
          child: _buildImage(),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: _buildOpenButton(context),
        ),
      ],
    );
  }

  Widget _buildImage() {
    // For now, use a placeholder icon instead of loading actual images
    return Container(
      color: Colors.grey[200],
      child: Icon(
        _getCategoryIcon(),
        size: 48,
        color: Colors.grey[800],
      ),
    );
  }

  IconData _getCategoryIcon() {
    switch (resource.category) {
      case 'Books':
        return Icons.book;
      case 'Articles':
        return Icons.article;
      case 'Videos':
        return Icons.video_library;
      case 'Courses':
        return Icons.school;
      case 'Tools':
        return Icons.build;
      default:
        return Icons.link;
    }
  }

  Widget _buildOpenButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(0.8),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(Icons.open_in_new, size: 20),
        onPressed: onTap,
        tooltip: 'Open resource',
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        resource.category,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onPrimaryContainer,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return IconButton(
      icon: Icon(
        resource.isFavorite ? Icons.favorite : Icons.favorite_border,
        color: resource.isFavorite ? Colors.red : null,
        size: 20,
      ),
      onPressed: onFavoriteToggle,
      tooltip: resource.isFavorite ? 'Remove from favorites' : 'Add to favorites',
    );
  }
}