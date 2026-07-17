# Brandie Assignment - Smart Posts

A production-quality Flutter application replicating an Oriflame social selling platform UI. Features a reels-style Smart Posts feed, caption editing, Instagram sharing flow, and profile page.

## How to Run

```bash
# Install dependencies
flutter pub get

# Run on connected device/simulator
flutter run

# Run tests
flutter test

# Analyze for issues
flutter analyze
```

**Requirements:** Flutter SDK ^3.11.0

## Project Structure

```
lib/
├── main.dart
├── app/
│   ├── app.dart                      # MaterialApp entry point
│   └── app_theme.dart                # Material 3 theme (Inter font)
├── core/
│   ├── colors.dart                   # AppColors palette
│   ├── typography.dart               # AppTypography text styles
│   ├── dimensions.dart               # AppDimensions sizing/spacing
│   └── constants.dart                # AppConstants strings/data
├── models/
│   ├── post.dart                     # Post data model
│   └── loading_step.dart             # LoadingStep model
├── screens/
│   ├── smart_post/
│   │   ├── smart_post_screen.dart        # Main feed (reels-style PageView)
│   │   ├── smart_post_loading_dialog.dart # Loading overlay dialog
│   │   └── instagram_splash_screen.dart   # Instagram splash after share
│   ├── edit_caption/
│   │   └── edit_caption_screen.dart       # Caption editor with save
│   ├── home/
│   │   └── home_screen.dart              # Alternate feed view
│   ├── profile/
│   │   └── profile_screen.dart           # User profile page
│   ├── loading/
│   │   └── loading_screen.dart           # Step-by-step loading
│   └── launch_instagram/
│       └── launch_instagram_screen.dart   # Instagram launch screen
└── widgets/
    ├── smart_post_bottom_nav.dart     # Boost/Search/Home/Comment/Profile nav
    ├── social_share_icons.dart        # Slide-in horizontal share icons
    ├── music_overlay_card.dart        # Recommended music card
    ├── header_widget.dart             # Brand header for home screen
    ├── post_card.dart                 # Post card for home feed
    ├── gradient_overlay.dart          # Reusable gradient overlay
    ├── profile_chip.dart              # Profile badge chip
    ├── product_card.dart              # Product recommendation card
    ├── quick_share_row.dart           # Action row for home feed
    ├── bottom_navigation_widget.dart  # Nav bar for home screen
    ├── progress_step.dart             # Loading step indicator
    ├── loading_card.dart              # Loading progress card
    ├── primary_button.dart            # Reusable button
    └── custom_text_field.dart         # Text field with counter
```

## Features

- **Reels-style feed** — Vertical PageView scrolling through 3 product posts with full-screen images
- **Product info overlay** — Slides in after 3 seconds with product thumbnail, price, old price (strikethrough), and green discount badge
- **Edit caption** — Tap "Edit caption" badge to navigate to a full editor; changes persist on save
- **Music recommendation** — Each post shows a recommended song
- **Quick share icons** — Horizontal slide-in row of social platforms (Instagram, Facebook, TikTok, WhatsApp, Telegram, Mail)
- **Instagram sharing flow** — Tap Instagram icon → loading dialog ("Generating sales link...") → Instagram splash screen → back to feed
- **Profile page** — Avatar, stats, Edit/Share buttons, menu items (Orders, Rewards, Wishlist, Settings, Help)
- **Oriflame logo** — Top bar displays logo image from assets

## Architecture

- **No state management package** — `StatefulWidget` with `setState` only
- **Hardcoded/mock data** — No backend, API, or Firebase
- **Const constructors** throughout for performance
- **Small, focused widgets** — Private widget classes keep each screen manageable
- **Centralized design tokens** — Colors, typography, dimensions, and constants in `core/`
- **Imperative navigation** — `Navigator.push` / `pop` with result passing

## Assumptions

- All data is hardcoded mock data (3 posts with product names, prices, captions, music)
- Product images use the provided asset images (post thumbnails double as product thumbnails)
- No network calls — sharing to Instagram is simulated via a loading dialog + splash screen
- Profile data (followers, orders, etc.) 
## Packages

| Package | Purpose |
|---------|---------|
| `google_fonts: ^6.3.0` | Inter font via Google Fonts |
| `flutter_svg: ^2.2.0` | SVG asset support (declared, available for future use) |
| `cupertino_icons: ^1.0.8` | iOS-style icons |
