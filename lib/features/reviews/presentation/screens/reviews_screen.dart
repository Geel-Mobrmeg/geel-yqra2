import 'package:flutter/material.dart';
import '../../data/models/review_model.dart';
import '../widgets/review_card.dart';

class ReviewsScreen extends StatefulWidget {
  final String bookId;
  final String bookTitle;

  const ReviewsScreen({
    super.key,
    required this.bookId,
    required this.bookTitle,
  });

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  List<Review> _reviews = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    setState(() => _isLoading = true);

    try {
      // TODO: Fetch reviews from API
      // final reviews = await ReviewRepository().getReviewsForBook(widget.bookId);

      // Mock data
      await Future.delayed(const Duration(seconds: 1));
      _reviews = _getMockReviews();

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load reviews: $e')),
        );
      }
    }
  }

  List<Review> _getMockReviews() {
    return [
      Review(
        id: '1',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: null,
        bookId: widget.bookId,
        reviewText:
            'Excellent book! The summary really captures the essence of the original work.',
        rating: 5,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Review(
        id: '2',
        userId: 'user2',
        userName: 'Jane Smith',
        userPhotoUrl: null,
        bookId: widget.bookId,
        reviewText:
            'Great insights and well-structured. Highly recommended for anyone looking to learn quickly.',
        rating: 4,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Review(
        id: '3',
        userId: 'user3',
        userName: 'Mike Johnson',
        userPhotoUrl: null,
        bookId: widget.bookId,
        reviewText:
            'Good summary but I wish it covered more details about the implementation strategies.',
        rating: 3,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.bookTitle} - Reviews'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _reviews.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.rate_review_outlined,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No reviews yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Be the first to review this book',
                        style: TextStyle(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _loadReviews,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _reviews.length,
                    itemBuilder: (context, index) {
                      return ReviewCard(review: _reviews[index]);
                    },
                  ),
                ),
    );
  }
}
