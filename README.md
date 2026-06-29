# Restaurant App (Flutter)

A cross-platform restaurant ordering app built with **Flutter**. Browse a menu by category, build a cart, place an order and pay with Stripe — backed by a custom [ASP.NET Core API](https://github.com/YusufUguz/RestaurantAppAPI).

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/State-flutter__bloc-13B9FD)
![Stripe](https://img.shields.io/badge/Payments-Stripe-635BFF?logo=stripe&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

---

## Overview

This is the mobile client of a full-stack restaurant project. Beyond the features, the focus was on **architecture and maintainability**: a feature-first folder layout, a clear separation between UI and logic, and a library of reusable widgets so the same UI patterns are written once and shared everywhere.

## Features

- **Menu browsing** — food categories with images, foods per category, and a "most ordered" view.
- **Cart** — add/remove items and review the order, managed with the BLoC pattern.
- **Authentication** — register and login against the API; JWT stored securely on device.
- **Order placement** — create an order with customer name and notes, then track its status.
- **Payments** — Stripe payment sheet integration.
- **Deep links** — open the menu via a `restaurantapp://` scheme.

## Architecture

The app follows a **feature-first** structure with an MVVM-style separation. Each feature owns its screens, its logic and its private widgets; anything shared lives under `core/`.

```
lib/
├── core/
│   ├── constants/         # Colors, borders, themes, API endpoints
│   ├── general_widgets/   # Reusable widgets shared across features
│   └── models/            # Domain models (Food, Order, OrderItem, ...)
├── features/
│   ├── food_categories/
│   │   ├── view/          # Screens + feature-specific widgets
│   │   ├── view_model/    # Logic, state, mixins
│   ├── category_foods/
│   ├── cart/
│   │   └── state/         # CartBloc: events & states
│   ├── order_details/
│   ├── login/  ·  register/  ·  splash/
└── main.dart
```

**Key decisions:**

- **Separation of concerns** — `view/` holds widgets only; the request/validation/navigation logic lives in `view_model/` (often as a mixin on the `State`), keeping screens thin and readable.
- **State management** — the cart uses **`flutter_bloc`** with `Equatable` events/states for predictable, testable state; lighter screens use view-model classes.
- **Reusable widgets (DRY)** — shared building blocks such as the app bar, drawer, secure text fields, validators and the "add to cart" button live in `core/general_widgets/` and are composed across features instead of being duplicated.
- **Centralized concerns** — HTTP status handling (`check_http_status_code.dart`), validation (`tf_validations.dart`) and navigation transitions (`right_to_left_animation.dart`) are written once and reused.

## Tech Stack

| Concern | Package |
|---------|---------|
| State management | `flutter_bloc`, `equatable` |
| Networking | `http` |
| Secure storage | `flutter_secure_storage`, `jwt_decoder` |
| Images | `cached_network_image` |
| Payments | `flutter_stripe` |
| UX | `quickalert`, `font_awesome_flutter`, `intl` |
| Deep linking | `app_links` |

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x)
- A running instance of the [Restaurant App API](https://github.com/YusufUguz/RestaurantAppAPI)

### Run

```bash
git clone https://github.com/YusufUguz/restaurant_app.git
cd restaurant_app
flutter pub get
flutter run
```

### Point the app at your API

Set the base URL in [`lib/core/constants/api_constants.dart`](lib/core/constants/api_constants.dart):

```dart
// Android emulator -> host machine
static const String apiBaseURL = "http://10.0.2.2:5188";
// localhost (web/desktop) or http://<LAN-IP>:5188 for a physical device
```

> The app talks to the API over plain HTTP in local development; `android:usesCleartextTraffic` is enabled for that reason. Use HTTPS for any real deployment.

## Security Notes

- **JWT tokens are stored in `flutter_secure_storage`** (Keychain / Keystore), not in plain preferences.
- **The Stripe secret key is never in the app.** Only the publishable key lives on the client; the PaymentIntent is created by the API, which returns its `clientSecret`.

## Screenshots

<table>
  <tr>
    <td align="center"><img src="screenshots/menu_categories.jpeg" width="220"/><br/><sub>Menu — categories</sub></td>
    <td align="center"><img src="screenshots/most_ordered.jpeg" width="220"/><br/><sub>Most ordered per category</sub></td>
    <td align="center"><img src="screenshots/category_foods.jpeg" width="220"/><br/><sub>Foods in a category</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/cart.jpeg" width="220"/><br/><sub>Cart</sub></td>
    <td align="center"><img src="screenshots/payment.jpeg" width="220"/><br/><sub>Stripe checkout</sub></td>
    <td align="center"><img src="screenshots/order_success.jpeg" width="220"/><br/><sub>Order confirmation</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/order_details.jpeg" width="220"/><br/><sub>Order details &amp; status</sub></td>
    <td align="center"><img src="screenshots/drawer.jpeg" width="220"/><br/><sub>Navigation drawer</sub></td>
    <td align="center"><img src="screenshots/restaurant_info.jpeg" width="220"/><br/><sub>Table &amp; restaurant info</sub></td>
  </tr>
</table>

## License

Released under the MIT License.
