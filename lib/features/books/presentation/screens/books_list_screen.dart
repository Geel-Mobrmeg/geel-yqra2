import 'package:flutter/material.dart';
import '../../data/models/book_model.dart';
import '../widgets/book_card.dart';

class BooksListScreen extends StatefulWidget {
  const BooksListScreen({super.key});

  @override
  State<BooksListScreen> createState() => _BooksListScreenState();
}

class _BooksListScreenState extends State<BooksListScreen> {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  bool _isLoading = false;
  List<Book> _books = [];

  final List<String> _categories = [
    'All',
    'Self-Help',
    'Business',
    'Psychology',
    'Science',
    'Biography',
    'Health',
    'History',
    'Philosophy',
    'Technology',
  ];

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    setState(() => _isLoading = true);

    try {
      // TODO: Implement API call to fetch books
      // final books = await BookRepository().getBooks(
      //   category: _selectedCategory != 'All' ? _selectedCategory : null,
      //   searchQuery: _searchQuery.isNotEmpty ? _searchQuery : null,
      // );

      // Mock data for demonstration
      await Future.delayed(const Duration(seconds: 1));
      _books = _getMockBooks();

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load books: $e')),
        );
      }
    }
  }

  List<Book> _getMockBooks() {
    return [
      Book(
        id: '1',
        title: 'Atomic Habits',
        author: 'James Clear',
        category: 'Self-Help',
        coverUrl: 'https://via.placeholder.com/300x450',
        description: 'An Easy & Proven Way to Build Good Habits & Break Bad Ones',
        summaryText: 'Key insights on habit formation...',
        rating: 4.8,
        ratingCount: 1250,
        isPremium: false,
      ),
      Book(
        id: '2',
        title: 'Thinking, Fast and Slow',
        author: 'Daniel Kahneman',
        category: 'Psychology',
        coverUrl: 'https://via.placeholder.com/300x450',
        description: 'The two systems that drive the way we think',
        summaryText: 'Explores dual process theory...',
        rating: 4.6,
        ratingCount: 890,
        isPremium: true,
      ),
      Book(
        id: '3',
        title: 'The Lean Startup',
        author: 'Eric Ries',
        category: 'Business',
        coverUrl: 'https://via.placeholder.com/300x450',
        description: 'How Today\'s Entrepreneurs Use Continuous Innovation',
        summaryText: 'Methodology for developing businesses...',
        rating: 4.5,
        ratingCount: 720,
        isPremium: false,
      ),
    ];
  }

  List<Book> get _filteredBooks {
    return _books.where((book) {
      final matchesCategory = _selectedCategory == 'All' ||
          book.category == _selectedCategory;
      final matchesSearch = _searchQuery.isEmpty ||
          book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Summaries'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search books or authors...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          setState(() => _searchQuery = '');
                          _loadBooks();
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
            ),
          ),

          // Category Filter
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                      _loadBooks();
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Books Grid
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredBooks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.book_outlined,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No books found',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: _filteredBooks.length,
                        itemBuilder: (context, index) {
                          return BookCard(book: _filteredBooks[index]);
                        },
                      ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: 'Premium',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              // Already on home
              break;
            case 1:
              Navigator.pushNamed(context, '/history');
              break;
            case 2:
              Navigator.pushNamed(context, '/subscription');
              break;
            case 3:
              Navigator.pushNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }
}
