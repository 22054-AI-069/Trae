import 'package:flutter/material.dart';
import 'package:student_essentials/features/resource_hub/domain/models/resource.dart';
import 'package:student_essentials/features/resource_hub/presentation/widgets/resource_card.dart';
import 'package:student_essentials/features/resource_hub/presentation/widgets/resource_filter_chip.dart';

class ResourceHubScreen extends StatefulWidget {
  const ResourceHubScreen({super.key});

  @override
  State<ResourceHubScreen> createState() => _ResourceHubScreenState();
}

class _ResourceHubScreenState extends State<ResourceHubScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<Resource> _resources = [];
  List<Resource> _filteredResources = [];

  final List<String> _categories = [
    'All',
    'Books',
    'Articles',
    'Videos',
    'Courses',
    'Tools',
  ];

  @override
  void initState() {
    super.initState();
    _loadDummyResources();
    _filteredResources = _resources;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadDummyResources() {
    _resources = [
      Resource(
        id: '1',
        title: 'Introduction to Algorithms',
        description: 'Comprehensive textbook covering a broad range of algorithms',
        url: 'https://example.com/algorithms',
        imageUrl: 'assets/images/resource_algorithms.jpg',
        category: 'Books',
        isFavorite: true,
      ),
      Resource(
        id: '2',
        title: 'Machine Learning Crash Course',
        description: 'Google\'s fast-paced, practical introduction to machine learning',
        url: 'https://developers.google.com/machine-learning/crash-course',
        imageUrl: 'assets/images/resource_ml.jpg',
        category: 'Courses',
        isFavorite: false,
      ),
      Resource(
        id: '3',
        title: 'The Future of AI in Education',
        description: 'Research article on how AI is transforming education',
        url: 'https://example.com/ai-education',
        imageUrl: 'assets/images/resource_ai.jpg',
        category: 'Articles',
        isFavorite: false,
      ),
      Resource(
        id: '4',
        title: 'Data Structures Visualized',
        description: 'Interactive visualizations of common data structures',
        url: 'https://visualgo.net/',
        imageUrl: 'assets/images/resource_datastructures.jpg',
        category: 'Tools',
        isFavorite: true,
      ),
      Resource(
        id: '5',
        title: 'Understanding Neural Networks',
        description: 'Video series explaining neural networks from basics to advanced concepts',
        url: 'https://example.com/neural-networks',
        imageUrl: 'assets/images/resource_neural.jpg',
        category: 'Videos',
        isFavorite: false,
      ),
    ];
  }

  void _filterResources() {
    final searchQuery = _searchController.text.toLowerCase();
    setState(() {
      _filteredResources = _resources.where((resource) {
        final matchesCategory = _selectedCategory == 'All' || resource.category == _selectedCategory;
        final matchesSearch = resource.title.toLowerCase().contains(searchQuery) ||
            resource.description.toLowerCase().contains(searchQuery);
        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resource Hub'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => _showFavorites(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search resources...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _filterResources();
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (_) => _filterResources(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ResourceFilterChip(
                        label: category,
                        isSelected: _selectedCategory == category,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                          _filterResources();
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _filteredResources.isEmpty
                    ? _buildEmptyState()
                    : _buildResourceGrid(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewResource,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.menu_book,
            size: 64,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No resources found',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'Try a different search or category',
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResourceGrid() {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: _filteredResources.length,
      itemBuilder: (context, index) {
        final resource = _filteredResources[index];
        return ResourceCard(
          resource: resource,
          onTap: () => _openResource(resource),
          onFavoriteToggle: () => _toggleFavorite(resource),
        );
      },
    );
  }

  void _showFavorites() {
    setState(() {
      if (_selectedCategory == 'Favorites') {
        _selectedCategory = 'All';
      } else {
        _selectedCategory = 'Favorites';
        _filteredResources = _resources.where((resource) => resource.isFavorite).toList();
        return;
      }
      _filterResources();
    });
  }

  void _toggleFavorite(Resource resource) {
    setState(() {
      final index = _resources.indexWhere((r) => r.id == resource.id);
      if (index != -1) {
        _resources[index] = _resources[index].copyWith(isFavorite: !_resources[index].isFavorite);
        
        // Update filtered resources
        final filteredIndex = _filteredResources.indexWhere((r) => r.id == resource.id);
        if (filteredIndex != -1) {
          _filteredResources[filteredIndex] = _filteredResources[filteredIndex].copyWith(
            isFavorite: !_filteredResources[filteredIndex].isFavorite,
          );
        }
        
        // If we're viewing favorites, remove non-favorites
        if (_selectedCategory == 'Favorites') {
          _filteredResources = _filteredResources.where((r) => r.isFavorite).toList();
        }
      }
    });
  }

  void _openResource(Resource resource) {
    // TODO: Open resource URL or navigate to detail screen
    // launchUrl(Uri.parse(resource.url));
  }

  void _addNewResource() {
    // TODO: Navigate to resource creation screen
    // context.push('/resources/create');
  }
}