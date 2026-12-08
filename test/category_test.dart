import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';

void main() {
  group('Category.fromJson', () {
    test('parses category data correctly', () {
      final category = Category.fromJson({
        'idCategory': '1',
        'strCategory': 'Beef',
        'strCategoryThumb': 'https://example.com/beef.jpg',
      });

      expect(category.id, '1');
      expect(category.name, 'Beef');
      expect(category.imageUrl, 'https://example.com/beef.jpg');
    });

    test('handles missing category values', () {
      final category = Category.fromJson({});

      expect(category.id, '');
      expect(category.name, '');
      expect(category.imageUrl, '');
    });
  });
}