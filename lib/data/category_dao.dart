import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'database_helper.dart';

class CategoryDao {
  final dbHelper = DatabaseHelper.instance;
  final uuid = const Uuid();

  /// 1. Thêm danh mục (Admin)
  Future<String> createCategory(Map<String, dynamic> categoryData) async {
    final db = await dbHelper.database;
    final id = uuid.v4();
    final now = DateTime.now().toIso8601String();

    categoryData['id'] = id;
    categoryData['created_at'] = now;
    categoryData['updated_at'] = now;
    categoryData['is_active'] ??= 1; // Mặc định là Active

    await db.insert('Categories', categoryData);
    return id;
  }

  /// 2. Lấy tất cả danh mục (có hỗ trợ cây cha con)
  Future<List<Map<String, dynamic>>> getCategories({
    String? parentId,
    bool activeOnly = true,
  }) async {
    final db = await dbHelper.database;

    String where = '';
    List<dynamic> whereArgs = [];

    if (parentId == null) {
      where = 'parent_id IS NULL'; // Lọc category gốc
    } else {
      where = 'parent_id = ?';
      whereArgs.add(parentId);
    }

    if (activeOnly) {
      where += ' AND is_active = 1';
    }

    final roots = await db.query(
      'Categories',
      where: where,
      whereArgs: whereArgs,
      orderBy: 'name ASC',
    );

    List<Map<String, dynamic>> results = [];

    for (var cat in roots) {
      var categoryMap = Map<String, dynamic>.from(cat);
      // Lấy Subcategories
      categoryMap['sub_categories'] = await db.query(
        'Categories',
        where: 'parent_id = ?',
        whereArgs: [categoryMap['id']],
      );
      results.add(categoryMap);
    }

    return results;
  }
}
