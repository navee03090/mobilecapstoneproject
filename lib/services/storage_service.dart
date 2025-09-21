import 'package:shared_preferences/shared_preferences.dart';
import '../models/item.dart';

class StorageService {
  static const String _favoritesKey = 'favorite_items';
  static const String _userPreferencesKey = 'user_preferences';

  // Save item to favorites
  static Future<bool> addToFavorites(Item item) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();

      // Check if item already exists
      if (favorites.any((fav) => fav.id == item.id)) {
        return false; // Already in favorites
      }

      favorites.add(item);
      final favoritesJson = favorites.map((item) => item.toJson()).toList();
      await prefs.setStringList(
        _favoritesKey,
        favoritesJson.map((json) => json.toString()).toList(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Remove item from favorites
  static Future<bool> removeFromFavorites(int itemId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favorites = await getFavorites();
      favorites.removeWhere((item) => item.id == itemId);

      final favoritesJson = favorites.map((item) => item.toJson()).toList();
      await prefs.setStringList(
        _favoritesKey,
        favoritesJson.map((json) => json.toString()).toList(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get all favorite items
  static Future<List<Item>> getFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favoritesList = prefs.getStringList(_favoritesKey) ?? [];

      return favoritesList.map((itemString) {
        // Parse the item from string format
        final parts = itemString.split(',');
        final itemData = <String, dynamic>{};
        for (String part in parts) {
          final keyValue = part.split(':');
          if (keyValue.length == 2) {
            final key = keyValue[0].trim();
            final value = keyValue[1].trim();
            if (key == 'id') {
              itemData[key] = int.tryParse(value) ?? 0;
            } else if (key == 'price') {
              itemData[key] = double.tryParse(value) ?? 0.0;
            } else {
              itemData[key] = value;
            }
          }
        }
        return Item.fromJson(itemData);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  // Check if item is in favorites
  static Future<bool> isFavorite(int itemId) async {
    final favorites = await getFavorites();
    return favorites.any((item) => item.id == itemId);
  }

  // Save user preferences
  static Future<bool> saveUserPreference(String key, String value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('${_userPreferencesKey}_$key', value);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get user preference
  static Future<String?> getUserPreference(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('${_userPreferencesKey}_$key');
    } catch (e) {
      return null;
    }
  }

  // Save app data
  static Future<bool> saveAppData(String key, String data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, data);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get app data
  static Future<String?> getAppData(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(key);
    } catch (e) {
      return null;
    }
  }
}
