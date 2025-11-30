# ChatLink System Overview

This document explains how the ChatLink frontend works, how folders are organized, how screens connect, and the overall flow of the application.

## 📂 Folder Organization

### `/lib/constants/`

**Purpose**: Store app-wide constants that are used throughout the application.

- **`colors.dart`** - Defines the color palette (pastel colors, zen colors)
- **`theme.dart`** - Configures the app theme using Google Fonts (Poppins, Caveat)

**Why separate?** Keeping colors and theme in one place makes it easy to update the design consistently across the entire app.

---

### `/lib/models/`

**Purpose**: Define data structures (models) used throughout the app.

- **`message.dart`** - Structure for chat messages (id, text, sender, timestamp)
- **`preferences.dart`** - Structure for user preferences (interests, custom interests, age range)
- **`stranger.dart`** - Structure for stranger info (location, interests, avatarSeed)

**How models work**: These are simple Dart classes that hold data. They make it easy to pass information between screens.

---

### `/lib/services/`

**Purpose**: Business logic that doesn't belong in UI components.

- **`chat_service.dart`** - AI chat logic
  - Detects keywords in user messages (greetings, hobbies, questions)
  - Returns contextual responses
  - Calculates typing delays

**Why services?** Separating logic from UI makes code cleaner and easier to test.

---

### `/lib/widgets/`

**Purpose**: Reusable UI components used across multiple screens.

- **`custom_interest_input.dart`** - Text input for adding custom interests
  - Shows chips for selected interests
  - Has an add button that enables when text is entered
  - Used in PreferencesScreen

**What's the difference between widgets and screens?**

- **Widgets** are small, reusable pieces (like a button or input field)
- **Screens** are full pages in the app

---

### `/lib/screens/`

**Purpose**: Full-page screens that users navigate through.

All screens are explained in detail in the "Screen Flow" section below.

---

### `/lib/main.dart`

**Purpose**: The entry point of the app - where everything starts.

**What it does**:

1. Initializes the app
2. Sets up navigation between screens
3. Manages app-wide state (current screen, preferences, stranger data)
4. Handles screen transitions with animations

---

## 🔄 Screen Flow & Navigation

The app follows this flow:

```
┌─────────────┐
│   Welcome   │ User lands here
└──────┬──────┘
       │
       ├──→ "Start" ──────────┐
       │                      │
       └──→ "Add interests"   │
              ↓               │
       ┌─────────────┐        │
       │ Preferences │        │
       └──────┬──────┘        │
              │               │
              └───────────────┘
                      ↓
              ┌─────────────┐
              │   Finding   │ Shows radar animation
              └──────┬──────┘
                     ↓
              ┌─────────────┐
              │  Connected  │ Shows matched stranger
              └──────┬──────┘
                     ↓
              ┌─────────────┐
              │    Chat     │ Main conversation screen
              └──────┬──────┘
                     │
       ┌─────────────┼─────────────┐
       │             │             │
    "Skip"        "Report"    Stranger leaves
       │             │             │
       └──────→ Disconnected ←─────┘
                     │
       ┌─────────────┼─────────────┐
       │                           │
   "Next Stranger"            "Back to Home"
       │                           │
       └─→ Finding              Welcome
```

---

## 📱 Screen Details

### 1. WelcomeScreen

**Purpose**: First screen users see.

**What's on it**:

- ChatLink logo
- App title (Caveat font)
- "Start" button → Goes to Finding
- "Add your interests" button → Goes to Preferences

**File**: `lib/screens/welcome_screen.dart`

---

### 2. PreferencesScreen

**Purpose**: Let users set their matching preferences.

**What's on it**:

- **Preset interests** - 6 chips (Music, Tech, Books, Gaming, Coffee, Art)
  - Tap to select/deselect
  - Selected chips have blue background
- **Custom interests** - Uses `CustomInterestInput` widget
  - Type custom interest → Add button → Shows as chip
  - Tap chip to remove
- **Age range slider** - Set min age (18-65)
- **"Start Chatting" button** → Goes to Finding

**How it works**:

1. User selects interests
2. User sets age range
3. Clicks "Start Chatting"
4. Preferences are saved
5. Finding screen uses these preferences to "match"

**File**: `lib/screens/preferences_screen.dart`

---

### 3. FindingScreen

**Purpose**: Show matching animation while "finding" a stranger.

