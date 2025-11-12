# 📚 BookSummary App

A Flutter-based book summary and review app similar to **Headway** or **Blinkist**. Users can browse book summaries, listen to audio, watch video summaries, write reviews, and track their reading history.

---

## ✨ Features

- **Authentication**
  - Email/password login
  - Google Sign-In
  - Firebase Authentication

- **Book Catalog**
  - Browse books by category
  - Search by title or author
  - Grid view with book covers
  - Filter by genre

- **Book Details**
  - View book summaries
  - Audio player with playback controls
  - Video player for video summaries
  - Star ratings and reviews
  - Premium content support

- **User Reviews**
  - Write text reviews
  - Rate books (1-5 stars)
  - View all reviews for a book

- **History Tracking**
  - Track viewed books
  - Track listened/watched content
  - Progress tracking for audio/video

- **Subscription & Payments**
  - Monthly and yearly plans
  - RevenueCat integration
  - Premium content access
  - Restore purchases

- **Theme Support**
  - Light/Dark mode
  - Persistent theme preference
  - Material Design 3

---

## 🏗️ Project Structure

```
lib/
├── main.dart                        # App entry point
├── core/
│   ├── theme/
│   │   └── app_theme.dart          # Theme configuration
│   ├── utils/
│   │   └── constants.dart          # App constants
│   └── widgets/                     # Shared widgets
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   └── user_model.dart     # User model
│   │   └── presentation/
│   │       └── screens/
│   │           ├── login_screen.dart
│   │           └── signup_screen.dart
│   │
│   ├── books/
│   │   ├── data/
│   │   │   ├── models/
│   │   │   │   └── book_model.dart # Book model
│   │   │   └── repositories/       # Data repositories
│   │   └── presentation/
│   │       ├── screens/
│   │       │   ├── books_list_screen.dart
│   │       │   └── book_details_screen.dart
│   │       └── widgets/
│   │           ├── book_card.dart
│   │           ├── audio_player_widget.dart
│   │           └── video_player_widget.dart
│   │
│   ├── reviews/
│   │   ├── data/
│   │   │   └── models/
│   │   │       └── review_model.dart
│   │   └── presentation/
│   │       ├── screens/
│   │       │   └── reviews_screen.dart
│   │       └── widgets/
│   │           └── review_card.dart
│   │
│   ├── history/
│   │   ├── data/
│   │   │   └── history_model.dart
│   │   └── presentation/
│   │       └── screens/
│   │           └── history_screen.dart
│   │
│   └── subscription/
│       └── presentation/
│           └── screens/
│               └── subscription_screen.dart
│
└── services/
    ├── firebase_service.dart       # Firebase auth
    ├── audio_service.dart          # Audio player
    ├── video_service.dart          # Video player
    └── payment_service.dart        # RevenueCat/Stripe
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK
- iOS/Android development environment
- Firebase project
- RevenueCat account (for subscriptions)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd book_summary_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**

   a. Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)

   b. Add iOS and Android apps to your Firebase project

   c. Download configuration files:
      - `google-services.json` for Android → `android/app/`
      - `GoogleService-Info.plist` for iOS → `ios/Runner/`

   d. Enable Authentication methods in Firebase Console:
      - Email/Password
      - Google Sign-In

   e. Set up Firestore Database with collections:
      - `users`
      - `books`
      - `reviews`
      - `history`

4. **RevenueCat Setup (for subscriptions)**

   a. Create an account at [revenuecat.com](https://www.revenuecat.com)

   b. Configure your app in RevenueCat dashboard

   c. Add your API key to `lib/services/payment_service.dart`:
      ```dart
      static const String revenueCatApiKey = 'YOUR_REVENUECAT_API_KEY';
      ```

   d. Create subscription products in App Store Connect / Google Play Console

   e. Link products to RevenueCat

5. **Configure Backend API (Optional)**

   If using a custom backend, update the API endpoint in `lib/core/utils/constants.dart`:
   ```dart
   static const String baseUrl = 'https://your-api-endpoint.com/api';
   ```

6. **Run the app**
   ```bash
   flutter run
   ```

---

## 📦 Key Dependencies

| Package | Purpose |
|---------|---------|
| `firebase_core` | Firebase initialization |
| `firebase_auth` | Authentication |
| `cloud_firestore` | Cloud database |
| `google_sign_in` | Google authentication |
| `just_audio` | Audio playback |
| `video_player` | Video playback |
| `purchases_flutter` | RevenueCat subscriptions |
| `shared_preferences` | Local storage |
| `provider` | State management |
| `http` / `dio` | API calls |

---

## 🔧 Configuration

### Update Firebase Configuration

Uncomment Firebase initialization in `lib/main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();  // Uncomment this
  runApp(const BookSummaryApp());
}
```

### Implement Services

The following services have placeholder implementations that need to be completed:

1. **FirebaseAuthService** (`lib/services/firebase_service.dart`)
   - Uncomment Firebase code
   - Implement authentication methods

2. **AudioService** (`lib/services/audio_service.dart`)
   - Uncomment just_audio code
   - Implement playback controls

3. **VideoService** (`lib/services/video_service.dart`)
   - Uncomment video_player code
   - Implement video controls

4. **PaymentService** (`lib/services/payment_service.dart`)
   - Uncomment RevenueCat code
   - Add your API key
   - Implement subscription logic

---

## 🎨 Customization

### Change Theme Colors

Edit `lib/core/theme/app_theme.dart`:
```dart
static const Color _lightPrimaryColor = Color(0xFF6750A4);
static const Color _lightSecondaryColor = Color(0xFF625B71);
```

### Add Book Categories

Edit `lib/core/utils/constants.dart`:
```dart
static const List<String> bookCategories = [
  'Self-Help',
  'Business',
  // Add more categories
];
```

---

## 🧪 Testing

Run tests:
```bash
flutter test
```

---

## 📱 Building for Production

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

---

## 🚧 TODO / Next Steps

- [ ] Implement Firebase Authentication
- [ ] Set up Firestore rules and indexes
- [ ] Integrate just_audio for audio playback
- [ ] Integrate video_player for video playback
- [ ] Connect to backend API or mock data service
- [ ] Implement RevenueCat subscriptions
- [ ] Add offline support with local caching
- [ ] Implement bookmarks/favorites
- [ ] Add social sharing features
- [ ] Create onboarding screens
- [ ] Add push notifications
- [ ] Implement search with filters
- [ ] Add user profile management
- [ ] Write unit and widget tests
- [ ] Set up CI/CD pipeline

---

## 📄 License

This project is licensed under the MIT License.

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## 📞 Support

For questions or issues, please open an issue on GitHub.

---

## 🙏 Acknowledgments

- Inspired by **Headway** and **Blinkist**
- Built with Flutter and Firebase
- Uses Material Design 3

---

**Happy Coding! 📚✨**
