<p align="center">
  <img src="assets/images/logo.png" alt="Bite Logo" width="120" />
</p>

<h1 align="center">🍔 Bite — Food Delivery App</h1>

<p align="center">
  A full-featured food delivery mobile application built with <strong>Flutter</strong> and <strong>Firebase</strong>.<br/>
  Stripe payments · Real-time order tracking · Push notifications · Dark mode
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.10+-02569B?logo=flutter&logoColor=white" />
  <img src="https://img.shields.io/badge/Dart-3.10+-0175C2?logo=dart&logoColor=white" />
  <img src="https://img.shields.io/badge/Firebase-Backend-FFCA28?logo=firebase&logoColor=black" />
  <img src="https://img.shields.io/badge/Stripe-Payments-635BFF?logo=stripe&logoColor=white" />
  <img src="https://img.shields.io/badge/BLoC-State%20Mgmt-blue" />
  <img src="https://img.shields.io/badge/License-MIT-green" />
</p>

---

## 📋 Table of Contents

- [Features](#-features)
- [Screenshots](#-screenshots)
- [Architecture](#-architecture)
- [Tech Stack](#-tech-stack)
- [Project Structure](#-project-structure)
- [Firebase Collections](#-firebase-collections)
- [Getting Started](#-getting-started)
- [Configuration](#%EF%B8%8F-configuration)
- [Dependencies](#-dependencies)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Features

<table>
<tr>
<td width="50%">

### 🔐 Authentication & User Management
- Email/Password & Google Sign-In
- Password reset via email
- Profile management (name, email, phone, photo)
- Onboarding flow for first-time users
- Remember me functionality

</td>
<td width="50%">

### 🍽️ Restaurant & Food Browsing
- Browse restaurants by location and category
- Real-time search with recent search history
- Restaurant details with ratings, delivery time & fees
- Menu browsing with category-based filtering
- Food item details with size & flavor selection

</td>
</tr>
<tr>
<td>

### 🛒 Shopping Cart & Checkout
- Add/remove items with quantity control
- Size and flavor customization per item
- Real-time price calculation
- Cart persistence via Firestore
- Delivery address selection with Google Maps
- Order summary review before placing

</td>
<td>

### 💳 Payment System
- **Stripe** integration with secure processing
- Multiple methods: Visa, Mastercard, PayPal, Cash on Delivery
- Save and manage credit/debit cards
- Automatic card type detection

</td>
</tr>
<tr>
<td>

### 📦 Order Tracking & History
- Real-time status: `Received → Preparing → Dispatched → Delivered`
- Floating action button for active order tracking
- Visual order timeline with courier details
- Ongoing/History tabs with reorder capability
- Cancel orders before dispatch

</td>
<td>

### 🔔 Notifications
- Push notifications via Firebase Cloud Messaging
- Local notifications for order status changes
- Notification history with read/unread states
- Toggle notifications on/off from settings

</td>
</tr>
<tr>
<td>

### ⭐ Ratings & Reviews
- Rate and review restaurants after delivery
- View your review history
- Star-based rating system

</td>
<td>

### ⚙️ Settings & Preferences
- 🌙 Dark mode / Light mode toggle
- Language selection support (i18n ready)
- App update checking via Firebase Remote Config
- FAQ section (Orders, Payments, Delivery)

</td>
</tr>
<tr>
<td colspan="2">

### ❤️ Favourites & Address Management
- Mark restaurants and food items as favourites
- Manage multiple delivery addresses with Google Maps integration
- Add, update, and delete saved addresses

</td>
</tr>
</table>

---

## 📱 Screenshots

<!-- Add your screenshots here -->
<!--
| Home | Restaurant | Cart | Track Order |
|:----:|:----------:|:----:|:-----------:|
| ![Home](screenshots/home.png) | ![Restaurant](screenshots/restaurant.png) | ![Cart](screenshots/cart.png) | ![Track](screenshots/track.png) |
-->

> 📸 *Screenshots coming soon — run the app to see the full UI!*

---

## 🏗 Architecture

The app follows **feature-first Clean Architecture** (matching the `PitchCommands` layout) with `flutter_bloc`/Cubit, `dartz` (`Either<Failures, T>`), `freezed` immutable states/models, and `get_it` dependency injection.

```
┌───────────────────────────────────────────────────────┐
│                     Presentation                      │
│  (pages · sections · widgets · constants · AppTheme)  │
├───────────────────────────────────────────────────────┤
│                         BLoC                          │
│         (cubit · states using Freezed unions)         │
├───────────────────────────────────────────────────────┤
│                        Domain                         │
│     (entity · repository interfaces · usecases)       │
├───────────────────────────────────────────────────────┤
│                         Data                          │
│  (datasources · Freezed/JSON models · repository impl)│
└───────────────────────────────────────────────────────┘
```

### Feature Modules (22)

| Domain | Features |
|--------|----------|
| **Core Flow** | `home` · `dashboard` · `restaurants` · `food_items` · `categories` · `catalog` · `discovery` |
| **Commerce** | `cart` · `checkout` · `payments` · `orders` |
| **User** | `authentication` · `profile` · `addresses` · `favourites` |
| **Engagement** | `notifications` · `reviews` · `faq` |
| **System** | `settings` · `onboarding` · `splash` · `app_update` |

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|------------|
| **Framework** | Flutter 3.10+ (Dart) |
| **State Management** | `flutter_bloc` / Cubit |
| **Backend & Auth** | Firebase Auth · Cloud Firestore |
| **Push Notifications** | Firebase Cloud Messaging + `flutter_local_notifications` |
| **Remote Config** | Firebase Remote Config |
| **Payments** | Stripe (`flutter_stripe` + `dio` for API calls) |
| **Maps & Location** | Google Maps Flutter · Geocoding · Location |
| **Responsive UI** | `flutter_screenutil` (375×812 design) |
| **Typography** | Google Fonts (Sen) |
| **Image Handling** | `cached_network_image` · `flutter_svg` |
| **Animations** | Lottie (loading, pull-to-refresh) |
| **Local Storage** | `SharedPreferences` |
| **Form Validation** | `form_builder_validators` |
| **Theming** | Material Design 3 — Light & Dark themes |

---

## 📁 Project Structure

```
lib/
├── main.dart                         # Thin forwarding shim exporting App & main()
├── firebase_options.dart             # Firebase platform configurations
│
├── app/                              # App shell, themes & constants
│   ├── main.dart                     # Real entry point & bootstrap
│   ├── app.dart                      # Root MaterialApp.router & BlocProviders
│   ├── constants/                    # AppAssets, AppConstants, FaKeys (incl. Stripe), delegates
│   └── themes/                       # AppColors, AppTheme (Light/Dark + 7 accents), AppTextStyles
│
├── core/                             # Shared infrastructure & cross-cutting concerns
│   ├── bloc/cubit/                   # ThemeCubit, LocaleCubit, OnboardingCubit
│   ├── di/                           # GetIt DI container (di_imports.dart + part di_container.dart)
│   ├── errors/                       # Failures & exception types
│   ├── extensions/                   # Responsive, theme, spacing & currency extensions
│   ├── helpers/                      # ApiResponseHelper, CustomFeedbackHelper, DialogHelper, EnvironmentUtils
│   ├── initialization/               # AppInitialization startup sequence
│   ├── models/                       # Shared value objects (Coordinates)
│   ├── network/                      # ApiExceptions, DioOption, NetworkHelper
│   ├── services/                     # Firebase (Auth, FCM) & phone_call services
│   ├── storage/                      # StorageHelper (FlutterSecureStorage + SharedPreferences)
│   └── usecase/                      # Usecase, StreamUsecase, NoParams
│
├── features/                         # 22 Clean Architecture feature modules
│   └── <feature>/
│       ├── bloc/                     # cubit/ · states/
│       ├── data/                     # datasources/ · models/ · repository/
│       ├── domain/                   # entity/ · repository/ · usecases/
│       └── presentation/             # constants/ · pages/ · sections/ · widgets/
│
├── routes/                           # go_router config, route scopes & navigation helpers
├── widgets/                          # Global reusable UI primitives
└── l10n/                             # Localization ARB files (en, ar, de, es, tr, ur)
```

---

## 🗄 Firebase Collections

| Collection | Description | Key Fields |
|-----------|-------------|------------|
| **UsersDB** | User profiles | `id`, `fullName`, `email`, `phoneNumber`, `photoUrl`, `token` |
| **RestaurantsDB** | Restaurant listings | `id`, `name`, `rating`, `deliveryFee`, `deliveryTime`, `isOpen`, `category` |
| **CategoriesDB** | Food categories | `id`, `name`, `image` |
| **FoodItemsDB** | Menu items | `id`, `name`, `price`, `sizes[]`, `flavors{}`, `isPopular`, `isAvailable` |
| **CartDB** | User cart (per user) | `cartID`, `userID` → *subcollection: Products* |
| **OrdersDB** | Order records | `orderId`, `userId`, `orderStatus`, `totalPrice`, `paymentMethod` |
| **NotificationsDB** | Push notifications | `id`, `userId`, `title`, `body`, `type`, `isRead` |

**Subcollections:** `Users → addresses` · `Cart → Products` · `Orders → Items`

---

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** 3.10.7 or higher
- **Dart SDK** ^3.10.7
- Firebase project configured
- Stripe account (test or live)
- Google Maps API key
- Android Studio / VS Code

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/MuhammadWaleedEjaz21/bite-food-delivery.git
cd bite-food-delivery

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Firebase Setup

1. Create a project at the [Firebase Console](https://console.firebase.google.com/)
2. Enable the following services:
   - **Authentication** — Email/Password & Google Sign-In
   - **Cloud Firestore** — database
   - **Cloud Messaging** — push notifications
   - **Remote Config** — app update checks
3. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Update `lib/firebase_options.dart` with your configuration

### Stripe Setup

1. Get your test keys from the [Stripe Dashboard](https://dashboard.stripe.com/)
2. Pass `--dart-define=STRIPE_PUBLISHABLE_KEY=...` (read via `lib/app/constants/fa_keys.dart`)

### Google Maps Setup

1. Get an API key from the [Google Cloud Console](https://console.cloud.google.com/)
2. Android: Add the key to `android/app/src/main/AndroidManifest.xml`
3. iOS: Add the key to `ios/Runner/AppDelegate.swift`

---

## ⚙️ Configuration

| File | Purpose |
|------|---------|
| `lib/app/constants/fa_keys.dart` | Stripe `--dart-define` keys & app key constants |
| `lib/firebase_options.dart` | Firebase platform configurations |
| `lib/core/services/firebase/fcm_initialize.dart` | FCM & local notification setup |
| `flutter_launcher_icons.yaml` | App icon generation config |
| `firebase.json` | Firebase hosting/deployment config |

---

## 📦 Key Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management (BLoC / Cubit) |
| `firebase_core` · `firebase_auth` · `cloud_firestore` | Firebase services |
| `firebase_messaging` · `flutter_local_notifications` | Push notifications |
| `firebase_remote_config` | Remote app configuration |
| `flutter_stripe` · `dio` | Stripe payment processing |
| `google_maps_flutter` · `location` · `geocoding` | Maps and geolocation |
| `flutter_screenutil` | Responsive design (375×812) |
| `google_fonts` | Custom typography (Sen) |
| `cached_network_image` · `flutter_svg` | Image loading & SVGs |
| `lottie` | Lottie animations |
| `shared_preferences` | Local key-value storage |
| `carousel_slider` | Onboarding carousel |
| `stylish_bottom_bar` | Custom bottom navigation |
| `equatable` | Value equality for BLoC states |
| `form_builder_validators` | Form field validation |
| `credit_card_type_detector` | Auto-detect card type |
| `skeletonizer` | Shimmer loading skeletons |
| `top_snackbar_flutter` | Top snackbar notifications |
| `custom_refresh_indicator` | Pull-to-refresh with Lottie |
| `flutter_rating` | Star rating widget |
| `uuid` | Unique ID generation |
| `url_launcher` | External link handling |
| `package_info_plus` | App version info |

---

## 🤝 Contributing

Contributions are welcome! Feel free to open issues or submit pull requests.

```bash
# 1. Fork the repository
# 2. Create your feature branch
git checkout -b feature/amazing-feature

# 3. Commit your changes
git commit -m "Add amazing feature"

# 4. Push to the branch
git push origin feature/amazing-feature

# 5. Open a Pull Request
```

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).

---

<p align="center">
  Made with ❤️ using Flutter & Firebase
</p>
