import 'package:flutter/material.dart';
import '../../data/history_model.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<HistoryItem> _historyItems = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadHistory();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);

    try {
      // TODO: Fetch history from Firebase/API
      // final history = await HistoryRepository().getUserHistory();

      // Mock data
      await Future.delayed(const Duration(seconds: 1));
      _historyItems = _getMockHistory();

      setState(() => _isLoading = false);
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load history: $e')),
        );
      }
    }
  }

  List<HistoryItem> _getMockHistory() {
    return [
      HistoryItem(
        id: '1',
        userId: 'user1',
        bookId: '1',
        bookTitle: 'Atomic Habits',
        bookCoverUrl: 'https://via.placeholder.com/300x450',
        type: HistoryType.viewed,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      HistoryItem(
        id: '2',
        userId: 'user1',
        bookId: '2',
        bookTitle: 'Thinking, Fast and Slow',
        bookCoverUrl: 'https://via.placeholder.com/300x450',
        type: HistoryType.listened,
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
        progressSeconds: 1800,
      ),
      HistoryItem(
        id: '3',
        userId: 'user1',
        bookId: '3',
        bookTitle: 'The Lean Startup',
        bookCoverUrl: 'https://via.placeholder.com/300x450',
        type: HistoryType.watched,
        timestamp: DateTime.now().subtract(const Duration(days: 3)),
        progressSeconds: 600,
      ),
      HistoryItem(
        id: '4',
        userId: 'user1',
        bookId: '1',
        bookTitle: 'Atomic Habits',
        bookCoverUrl: 'https://via.placeholder.com/300x450',
        type: HistoryType.reviewed,
        timestamp: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }

  List<HistoryItem> _filterByType(HistoryType? type) {
    if (type == null) return _historyItems;
    return _historyItems.where((item) => item.type == type).toList();
  }

  Widget _buildHistoryList(HistoryType? filterType) {
    final filteredItems = _filterByType(filterType);

    if (filteredItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No history yet',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        return _buildHistoryCard(filteredItems[index]);
      },
    );
  }

  Widget _buildHistoryCard(HistoryItem item) {
    IconData typeIcon;
    String typeLabel;
    Color typeColor;

    switch (item.type) {
      case HistoryType.viewed:
        typeIcon = Icons.visibility;
        typeLabel = 'Viewed';
        typeColor = Colors.blue;
        break;
      case HistoryType.listened:
        typeIcon = Icons.headphones;
        typeLabel = 'Listened';
        typeColor = Colors.green;
        break;
      case HistoryType.watched:
        typeIcon = Icons.play_circle;
        typeLabel = 'Watched';
        typeColor = Colors.orange;
        break;
      case HistoryType.reviewed:
        typeIcon = Icons.rate_review;
        typeLabel = 'Reviewed';
        typeColor = Colors.purple;
        break;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            item.bookCoverUrl,
            width: 60,
            height: 80,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 60,
                height: 80,
                color: Colors.grey[300],
                child: const Icon(Icons.book),
              );
            },
          ),
        ),
        title: Text(
          item.bookTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(typeIcon, size: 16, color: typeColor),
                const SizedBox(width: 4),
                Text(typeLabel, style: TextStyle(color: typeColor)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              _formatTimestamp(item.timestamp),
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            if (item.progressSeconds != null)
              Text(
                'Progress: ${_formatDuration(item.progressSeconds!)}',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // TODO: Navigate to book details
          // Navigator.pushNamed(context, '/book-details', arguments: item.bookId);
        },
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final minutes = duration.inMinutes;
    final remainingSeconds = duration.inSeconds % 60;
    return '${minutes}m ${remainingSeconds}s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Viewed'),
            Tab(text: 'Listened'),
            Tab(text: 'Watched'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadHistory,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildHistoryList(null),
                  _buildHistoryList(HistoryType.viewed),
                  _buildHistoryList(HistoryType.listened),
                  _buildHistoryList(HistoryType.watched),
                ],
              ),
            ),
    );
  }
}
