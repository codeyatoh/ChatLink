import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'constants/theme.dart';
import 'models/preferences.dart';
import 'models/stranger.dart';
import 'screens/welcome_screen.dart';
import 'screens/preferences_screen.dart';
import 'screens/finding_screen.dart';
import 'screens/connected_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/disconnected_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const ChatLinkApp());
}

class ChatLinkApp extends StatelessWidget {
  const ChatLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChatLink',
      theme: AppTheme.theme,
      home: const MainScreen(),
    );
  }
}

enum AppScreen { welcome, preferences, finding, connected, chat, disconnected }

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  AppScreen _currentScreen = AppScreen.welcome;
  Preferences _preferences = Preferences(
    interests: [],
    customInterests: [],
    ageRange: [18, 35],
  );
  Stranger _stranger = Stranger(
    location: 'Manila, Philippines',
    interests: ['Music', 'Tech'],
    avatarSeed: Stranger.generateAvatarSeed(),
  );

  void _handleStart() {
    setState(() {
      _currentScreen = AppScreen.finding;
    });

    // Simulate finding a match
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() {
        _stranger = Stranger(
          location: 'Tokyo, Japan',
          interests: _preferences.interests.isNotEmpty
              ? _preferences.interests
              : ['Music', 'Tech'],
          avatarSeed: Stranger.generateAvatarSeed(),
        );
        _currentScreen = AppScreen.connected;
      });
    });
  }

  void _handleAddInterests() {
    setState(() {
      _currentScreen = AppScreen.preferences;
    });
  }

  void _handleStartChatting(Preferences prefs) {
    setState(() {
      _preferences = prefs;
      _currentScreen = AppScreen.finding;
    });

    // Simulate finding a match
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() {
        _stranger = Stranger(
          location: 'Seoul, South Korea',
          interests: prefs.interests.isNotEmpty
              ? prefs.interests
              : ['Music', 'Tech'],
          avatarSeed: Stranger.generateAvatarSeed(),
        );
        _currentScreen = AppScreen.connected;
      });
    });
  }

  void _handleConnectedContinue() {
    setState(() {
      _currentScreen = AppScreen.chat;
    });
  }

  void _handleNext() {
    setState(() {
      _currentScreen = AppScreen.disconnected;
    });
  }

  void _handleReport() {
    // Show a simple dialog for report functionality
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report'),
        content: const Text('Report functionality would be implemented here'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _handleDisconnectedNext() {
    setState(() {
      _currentScreen = AppScreen.finding;
    });

    Future.delayed(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() {
        _stranger = Stranger(
          location: 'Berlin, Germany',
          interests: _preferences.interests.isNotEmpty
              ? _preferences.interests
              : ['Art', 'Coffee'],
          avatarSeed: Stranger.generateAvatarSeed(),
        );
        _currentScreen = AppScreen.connected;
      });
    });
  }

  void _handleHome() {
    setState(() {
      _currentScreen = AppScreen.welcome;
    });
  }

  void _handleCancel() {
    setState(() {
      _currentScreen = AppScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: _buildCurrentScreen(),
    );
  }

  Widget _buildCurrentScreen() {
    switch (_currentScreen) {
      case AppScreen.welcome:
        return WelcomeScreen(
          key: const ValueKey('welcome'),
          onStart: _handleStart,
          onAddInterests: _handleAddInterests,
        );
      case AppScreen.preferences:
        return PreferencesScreen(
          key: const ValueKey('preferences'),
          onStartChatting: _handleStartChatting,
        );
      case AppScreen.finding:
        return FindingScreen(
          key: const ValueKey('finding'),
          onCancel: _handleCancel,
        );
      case AppScreen.connected:
        return ConnectedScreen(
          key: const ValueKey('connected'),
          stranger: _stranger,
          onContinue: _handleConnectedContinue,
        );
      case AppScreen.chat:
        return ChatScreen(
          key: const ValueKey('chat'),
          stranger: _stranger,
          onNext: _handleNext,
          onReport: _handleReport,
        );
      case AppScreen.disconnected:
        return DisconnectedScreen(
          key: const ValueKey('disconnected'),
          stranger: _stranger,
          onNext: _handleDisconnectedNext,
          onHome: _handleHome,
        );
    }
  }
}
