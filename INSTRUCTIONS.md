# 🎯 NEXT STEPS - How to Run & Use Your App

## ⚡ Quick Start (5 Minutes)

### 1️⃣ Install Dependencies
```powershell
cd "d:\Dajin PROJECTS\res system\customar app"
flutter pub get
```

### 2️⃣ Run the App
```powershell
flutter run
```

**That's it!** The app will launch on your connected device or emulator.

---

## 🎮 Testing the App

### What to Try:

#### 1. **Splash Screen** (3 seconds)
- Watch animated logo
- See restaurant name from config

#### 2. **Onboarding** (3 slides)
- Swipe through slides
- Tap "Skip" or "Next"
- Tap "Get Started"

#### 3. **Login Screen**
- Enter ANY email (e.g., test@test.com)
- Enter ANY password (at least 6 characters)
- Tap "Login"
- ✅ You'll be logged in (dummy authentication)

#### 4. **Home Screen**
- View restaurant banner with rating, delivery fee, time
- Use search bar to find dishes
- Tap categories to filter
- Scroll popular items horizontally
- See new items grid below
- Tap ❤️ to favorite items
- Tap + to add items to cart
- Notice cart badge updates

#### 5. **Cart Screen**
- Tap cart icon (top right)
- View added items
- See price breakdown
- Try promo code: **SAVE10** (10% off)
- Try promo code: **FREESHIP** (free delivery)
- Tap "Proceed to Checkout" (placeholder)

#### 6. **Profile Screen**
- Tap profile icon (top right)
- View user information
- Toggle **Dark Mode** ← Try this!
- Toggle **Arabic Language** ← Try this!
- View settings menu

#### 7. **Search Feature**
- Go back to Home
- Type "pizza" in search bar
- See filtered results
- Clear search to go back

#### 8. **Theme Switching**
- Go to Profile
- Toggle Dark Mode switch
- Watch entire app change theme!
- Toggle back to Light Mode

---

## 🎨 Customize for YOUR Restaurant

### Step 1: Change Restaurant Name & Colors

Open: **`lib/core/app_config.dart`**

Change these lines:
```dart
static const String restaurantName = 'YOUR RESTAURANT NAME HERE';
static const String restaurantTagline = 'Your tagline here';
static const Color primaryColor = Color(0xFFFF6B35); // Change this hex color
```

Save and hot reload (press `r` in terminal) to see changes!

### Step 2: Change Contact Info

Same file:
```dart
static const String contactPhone = '+1 (YOUR) PHONE-NUMBER';
static const String contactEmail = 'your@email.com';
static const String address = 'Your restaurant address';
```

### Step 3: Change Business Settings

```dart
static const double deliveryFee = 2.99;  // Your delivery fee
static const double minimumOrderAmount = 10.00;  // Your minimum
static const double taxRate = 0.08;  // Your tax rate (8% = 0.08)
```

### Step 4: Change Menu Items

Open: **`lib/services/menu_data_service.dart`**

Add/edit menu items:
```dart
MenuItem(
  id: 'YOUR_ID',
  name: 'Your Dish Name',
  description: 'Description',
  price: 12.99,
  imageUrl: 'URL or leave placeholder',
  categoryId: '2',  // Pizza category
  isPopular: true,  // Show in popular?
  isNew: false,     // Show in new items?
),
```

---

## 📱 Build for Release

### Android APK
```powershell
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### iOS IPA
```powershell
flutter build ios --release
```

---

## 🔧 Common Tasks

### Run on specific device
```powershell
# List devices
flutter devices

# Run on Chrome (web)
flutter run -d chrome

# Run on Windows
flutter run -d windows

# Run on connected phone
flutter run -d [device-id]
```

### Hot Reload (during development)
Press `r` in the terminal while app is running

### Hot Restart (full restart)
Press `R` (capital R) in the terminal

### Clean project (if issues)
```powershell
flutter clean
flutter pub get
flutter run
```

---

## 🎯 What Works Now

✅ **Navigation**: All main screens connected  
✅ **Authentication**: Dummy login (ready for real API)  
✅ **Home Screen**: Full featured  
✅ **Search**: Working search functionality  
✅ **Cart**: Add items, see total, apply promo codes  
✅ **Favorites**: Heart button toggles favorites  
✅ **Dark Mode**: Complete theme switching  
✅ **Language**: English/Arabic toggle  
✅ **State Management**: Reactive UI with Provider  
✅ **Reusable UI**: All components from config  

---

## 📝 What Needs API Connection

🔌 **These currently use dummy data**:
- Menu items (replace in `menu_data_service.dart`)
- Authentication (replace in `auth_provider.dart`)
- Orders (add your order API)
- Addresses (add your address API)

---

## 💡 Pro Tips

1. **Development**:
   - Keep `flutter run` running
   - Make changes to code
   - Press `r` to hot reload
   - Changes appear instantly!

2. **Testing**:
   - Test dark mode
   - Test Arabic (RTL layout)
   - Test on different screen sizes
   - Test cart with many items

3. **Customization**:
   - Change ONE color in config → entire app updates
   - Add menu items in service → home screen updates
   - Modify widgets once → used everywhere

---

## 🚀 Ready to Deploy?

### Pre-Deployment Checklist:
- [ ] Changed restaurant name in config
- [ ] Changed colors to match brand
- [ ] Updated menu items
- [ ] Added real restaurant images
- [ ] Connected to real API
- [ ] Tested on real device
- [ ] Tested light & dark modes
- [ ] Added Firebase/backend auth
- [ ] Added payment processing
- [ ] Tested checkout flow
- [ ] Set up analytics
- [ ] Created app icons
- [ ] Created splash screens
- [ ] Tested on iOS (if deploying to iOS)
- [ ] Built release version
- [ ] Tested release version

---

## 🆘 Need Help?

### Flutter Issues
```powershell
flutter doctor  # Check Flutter installation
flutter upgrade  # Update Flutter
```

### App Issues
```powershell
flutter clean  # Clean build files
flutter pub get  # Reinstall dependencies
```

### Still Stuck?
1. Read error messages carefully
2. Check Flutter documentation: https://docs.flutter.dev/
3. Search on Stack Overflow
4. Check GitHub issues for similar problems

---

## 🎓 Learn More

- **Flutter Basics**: https://docs.flutter.dev/get-started
- **Provider State Management**: https://pub.dev/packages/provider
- **Material Design 3**: https://m3.material.io/
- **Flutter Layout**: https://docs.flutter.dev/development/ui/layout

---

## ✅ You're Ready!

Your complete restaurant ordering app is ready to:
- Run and test immediately
- Customize with your branding
- Connect to your backend
- Deploy to app stores

**Start customizing now!** 🚀

---

**Questions? Check README.md, QUICKSTART.md, or STRUCTURE.md for more details!**
