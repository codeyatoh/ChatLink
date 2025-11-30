# ChatLink

A Flutter-based anonymous chat application that connects strangers with similar interests for real-time conversations.

## 🎯 What is ChatLink?

ChatLink is a mobile/web application that matches users with random strangers who share similar interests. Users can:

- Start instant conversations with strangers
- Set preferences (interests, age range)
- Chat with AI-powered contextual responses
- Skip or report conversations
- Enjoy a clean, minimalist UI with smooth animations

## 🛠️ Tech Stack

### Framework

- **Flutter** (^3.10.0) - Cross-platform UI framework
- **Dart** - Programming language

### Key Dependencies

- **google_fonts** (^6.2.1) - Poppins & Caveat fonts
- **lucide_icons** (^0.257.0) - Icon library
- **flutter_svg** (^2.0.10+1) - SVG rendering for avatars
- **http** (^1.2.2) - HTTP requests

### External APIs

- **DiceBear Avatars** - Random avatar generation

## 📁 Folder Structure

```
chatlink/
├── lib/
│   ├── constants/          # App-wide constants
│   │   ├── colors.dart     # Color palette
│   │   └── theme.dart      # App theme configuration
│   │
│   ├── models/             # Data models
│   │   ├── message.dart    # Chat message model
│   │   ├── preferences.dart # User preferences model
│   │   └── stranger.dart   # Stranger profile model
│   │
│   ├── screens/            # Full-page screens
│   │   ├── welcome_screen.dart
│   │   ├── preferences_screen.dart
│   │   ├── finding_screen.dart
│   │   ├── connected_screen.dart
│   │   ├── chat_screen.dart
│   │   └── disconnected_screen.dart
│   │
│   ├── services/           # Business logic
│   │   └── chat_service.dart  # AI chat responses
│   │
│   ├── widgets/            # Reusable components
│   │   └── custom_interest_input.dart
│   │
│   └── main.dart           # App entry point & navigation
│
├── pubspec.yaml            # Dependencies
└── README.md               # This file
```

## 🚀 Installation & Setup

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK (included with Flutter)
- Android Studio / VS Code / IntelliJ IDEA
- Git

### Step-by-Step Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd chatlink
   ```

2. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

3. **Check Flutter installation**
   ```bash
   flutter doctor
   ```
   Make sure all checkmarks are green.

## ▶️ Running the Project

### Run on Chrome (Web)

```bash
flutter run -d chrome
```

### Run on Android Emulator

```bash
flutter run -d android
```

### Run on iOS Simulator (macOS only)

```bash
flutter run -d ios
```

### Run on Physical Device

1. Connect your device via USB
2. Enable Developer Mode and USB Debugging
3. Run:
   ```bash
   flutter run
   ```

## 🔧 Development Commands

### Analyze code for issues

```bash
flutter analyze
```

### Format code

```bash
flutter format .
```

### Build release APK (Android)

```bash
flutter build apk --release
```

### Build release app (iOS)

```bash
flutter build ios --release
```

## 🎨 Design Features

- **Minimalist UI** - Clean, zen-inspired design
- **Smooth Animations** - Fade, scale, and radar animations
- **Hidden Scrollbar** - Seamless chat experience
- **Responsive Layout** - Works on mobile, tablet, and web
- **Pastel Color Palette** - Easy on the eyes

## 🔑 Key Features

1. **Welcome Screen** - App introduction with branding
2. **Preferences** - Set interests (preset & custom) and age range
3. **Finding Animation** - Radar animation while matching
4. **Connected Screen** - Shows matched stranger info
5. **Chat** - Real-time messaging with AI responses
6. **Disconnect Handling** - Graceful stranger disconnection

## 🤖 AI Chat System

The app includes a contextual AI chat service that:

- Detects greetings, questions, and topics
- Provides varied, realistic responses
- Simulates typing delays (1-3 seconds)
- Adds follow-up questions (40% chance)

## 📱 Supported Platforms

- ✅ Web (Chrome, Firefox, Safari, Edge)
- ✅ Android (5.0+)
- ✅ iOS (11.0+)
- ✅ macOS
- ✅ Windows
- ✅ Linux

## 🐛 Troubleshooting

### "Package not found" errors

```bash
flutter pub get
flutter clean
flutter pub get
```

### Build errors

```bash
flutter clean
flutter pub cache repair
flutter pub get
```

### Hot reload not working

Press `r` in terminal or click the reload button in your IDE.

## 📚 Additional Documentation

See [SYSTEMOVERVIEW.md](SYSTEMOVERVIEW.md) for detailed system architecture and flow explanation.

## 📄 License

This project is for educational purposes.

## 👤 Author

ChatLink Team