**What's on it**:

- **Radar animation**
  - Concentric circles
  - Pulsing rings
  - Rotating sweep line
  - Small center dot
- **Warning messages** - Rotate through safety tips
- "Cancel" button → Returns to Welcome

**How it works**:

1. Shows for 2.5 seconds
2. Simulates matching process
3. Automatically navigates to Connected screen

**Animations**:

- Radar sweep: 360° rotation (3 seconds)
- Pulse rings: Expand and fade (2 seconds, staggered)
- Messages: Fade in/out every 1.5 seconds

**File**: `lib/screens/finding_screen.dart`

---

### 4. ConnectedScreen

**Purpose**: Show that a match was found.

**What's on it**:

- Stranger's avatar (from DiceBear API)
- "Connected!" message
- Stranger's location
- Stranger's interests (chips)

**How it works**:

1. Avatar scales in (animation)
2. Shows for 2.5 seconds
3. Automatically goes to Chat screen

**File**: `lib/screens/connected_screen.dart`

---

### 5. ChatScreen

**Purpose**: Main chat interface - the core of the app.

**What's on it**:

**Header (fixed at top)**:

- Stranger avatar
- Location with map pin icon
- 2 interest chips
- Report button (flag icon)
- Skip button (forward icon)

**Messages area (scrollable)**:

- User messages (right side, blue background)
- Stranger messages (left side, white with border)
- Typing indicator (3 pulsing dots)
- **Hidden scrollbar** - Can scroll but no visible scrollbar

**Footer (fixed at bottom)**:

- Text input field
- Send button (enabled/disabled based on text)

**How AI chat works**:

1. User types message → Presses send
2. Message appears immediately
3. Typing indicator shows
4. After delay (1-3 seconds based on message length):
   - Typing indicator hides
   - AI response appears
5. `ChatService` detects keywords:
   - "hi/hello" → Greeting response
   - "hobby/like" → Hobby response
   - "where/location" → Location response
   - Contains "?" → Question response
   - Other → Random response + maybe follow-up

**Buttons**:

- **Skip** → Goes to Disconnected screen
- **Report** → Shows report dialog (not fully implemented)

**File**: `lib/screens/chat_screen.dart`

---

### 6. DisconnectedScreen

**Purpose**: Show when conversation ends.

**What's on it**:

- Faded stranger avatar (40% opacity)
- "Stranger disconnected" message
- Faded location and interests (60% opacity)
- "Next Stranger" button → Goes to Finding
- "Back to Home" button → Goes to Welcome

**File**: `lib/screens/disconnected_screen.dart`

---

## 🔧 How State Management Works

**State Pattern**: The app uses `StatefulWidget` with `setState()` for simplicity.

### Main State (in `main.dart`)

```dart
_MainScreenState {
  AppScreen _currentScreen;     // Which screen to show
  Preferences _preferences;     // User's selected preferences
  Stranger _stranger;           // Current matched stranger
}
```

### How screens change

1. User clicks button
2. Button calls a handler function (e.g., `_handleStart()`)
3. Handler updates `_currentScreen` with `setState()`
4. `AnimatedSwitcher` smoothly transitions to new screen

Example:

```dart
void _handleStart() {
  setState(() {
    _currentScreen = AppScreen.finding;
  });
}
```

---

## 🎨 How Styling Works

### Color System

All colors are defined in `lib/constants/colors.dart`:

- **Pastel colors** - Backgrounds, accents
- **Zen colors** - Text, borders, backgrounds

### Typography

Google Fonts are configured in `lib/constants/theme.dart`:

- **Poppins** - Body text (light weights: 300, 400, 500, 600)
- **Caveat** - App title (bold)

### Using colors/fonts

```dart
// Colors
Container(color: AppColors.pastelBlue)
Text(style: TextStyle(color: AppColors.zenText))

// Fonts
Text(style: GoogleFonts.poppins(fontSize: 14))
```

---

## 🎭 How Animations Work

### Types of Animations

1. **Fade In** - `AnimatedOpacity`

   - Used for screen transitions
   - Changes opacity from 0 to 1

2. **Scale In** - `ScaleTransition`

   - Used for avatar in Connected screen
   - Scales from 0.8 to 1.0

3. **Radar Sweep** - `AnimationController` + `Transform.rotate`

   - Rotates 360° continuously
   - Uses gradient for sweep effect

