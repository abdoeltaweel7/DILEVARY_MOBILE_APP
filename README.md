# 🍽️ Restaurant Food Ordering App

A **complete, reusable Flutter mobile application** for single-restaurant food ordering. Built with **clean architecture**, **Material Design 3**, and fully customizable branding through a single config file.

---

## ✨ Features

### 🎨 **Fully Reskinnable**
- **Single configuration file** (`lib/core/app_config.dart`) controls:
  - Restaurant name, logo, colors, fonts
  - Business settings (delivery fee, minimum order, tax rate)
  - Feature flags
  - All branding elements

### 📱 **Complete App Flow**
1. **Splash Screen** - Animated logo and branding
2. **Onboarding** - 3-slide introduction
3. **Authentication** - Login, Signup, Forgot Password, Google Sign-In
4. **Home** - Restaurant info, categories, popular items, search
5. **Menu** - Categorized menu with filters
6. **Item Details** - Full details with customizations
7. **Cart** - Edit items, apply promo codes, price breakdown
8. **Checkout** - Address selection, payment methods
9. **Order Tracking** - Live order status updates
10. **Profile** - Order history, addresses, settings, favorites

### 🛠️ **Technical Features**
- **State Management**: Provider
- **Architecture**: MVVM/Clean Architecture
- **Theming**: Light & Dark mode
- **Localization**: English & Arabic (RTL support)
- **Responsive**: Optimized for all screen sizes
- **Reusable Components**: 7+ custom widgets

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0+
- Dart 3.0+
- VS Code or Android Studio

### Installation

1. **Clone or download this project**
   ```bash
   cd "d:\Dajin PROJECTS\res system\customar app"
   ```

2. **Install dependencies**
   ```powershell
   flutter pub get
   ```

3. **Run the app**
   ```powershell
   flutter run
   ```

---

## 🎨 Customization Guide

### Change Branding for a New Restaurant

Edit **`lib/core/app_config.dart`**:

```dart
class AppConfig {
  // 1️⃣ Change Restaurant Identity
  static const String restaurantName = 'Your Restaurant Name';
  static const String restaurantTagline = 'Your Tagline';
  static const String restaurantLogoPath = 'assets/images/your_logo.png';
  
  // 2️⃣ Change Colors
  static const Color primaryColor = Color(0xFFYOURCOLOR);
  static const Color secondaryColor = Color(0xFFYOURCOLOR);
  
  // 3️⃣ Change Business Settings
  static const double deliveryFee = 2.99;
  static const double minimumOrderAmount = 10.00;
  static const double taxRate = 0.08;
  
  // 4️⃣ Change Contact Info
  static const String contactPhone = '+1 (555) 123-4567';
  static const String contactEmail = 'info@yourrestaurant.com';
  
  // ... Everything else!
}
```

**That's it!** The entire app updates automatically.

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── app_config.dart          # 🔥 MAIN CONFIG FILE
│   └── widgets/                 # Reusable components
│       ├── app_button.dart
│       ├── app_card.dart
│       ├── category_chip.dart
│       ├── menu_item_card.dart
│       ├── quantity_selector.dart
│       ├── price_section.dart
│       └── empty_state_widget.dart
├── theme/
│   ├── app_theme.dart          # Light & Dark themes
│   ├── app_colors.dart         # Color system
│   ├── app_typography.dart     # Typography system
│   ├── app_spacing.dart        # Spacing constants
│   └── app_radius.dart         # Border radius constants
├── models/
│   ├── menu_item.dart
│   ├── category.dart
│   ├── cart_item.dart
│   ├── order.dart
│   └── user.dart
├── services/
│   └── menu_data_service.dart  # Dummy data (replace with API)
├── modules/
│   ├── splash/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   ├── menu/
│   ├── item/
│   ├── cart/
│   ├── checkout/
│   ├── tracking/
│   └── profile/
├── routes/
│   └── app_routes.dart
└── main.dart
```

---

## 🧩 Reusable Components

### 1. **AppButton**
```dart
AppButton(
  text: 'Add to Cart',
  onPressed: () {},
  icon: Icons.shopping_cart,
)
```

### 2. **MenuItemCard**
```dart
MenuItemCard(
  imageUrl: item.imageUrl,
  name: item.name,
  description: item.description,
  price: item.price,
  onAddPressed: () {},
)
```

### 3. **QuantitySelector**
```dart
QuantitySelector(
  quantity: 1,
  onIncrement: () {},
  onDecrement: () {},
)
```

### 4. **PriceSection**
```dart
PriceSection(
  subtotal: 25.99,
  deliveryFee: 2.99,
  tax: 2.08,
)
```

---

## 🔧 Replace Dummy Data with Real API

Edit `lib/services/menu_data_service.dart`:

```dart
class MenuDataService {
  static Future<List<MenuItem>> getMenuItems() async {
    // Replace with your API call
    final response = await http.get(Uri.parse('YOUR_API_URL'));
    final data = jsonDecode(response.body);
    return data.map((item) => MenuItem.fromJson(item)).toList();
  }
}
```

---

## 🌐 Localization (English & Arabic)

The app supports **RTL (Right-to-Left)** for Arabic.

To switch language:
- Go to **Profile → Settings → Language**
- Select English or Arabic

To add more languages:
1. Add locale in `main.dart`
2. Create translation files
3. Update `LanguageProvider`

---

## 🌙 Dark Mode

Toggle between Light & Dark mode in:
- **Profile → Settings → Theme**

Themes are defined in `lib/theme/app_theme.dart`

---

## 🎯 Feature Flags

Enable/disable features in `app_config.dart`:

```dart
static const bool enableGoogleSignIn = true;
static const bool enablePromoCodes = true;
static const bool enableFavorites = true;
```

---

## 📦 Building for Production

### Android APK
```powershell
flutter build apk --release
```

### iOS IPA
```powershell
flutter build ios --release
```

### Web
```powershell
flutter build web --release
```

---

## 🧪 Testing

```powershell
flutter test
```

---

## 📝 Dummy Promo Codes

For testing:
- **SAVE10** - 10% discount
- **FREESHIP** - Free delivery

---

## 🤝 Support

For issues or customization help:
- Email: support@example.com
- GitHub Issues: [Link]

---

## 📄 License

This project is a demonstration app. Modify and use as needed.

---

## 🎉 Credits

Built with:
- Flutter 3+
- Material Design 3
- Provider State Management
- Google Fonts

---

## 🔥 Quick Checklist for New Restaurant

- [ ] Change `restaurantName` in `app_config.dart`
- [ ] Update `primaryColor` and `secondaryColor`
- [ ] Replace logo at `assets/images/logo.png`
- [ ] Update `deliveryFee` and `minimumOrderAmount`
- [ ] Update `contactPhone` and `contactEmail`
- [ ] Replace dummy menu data in `menu_data_service.dart`
- [ ] Add real restaurant images
- [ ] Configure Firebase (if using authentication)
- [ ] Test both Light & Dark themes
- [ ] Test RTL support for Arabic
- [ ] Build and deploy!

---

**Enjoy your customized restaurant app! 🚀🍕**
