
# ✈️ Travil | Premium Travel & Booking App

**A Concept Luxury Travel Application Built with Flutter & Riverpod**

**Travil** is a high-end, production-ready Flutter application designed to redefine the digital travel experience. It combines a dark luxury aesthetic with advanced animations, custom mathematical rendering, and robust state management to deliver a buttery-smooth 60fps user experience.

## ✨ Core Features & Technical Highlights

This project goes beyond standard UI components, implementing bespoke solutions to achieve a premium feel:

*   **📐 3D Matrix Transformations:** Implemented a custom 3D folding ticket animation using `Transform` and `Matrix4` calculations, providing a realistic unfolding effect upon booking confirmation.
*   **🎬 Cinematic Micro-Interactions:** Custom-built `AnimatedBuilder` and `TweenSequence` for the splash screen and floating bottom navigation bar, ensuring spatial routing without dropped frames.
*   **🌫️ Glassmorphism Design System:** Advanced utilization of `BackdropFilter`, `ImageFiltered`, and `ClipRRect` to create a frosted glass effect that perfectly complements the `#0F0F0F` & `#C8A96B` color palette.
*   **♻️ State-Driven UI:** Integrated **Riverpod** for predictable and scalable state management, mapping real-time seat selection and price calculations directly to the UI components.
*   **🖼️ Optimized Asset Delivery:** Utilized `cached_network_image` with targeted error-handling (`errorWidget`) to prevent layout breaking and optimize memory caching for high-resolution assets.
*   **🚀 Seamless Page Transitions:** Custom `PageRouteBuilder` with `CurvedAnimation` for soft, cinematic fade transitions between screens.

## 🛠️ Tech Stack

*   **Frontend:** Flutter (Dart)
*   **State Management:** Riverpod (`flutter_riverpod`)
*   **Typography:** Google Fonts (`google_fonts`)
*   **Image Caching:** Cached Network Image (`cached_network_image`)

## 📂 Project Architecture (Feature-First)

The codebase follows a scalable, feature-first folder structure inspired by Clean Architecture principles:

```text
lib/
├── core/
│   └── widgets/           # Global reusable widgets (e.g., CustomBottomNav)
├── features/
│   ├── splash/            # Splash screen & initial animations
│   ├── discover/          # Main feed, Parallax Carousel, Details
│   ├── booking/           # Seat selection, State providers
│   ├── tickets/           # 3D Ticket rendering, Saved tickets
│   └── profile/           # User dashboard, Settings grid
├── models/                # Data entities (e.g., Destination)
├── main_layout_screen.dart # Main wrapper & Navigation logic
└── main.dart              # Entry point

```

## 🚀 Getting Started

To run this project locally on your machine, follow these steps:

1. Clone the repository:

```bash
git clone [https://github.com/jamalsalem0/Travil-Luxury-Travel-App.git](https://github.com/jamalsalem0/Travil-Luxury-Travel-App.git)

```

2. Navigate to the project directory:

```bash
cd Travil-Luxury-Travel-App

```

3. Install dependencies:

```bash
flutter pub get

```

4. Run the app:

```bash
flutter run

```

## 👨‍💻 Developed By

**Jamal Salem**