4. **Pulse Rings** - `AnimationController` + `Transform.scale`

   - Scale from 0.8 to 1.2
   - Opacity fades from 0.3 to 0
   - Three rings with staggered delays

5. **Typing Indicator** - `TweenAnimationBuilder`
   - Pulsing dots with different delays

---

## 🔌 How External APIs are Used

### DiceBear Avatars

**URL**: `https://api.dicebear.com/7.x/adventurer/svg?seed=${avatarSeed}`

**How it works**:

1. Generate random seed: `Stranger.generateAvatarSeed()`
2. Use seed in URL
3. `flutter_svg` package loads the SVG
4. Same seed = same avatar

**Used in**:

- Connected screen
- Chat screen header
- Disconnected screen

---

## 📊 Data Flow Example

Let's trace what happens when a user sets preferences and starts chatting:

1. **User on PreferencesScreen**

   - Selects "Music" and "Tech"
   - Adds custom interest "Coffee"
   - Sets age range to 18-25
   - Clicks "Start Chatting"

2. **PreferencesScreen calls handler**

   ```dart
   widget.onStartChatting(Preferences(
     interests: ['Music', 'Tech'],
     customInterests: ['Coffee'],
     ageRange: [18, 25],
   ))
   ```

3. **Main.dart receives preferences**

   ```dart
   void _handleStartChatting(Preferences prefs) {
     setState(() {
       _preferences = prefs;           // Save preferences
       _currentScreen = AppScreen.finding;  // Show finding screen
     });

     // Simulate matching (2.5 seconds)
     Future.delayed(Duration(milliseconds: 2500), () {
       setState(() {
         _stranger = Stranger(
           interests: prefs.interests,  // Use selected interests
           // ... other stranger data
         );
         _currentScreen = AppScreen.connected;
       });
     });
   }
   ```

4. **FindingScreen shows for 2.5s** with radar animation

5. **ConnectedScreen shows** with matched stranger

6. **After 2.5s**, automatically goes to **ChatScreen**

7. **ChatScreen** shows stranger's interests in header

---

## 🛠️ Adding a New Screen (Step-by-Step)

If you need to add a new screen:

1. **Create screen file**

   - Add to `lib/screens/your_screen.dart`
   - Extend `StatelessWidget` or `StatefulWidget`

2. **Add to AppScreen enum** in `main.dart`

   ```dart
   enum AppScreen {
     welcome,
     preferences,
     yourScreen,  // Add here
     // ...
   }
   ```

3. **Add to screen builder** in `main.dart`

   ```dart
   Widget _buildCurrentScreen() {
     switch (_currentScreen) {
       // ...
       case AppScreen.yourScreen:
         return YourScreen(key: ValueKey('yourScreen'));
     }
   }
   ```

4. **Create handler** in `main.dart`

   ```dart
   void _handleGoToYourScreen() {
     setState(() {
       _currentScreen = AppScreen.yourScreen;
     });
   }
   ```

5. **Connect from other screens**
   - Pass handler as callback
   - Button calls handler

---

## 🧩 Key Concepts for New Developers

### Widgets vs Screens

- **Widget** = Small, reusable piece (button, input, card)
- **Screen** = Full page

### Stateless vs Stateful

- **StatelessWidget** = Never changes (static display)
- **StatefulWidget** = Can change (has `setState()`)

### When to use setState()

Call `setState()` when:

- User input changes data
- Data from API arrives
- Timer/animation completes
- Navigation happens

### Callback Pattern

Screens don't navigate themselves - they call callbacks:

```dart
// Screen receives callback
class MyScreen extends StatelessWidget {
  final VoidCallback onNext;

  // Button calls callback
  ElevatedButton(
    onPressed: onNext,  // Parent handles navigation
  )
}
```

---

## 🎯 Summary

**ChatLink is organized into**:

- **Constants** - Colors and theme
- **Models** - Data structures
- **Services** - Business logic
- **Widgets** - Reusable components
- **Screens** - Full pages
- **Main** - Navigation and state

**The flow is linear**:
Welcome → Preferences → Finding → Connected → Chat → Disconnected

**State lives in** `main.dart` and flows down to screens via props.

**Screens communicate up** to main via callback functions.

**Everything is Flutter** - no backend, no database (yet!).
