import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'database_helper.dart';

class FavoriteDao {
  final dbHelper = DatabaseHelper.instance;
  final uuid = const Uuid();

  /// 1. Thêm vào danh sách yêu thích
  Future<String> addFavorite(String userId, String bookId) async {
    final db = await dbHelper.database;

    // Kiểm tra xem sách có đang ở trạng thái approved không
    final book = await db.query(
      'Books',
      columns: ['status'],
      where: 'id = ?',
      whereArgs: [bookId],
    );

    if (book.isEmpty) throw Exception('Sách không tồn tại.');
    if (book.first['status'] != 'approved') {
      throw Exception('Chỉ có thể thêm sách đã được duyệt vào mục yêu thích.');
    }

    final id = uuid.v4();
    final now = DateTime.now().toIso8601String();

    try {
      await db.insert('Favorites', {
        'id': id,
        'user_id': userId,
        'book_id': bookId,
        'created_at': now,
      });
      return id;
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw Exception('Sách này đã nằm trong danh sách yêu thích của bạn.');
      }
      rethrow;
    }
  }

  /// 2. Xóa khỏi danh sách yêu thích
  Future<int> removeFavorite(String userId, String bookId) async {
    final db = await dbHelper.database;
    return await db.delete(
      'Favorites',
      where: 'user_id = ? AND book_id = ?',
      whereArgs: [userId, bookId],
    );
  }

  /// 3. Lấy danh sách yêu thích của một user (kèm thông tin sách)
  Future<List<Map<String, dynamic>>> getUserFavorites(String userId) async {
    final db = await dbHelper.database;

    // JOIN giữa bảng Favorites và Books để lấy thông tin sách
    final String query = '''
      SELECT f.id as favorite_id, f.created_at as favorited_at, b.* 
      FROM Favorites f
      INNER JOIN Books b ON f.book_id = b.id
      WHERE f.user_id = ? AND b.status = 'approved'
      ORDER BY f.created_at DESC
    ''';

    return await db.rawQuery(query, [userId]);
  }
}
