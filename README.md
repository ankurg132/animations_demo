# Animations Demo

This project demonstrates various animation techniques in Flutter to create a game-like UI experience.

## Implemented Animations

### 1. Rive Animation (`package:rive`)
**Location:** `lib/main.dart`
- We use a **Rive** animation (`assets/house.riv`) as the immersive background for the intro screen.
- A `RiveWidgetController` manages the playback.
- **Cleanup:** Resources (`File`, `RiveWidgetController`) are explicitly disposed after the user navigates away to free up memory.

### 2. Hero Animation
**Location:** `lib/game_screen.dart` → `lib/match_card_game_screen.dart`
- **Effect:** The text "**Match the card**" flies seamlessly from the directory list item to the AppBar title of the next screen.
- **Implementation:** Both the list item text and the destination AppBar title are wrapped in a `Hero` widget with the same tag: `"game_title_match_card"`.

### 3. Explicit Animations (Staggered)
**Location:** `lib/game_screen.dart`
- **AnimationController**: Orchestrates the entrance of the Game Directory screen.
- **Staggered List**: Uses `Interval` curves to stagger the appearance of the title and game cards. The items slide and fade in sequentially for a polished feel.

### 4. Implicit Animations
**Location:** `lib/main.dart` & `lib/game_button.dart`
- **AnimatedContainer**: Used in `GameButton` to smooth out property changes.
- **AnimatedPositioned**: Slides the "Play Game" button off-screen.
- **AnimatedCrossFade**: Manages the smooth transition between the intro and the directory.

### 5. Custom Page Transitions
**Location:** `lib/page_transitions.dart`
Reusable `PageRouteBuilder` classes for custom navigation effects:
- **`SlidePageRoute`**: Slides the new page in from the right. (Default duration: 800ms)
- **`FadePageRoute`**: Smoothly fades the new page in.
- **`ScalePageRoute`**: Scales the page up from the center.
- **`RotationPageRoute`**: Rotates the page into view.

## Usage

Navigate to `lib/game_screen.dart` to change the transition type:

```dart
Navigator.push(context, FadePageRoute(page: destination));
// or
Navigator.push(context, SlidePageRoute(page: destination, duration: Duration(milliseconds: 500)));
```
