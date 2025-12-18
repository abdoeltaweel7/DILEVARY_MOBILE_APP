# 🚀 Quick Start Guide

## Installation Steps

### 1. Install Flutter
Make sure you have Flutter 3.0+ installed. Check with:
```powershell
flutter --version
```

### 2. Get Dependencies
```powershell
cd "d:\Dajin PROJECTS\res system\customar app"
flutter pub get
```

### 3. Run the App
```powershell
flutter run
```

---

## 🎨 Customize for Your Restaurant

### Step 1: Edit Branding
Open `lib/core/app_config.dart` and change:

```dart
static const String restaurantName = 'YOUR RESTAURANT NAME';
static const Color primaryColor = Color(0xFFYOURCOLOR);
static const String contactPhone = 'YOUR PHONE';
```

### Step 2: Add Your Logo
Replace the placeholder icon in `assets/images/` with your logo.

### Step 3: Replace Dummy Menu Data
Edit `lib/services/menu_data_service.dart` and connect to your API or update the dummy data.

---

## 📱 Test Features

### Demo Login
- Email: any@email.com
- Password: password123

### Demo Promo Codes
- **SAVE10** - 10% discount
- **FREESHIP** - Free delivery

---

## 🏗️ Build for Production

### Android
```powershell
flutter build apk --release
```

### iOS
```powershell
flutter build ios --release
```

---

## 📦 What's Included

✅ Splash Screen with animation  
✅ 3-slide Onboarding  
✅ Login & Signup screens  
✅ Home with categories & search  
✅ Menu with filters  
✅ Cart with promo codes  
✅ Order tracking UI  
✅ Profile & settings  
✅ Light & Dark mode  
✅ English & Arabic (RTL)  
✅ Reusable components  
✅ Clean architecture  

---

## 🛠️ Tech Stack

- **Framework**: Flutter 3+
- **State Management**: Provider
- **Architecture**: MVVM
- **UI**: Material Design 3
- **Fonts**: Google Fonts (Poppins)

---

## 🔧 Common Commands

```powershell
# Run app
flutter run

# Run on specific device
flutter run -d chrome
flutter run -d windows

# Build APK
flutter build apk

# Clean project
flutter clean

# Get dependencies
flutter pub get

# Analyze code
flutter analyze

# Format code
flutter format lib/
```

---

## 📁 Key Files to Modify

1. **`lib/core/app_config.dart`** - All branding & configuration
2. **`lib/services/menu_data_service.dart`** - Menu data
3. **`assets/images/`** - Images & logos
4. **`pubspec.yaml`** - Dependencies

---

## 🎯 Next Steps

1. **Connect to Backend API**
   - Replace dummy data with real API calls
   - Add authentication with Firebase/your backend

2. **Add Payment Integration**
   - Stripe, PayPal, or local payment gateways

3. **Add Push Notifications**
   - Firebase Cloud Messaging

4. **Add Maps**
   - Google Maps for delivery tracking

5. **Deploy**
   - Google Play Store
   - Apple App Store

---

## 💡 Tips

- Change one thing at a time and test
- Use `flutter hot reload` (press `r` in terminal) during development
- All colors update automatically when you change `app_config.dart`
- Test both light and dark modes
- Test RTL layout for Arabic

---

## 🆘 Troubleshooting

### Issue: Dependencies error
```powershell
flutter clean
flutter pub get
```

### Issue: Build errors
```powershell
flutter doctor
flutter analyze
```

### Issue: Can't find devices
```powershell
flutter devices
```

---

**Ready to customize! 🎉**
