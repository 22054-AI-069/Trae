import 'package:flutter/material.dart';
import 'package:student_essentials/features/notes/domain/models/note.dart';
import 'package:student_essentials/features/notes/presentation/widgets/note_card.dart';
import 'package:student_essentials/features/notes/presentation/widgets/notes_filter_chip.dart';

class NotesDashboardScreen extends StatefulWidget {
  const NotesDashboardScreen({super.key});

  @override
  State<NotesDashboardScreen> createState() => _NotesDashboardScreenState();
}

class _NotesDashboardScreenState extends State<NotesDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];

  final List<String> _categories = [
    'All',
    'Lectures',
    'Assignments',
    'Projects',
    'Exams',
    'Personal',
  ];

  @override
  void initState() {
    super.initState();
    // TODO: Fetch notes from database
    _loadDummyNotes();
    _filteredNotes = _notes;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadDummyNotes() {
    _notes = [
      Note(
        id: '1',
        title: 'Data Structures Lecture',
        content: 'Binary trees, heaps, and graph algorithms...',
        category: 'Lectures',
        color: Colors.blue.value,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Note(
        id: '2',
        title: 'AI Project Ideas',
        content: 'Potential project ideas for the AI course...',
        category: 'Projects',
        color: Colors.green.value,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Note(
        id: '3',
        title: 'Database Assignment',
        content: 'SQL queries and database design tasks...',
        category: 'Assignments',
        color: Colors.orange.value,
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
        updatedAt: DateTime.now().subtract(const Duration(days: 7)),
      ),
      Note(
        id: '4',
        title: 'Midterm Exam Prep',
        content: 'Topics to review for the midterm exam...',
        category: 'Exams',
        color: Colors.red.value,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now().subtract(const Duration(days: 8)),
      ),
      Note(
        id: '5',
        title: 'Shopping List',
        content: 'Items to buy: notebooks, pens, highlighters...',
        category: 'Personal',
        color: Colors.purple.value,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  void _filterNotes() {
    final searchQuery = _searchController.text.toLowerCase();
    setState(() {
      _filteredNotes = _notes.where((note) {
        final matchesCategory = _selectedCategory == 'All' || note.category == _selectedCategory;
        final matchesSearch = note.title.toLowerCase().contains(searchQuery) ||
            note.content.toLowerCase().contains(searchQuery);
        return matchesCategory && matchesSearch;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes Dashboard'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.sort),
            onPressed: _showSortOptions,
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
                  hintText: 'Search notes...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      _filterNotes();
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (_) => _filterNotes(),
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
                      child: NotesFilterChip(
                        label: category,
                        isSelected: _selectedCategory == category,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = category;
                          });
                          _filterNotes();
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _filteredNotes.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.note_alt_outlined,
                              size: 64,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No notes found',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Create a new note to get started',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.8,
                        ),
                        itemCount: _filteredNotes.length,
                        itemBuilder: (context, index) {
                          final note = _filteredNotes[index];
                          return NoteCard(
                            note: note,
                            onTap: () => _navigateToNoteDetail(note),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewNote,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.sort_by_alpha),
                title: const Text('Title (A-Z)'),
                onTap: () {
                  setState(() {
                    _filteredNotes.sort((a, b) => a.title.compareTo(b.title));
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.sort_by_alpha),
                title: const Text('Title (Z-A)'),
                onTap: () {
                  setState(() {
                    _filteredNotes.sort((a, b) => b.title.compareTo(a.title));
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Date (Newest First)'),
                onTap: () {
                  setState(() {
                    _filteredNotes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Date (Oldest First)'),
                onTap: () {
                  setState(() {
                    _filteredNotes.sort((a, b) => a.updatedAt.compareTo(b.updatedAt));
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _navigateToNoteDetail(Note note) {
    // TODO: Navigate to note detail screen
    // context.push('/notes/${note.id}');
  }

  void _createNewNote() {
    // TODO: Navigate to note creation screen
    // context.push('/notes/create');
  }
}