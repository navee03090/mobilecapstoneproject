import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/item.dart';

class ApiService {
  // Using JSONPlaceholder API for demonstration
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<Item>> fetchItems() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts?_limit=10'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.asMap().entries.map((entry) {
          final index = entry.key;
          final post = entry.value;
          return Item(
            id: post['id'] ?? index + 1,
            title: post['title'] ?? 'Sample Item ${index + 1}',
            description:
                post['body'] ??
                'This is a sample description for item ${index + 1}',
            imageUrl: 'https://picsum.photos/200/200?random=${index + 1}',
            price: (index + 1) * 10.99,
            category: 'Category ${(index % 3) + 1}',
          );
        }).toList();
      } else {
        throw Exception('Failed to load items: ${response.statusCode}');
      }
    } catch (e) {
      // Return mock data if API fails
      return _getMockItems();
    }
  }

  static List<Item> _getMockItems() {
    return List.generate(10, (index) {
      return Item(
        id: index + 1,
        title: 'Sample Item ${index + 1}',
        description:
            'This is a sample description for item ${index + 1}. It contains detailed information about the product.',
        imageUrl: 'https://picsum.photos/200/200?random=${index + 1}',
        price: (index + 1) * 10.99,
        category: 'Category ${(index % 3) + 1}',
      );
    });
  }

  static Future<Item?> fetchItemById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Item(
          id: data['id'] ?? id,
          title: data['title'] ?? 'Sample Item $id',
          description:
              data['body'] ?? 'This is a sample description for item $id',
          imageUrl: 'https://picsum.photos/200/200?random=$id',
          price: id * 10.99,
          category: 'Category ${(id % 3) + 1}',
        );
      } else {
        throw Exception('Failed to load item: ${response.statusCode}');
      }
    } catch (e) {
      // Return mock data if API fails
      return Item(
        id: id,
        title: 'Sample Item $id',
        description:
            'This is a sample description for item $id. It contains detailed information about the product.',
        imageUrl: 'https://picsum.photos/200/200?random=$id',
        price: id * 10.99,
        category: 'Category ${(id % 3) + 1}',
      );
    }
  }
}
