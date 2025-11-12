class AppConstants {
  // App Info
  static const String appName = 'BookSummary';
  static const String appVersion = '1.0.0';

  // API Endpoints (Update with your backend URL)
  static const String baseUrl = 'https://your-api-endpoint.com/api';
  static const String booksEndpoint = '/books';
  static const String reviewsEndpoint = '/reviews';
  static const String usersEndpoint = '/users';

  // SharedPreferences Keys
  static const String themeKey = 'theme_mode';
  static const String userIdKey = 'user_id';
  static const String authTokenKey = 'auth_token';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String booksCollection = 'books';
  static const String reviewsCollection = 'reviews';
  static const String historyCollection = 'history';

  // Subscription Plans
  static const String monthlyPlanId = 'monthly_premium';
  static const String yearlyPlanId = 'yearly_premium';

  // Book Categories
  static const List<String> bookCategories = [
    'Self-Help',
    'Business',
    'Psychology',
    'Science',
    'Biography',
    'Health',
    'History',
    'Philosophy',
    'Fiction',
    'Technology',
  ];

  // Error Messages
  static const String networkError = 'Network error. Please check your connection.';
  static const String authError = 'Authentication failed. Please try again.';
  static const String genericError = 'Something went wrong. Please try again.';
}
