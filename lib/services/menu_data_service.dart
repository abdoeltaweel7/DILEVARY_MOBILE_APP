import '../models/category.dart';
import '../models/menu_item.dart';

/// Dummy data service - Replace with real API calls
class MenuDataService {
  static List<Category> getCategories() {
    return [
      Category(id: '1', name: 'Popular', icon: '🔥', order: 0),
      Category(id: '2', name: 'Pizza', icon: '🍕', order: 1),
      Category(id: '3', name: 'Burgers', icon: '🍔', order: 2),
      Category(id: '4', name: 'Pasta', icon: '🍝', order: 3),
      Category(id: '5', name: 'Salads', icon: '🥗', order: 4),
      Category(id: '6', name: 'Desserts', icon: '🍰', order: 5),
      Category(id: '7', name: 'Drinks', icon: '🥤', order: 6),
    ];
  }

  static List<MenuItem> getMenuItems() {
    return [
      // Pizza
      MenuItem(
        id: '1',
        name: 'Margherita Pizza',
        description: 'Classic pizza with fresh mozzarella, tomatoes, and basil',
        price: 12.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '2',
        tags: ['Vegetarian'],
        isPopular: true,
        preparationTime: 20,
        customizations: [
          MenuItemCustomization(
            id: 'size',
            name: 'Size',
            type: CustomizationType.single,
            isRequired: true,
            options: [
              CustomizationOption(
                  id: 'small', name: 'Small (9")', additionalPrice: 0),
              CustomizationOption(
                  id: 'medium', name: 'Medium (12")', additionalPrice: 3),
              CustomizationOption(
                  id: 'large', name: 'Large (15")', additionalPrice: 6),
            ],
          ),
          MenuItemCustomization(
            id: 'toppings',
            name: 'Extra Toppings',
            type: CustomizationType.multiple,
            options: [
              CustomizationOption(
                  id: 'mushrooms', name: 'Mushrooms', additionalPrice: 1.5),
              CustomizationOption(
                  id: 'olives', name: 'Olives', additionalPrice: 1),
              CustomizationOption(
                  id: 'peppers', name: 'Bell Peppers', additionalPrice: 1),
            ],
          ),
        ],
      ),
      MenuItem(
        id: '2',
        name: 'Pepperoni Pizza',
        description: 'Loaded with pepperoni and melted mozzarella cheese',
        price: 14.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '2',
        isPopular: true,
        preparationTime: 20,
        customizations: [
          MenuItemCustomization(
            id: 'size',
            name: 'Size',
            type: CustomizationType.single,
            isRequired: true,
            options: [
              CustomizationOption(
                  id: 'small', name: 'Small (9")', additionalPrice: 0),
              CustomizationOption(
                  id: 'medium', name: 'Medium (12")', additionalPrice: 3),
              CustomizationOption(
                  id: 'large', name: 'Large (15")', additionalPrice: 6),
            ],
          ),
        ],
      ),

      // Burgers
      MenuItem(
        id: '3',
        name: 'Classic Cheeseburger',
        description:
            'Juicy beef patty with cheddar, lettuce, tomato, and special sauce',
        price: 10.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '3',
        isPopular: true,
        preparationTime: 15,
        customizations: [
          MenuItemCustomization(
            id: 'patty',
            name: 'Patty Type',
            type: CustomizationType.single,
            isRequired: true,
            options: [
              CustomizationOption(id: 'beef', name: 'Beef', additionalPrice: 0),
              CustomizationOption(
                  id: 'chicken', name: 'Chicken', additionalPrice: 0),
              CustomizationOption(
                  id: 'veggie', name: 'Veggie', additionalPrice: 0),
            ],
          ),
          MenuItemCustomization(
            id: 'extras',
            name: 'Add Extras',
            type: CustomizationType.multiple,
            options: [
              CustomizationOption(
                  id: 'bacon', name: 'Bacon', additionalPrice: 2),
              CustomizationOption(
                  id: 'cheese', name: 'Extra Cheese', additionalPrice: 1.5),
              CustomizationOption(
                  id: 'avocado', name: 'Avocado', additionalPrice: 2.5),
            ],
          ),
        ],
      ),
      MenuItem(
        id: '4',
        name: 'BBQ Bacon Burger',
        description: 'Beef patty with crispy bacon, BBQ sauce, and onion rings',
        price: 13.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '3',
        preparationTime: 18,
      ),

      // Pasta
      MenuItem(
        id: '5',
        name: 'Spaghetti Carbonara',
        description: 'Creamy pasta with bacon, egg, and parmesan cheese',
        price: 13.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '4',
        isNew: true,
        preparationTime: 15,
      ),
      MenuItem(
        id: '6',
        name: 'Penne Arrabbiata',
        description: 'Spicy tomato sauce with garlic and red pepper',
        price: 11.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '4',
        tags: ['Vegetarian', 'Spicy'],
        preparationTime: 12,
      ),

      // Salads
      MenuItem(
        id: '7',
        name: 'Caesar Salad',
        description: 'Romaine lettuce, croutons, parmesan, and Caesar dressing',
        price: 8.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '5',
        tags: ['Vegetarian', 'Healthy'],
        preparationTime: 5,
      ),
      MenuItem(
        id: '8',
        name: 'Greek Salad',
        description: 'Fresh vegetables, olives, feta cheese, and olive oil',
        price: 9.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '5',
        tags: ['Vegetarian', 'Healthy'],
        isNew: true,
        preparationTime: 5,
      ),

      // Desserts
      MenuItem(
        id: '9',
        name: 'Chocolate Lava Cake',
        description:
            'Warm chocolate cake with molten center, served with ice cream',
        price: 6.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '6',
        isPopular: true,
        preparationTime: 8,
      ),
      MenuItem(
        id: '10',
        name: 'Tiramisu',
        description: 'Classic Italian dessert with coffee-soaked ladyfingers',
        price: 7.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '6',
        preparationTime: 5,
      ),

      // Drinks
      MenuItem(
        id: '11',
        name: 'Fresh Lemonade',
        description: 'Homemade lemonade with fresh lemons',
        price: 3.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '7',
        preparationTime: 2,
      ),
      MenuItem(
        id: '12',
        name: 'Iced Coffee',
        description: 'Cold brew coffee served over ice',
        price: 4.99,
        imageUrl: 'https://via.placeholder.com/300x200',
        categoryId: '7',
        preparationTime: 3,
      ),
    ];
  }

  static List<MenuItem> getPopularItems() {
    return getMenuItems().where((item) => item.isPopular).toList();
  }

  static List<MenuItem> getNewItems() {
    return getMenuItems().where((item) => item.isNew).toList();
  }

  static List<MenuItem> getItemsByCategory(String categoryId) {
    if (categoryId == '1') {
      // Popular category
      return getPopularItems();
    }
    return getMenuItems()
        .where((item) => item.categoryId == categoryId)
        .toList();
  }

  static MenuItem? getItemById(String id) {
    try {
      return getMenuItems().firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<MenuItem> searchItems(String query) {
    final lowerQuery = query.toLowerCase();
    return getMenuItems().where((item) {
      return item.name.toLowerCase().contains(lowerQuery) ||
          item.description.toLowerCase().contains(lowerQuery) ||
          item.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }
}
