# 📦 Project Structure Overview

## Complete File Structure

```
restaurant_app/
│
├── lib/
│   ├── main.dart                          # App entry point
│   │
│   ├── core/                              # Core configuration
│   │   ├── app_config.dart                # 🔥 MAIN BRANDING CONFIG
│   │   └── widgets/                       # Reusable components
│   │       ├── app_button.dart            # Custom button
│   │       ├── app_card.dart              # Custom card
│   │       ├── category_chip.dart         # Category filter chip
│   │       ├── menu_item_card.dart        # Menu item display
│   │       ├── quantity_selector.dart     # +/- quantity control
│   │       ├── price_section.dart         # Price breakdown
│   │       └── empty_state_widget.dart    # Empty state UI
│   │
│   ├── theme/                             # Theme system
│   │   ├── app_theme.dart                 # Light & Dark themes
│   │   ├── app_colors.dart                # Color palette
│   │   ├── app_typography.dart            # Text styles
│   │   ├── app_spacing.dart               # Spacing scale
│   │   └── app_radius.dart                # Border radius
│   │
│   ├── models/                            # Data models
│   │   ├── menu_item.dart                 # Menu item + customizations
│   │   ├── category.dart                  # Food categories
│   │   ├── cart_item.dart                 # Cart item with selections
│   │   ├── order.dart                     # Order + status + address
│   │   └── user.dart                      # User profile
│   │
│   ├── services/                          # Business logic
│   │   └── menu_data_service.dart         # Dummy menu data (replace with API)
│   │
│   ├── modules/                           # Feature modules
│   │   │
│   │   ├── splash/                        # Splash screen
│   │   │   └── splash_screen.dart
│   │   │
│   │   ├── onboarding/                    # Onboarding flow
│   │   │   └── onboarding_screen.dart
│   │   │
│   │   ├── auth/                          # Authentication
│   │   │   ├── providers/
│   │   │   │   └── auth_provider.dart     # Auth state management
│   │   │   └── screens/
│   │   │       ├── login_screen.dart      # Login UI
│   │   │       ├── signup_screen.dart     # Signup UI
│   │   │       └── forgot_password_screen.dart
│   │   │
│   │   ├── home/                          # Home screen
│   │   │   └── home_screen.dart           # Restaurant info + menu preview
│   │   │
│   │   ├── menu/                          # Full menu
│   │   │   └── menu_screen.dart           # Categorized menu list
│   │   │
│   │   ├── item/                          # Item details
│   │   │   └── item_details_screen.dart   # Item + customizations
│   │   │
│   │   ├── cart/                          # Shopping cart
│   │   │   ├── providers/
│   │   │   │   └── cart_provider.dart     # Cart state management
│   │   │   └── screens/
│   │   │       └── cart_screen.dart       # Cart UI
│   │   │
│   │   ├── checkout/                      # Checkout flow
│   │   │   └── checkout_screen.dart       # Address + payment selection
│   │   │
│   │   ├── tracking/                      # Order tracking
│   │   │   └── tracking_screen.dart       # Live order status
│   │   │
│   │   └── profile/                       # User profile
│   │       ├── providers/
│   │       │   ├── theme_provider.dart    # Theme switching
│   │       │   └── language_provider.dart # Language switching
│   │       └── screens/
│   │           └── profile_screen.dart    # Profile + settings
│   │
│   └── routes/                            # Navigation
│       └── app_routes.dart                # Route configuration
│
├── assets/                                # Static files
│   ├── images/                            # Images & logos
│   ├── icons/                             # Custom icons
│   └── fonts/                             # Font files
│
├── pubspec.yaml                           # Dependencies
├── README.md                              # Full documentation
├── QUICKSTART.md                          # Quick setup guide
└── STRUCTURE.md                           # This file
```

---

## 🎯 Key Components

### 1. **App Config** (`lib/core/app_config.dart`)
Central configuration for ALL branding:
- Restaurant name, logo, colors
- Business settings (delivery fee, tax, etc.)
- Feature flags
- Theme variables

### 2. **Reusable Widgets** (`lib/core/widgets/`)
7 custom components used throughout the app:
- `AppButton` - Consistent button styling
- `AppCard` - Card wrapper
- `CategoryChip` - Filter chips
- `MenuItemCard` - Menu item display
- `QuantitySelector` - Quantity control
- `PriceSection` - Price breakdown
- `EmptyStateWidget` - Empty states

### 3. **Theme System** (`lib/theme/`)
Complete theming with:
- Light & Dark modes
- Color system
- Typography scale
- Spacing system
- Border radius

### 4. **Models** (`lib/models/`)
Data structures:
- `MenuItem` - Menu items with customizations
- `CartItem` - Cart items with selections
- `Order` - Orders with status tracking
- `User` - User profiles
- `Category` - Food categories

### 5. **State Management** (`providers/`)
Provider-based state for:
- `AuthProvider` - Authentication state
- `CartProvider` - Shopping cart
- `ThemeProvider` - Theme switching
- `LanguageProvider` - Language switching

---

## 🔄 Data Flow

```
User Action → Provider → Notifies Listeners → UI Updates
```

Example: Adding to cart
1. User taps "Add to Cart"
2. Calls `cartProvider.addItem()`
3. CartProvider updates and notifies listeners
4. Cart icon badge updates automatically
5. Cart screen shows new item

---

## 🎨 Customization Points

### To Change Branding:
✏️ Edit `lib/core/app_config.dart`

### To Change UI Theme:
✏️ Edit `lib/theme/app_theme.dart`

### To Add New Menu Items:
✏️ Edit `lib/services/menu_data_service.dart`

### To Add New Screen:
1. Create screen in `lib/modules/[feature]/screens/`
2. Add route in `lib/routes/app_routes.dart`
3. Navigate using `Navigator.pushNamed(context, AppRoutes.yourRoute)`

---

## 🧩 Module Architecture

Each module follows this structure:
```
module_name/
├── providers/        # State management
├── screens/          # UI screens
├── widgets/          # Module-specific widgets (optional)
└── models/           # Module-specific models (optional)
```

---

## 🚀 Adding Features

### Example: Add Ratings Feature

1. **Update Model** (`lib/models/menu_item.dart`)
```dart
final double rating;
final int reviewCount;
```

2. **Update UI** (`lib/core/widgets/menu_item_card.dart`)
```dart
Row(
  children: [
    Icon(Icons.star, color: Colors.amber),
    Text('$rating'),
  ],
)
```

3. **Update Data** (`lib/services/menu_data_service.dart`)
```dart
rating: 4.5,
reviewCount: 123,
```

---

## 📱 Screen Flow

```
Splash → Onboarding → Login/Signup → Home
                                      │
                                      ├─→ Menu → Item Details → Cart → Checkout → Tracking
                                      │
                                      └─→ Profile → Settings/Orders/Addresses
```

---

## 🔧 Development Tips

1. **Hot Reload**: Press `r` in terminal during `flutter run`
2. **Hot Restart**: Press `R` to fully restart
3. **Widget Inspector**: Use Flutter DevTools
4. **State Changes**: Watch provider changes in debug mode
5. **Theme Testing**: Test both light and dark modes
6. **RTL Testing**: Test Arabic language for RTL layout

---

## 📦 Dependencies Used

- **provider**: State management
- **google_fonts**: Typography
- **intl**: Number/date formatting

---

## 🎓 Learning Resources

- [Flutter Docs](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [Material Design 3](https://m3.material.io/)

---

**Happy Coding! 🚀**
