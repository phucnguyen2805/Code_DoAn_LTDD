import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'database_helper.dart';

class BookDao {
  final dbHelper = DatabaseHelper.instance;
  final uuid = const Uuid();

  /// 1. Tạo tin đăng bán sách kèm hình ảnh (Sử dụng Transaction)
  Future<String> createBookWithImages(
    Map<String, dynamic> bookData,
    List<String> imageUrls,
  ) async {
    if (imageUrls.length > 5) {
      throw Exception('Không được upload quá 5 ảnh cho mỗi tin đăng.');
    }

    final db = await dbHelper.database;
    final bookId = uuid.v4();
    final now = DateTime.now().toIso8601String();

    bookData['id'] = bookId;
    bookData['created_at'] = now;
    bookData['updated_at'] = now;
    bookData['status'] = 'draft'; // Trạng thái mặc định

    await db.transaction((txn) async {
      // Thêm sách
      await txn.insert('Books', bookData);

      // Thêm ảnh (nếu có)
      for (int i = 0; i < imageUrls.length; i++) {
        await txn.insert('BookImages', {
          'id': uuid.v4(),
          'book_id': bookId,
          'image_url': imageUrls[i],
          'sort_order': i,
          'created_at': now,
        });
      }
    });

    return bookId;
  }

  /// 2. Lấy danh sách sách (hỗ trợ lọc cơ bản)
  Future<List<Map<String, dynamic>>> getBooks({
    String? categoryId,
    String? status = 'approved',
    String? query,
  }) async {
    final db = await dbHelper.database;
    String where = '1 = 1';
    List<dynamic> whereArgs = [];

    if (categoryId != null) {
      where += ' AND category_id = ?';
      whereArgs.add(categoryId);
    }
    if (status != null) {
      where += ' AND status = ?';
      whereArgs.add(status);
    }
    if (query != null && query.isNotEmpty) {
      where += ' AND (title LIKE ? OR author LIKE ?)';
      whereArgs.addAll(['%$query%', '%$query%']);
    }

    return await db.query(
      'Books',
      where: where,
      whereArgs: whereArgs,
      orderBy: 'created_at DESC',
    );
  }

  /// 3. Lấy chi tiết sách và hình ảnh
  Future<Map<String, dynamic>?> getBookById(String id) async {
    final db = await dbHelper.database;

    final books = await db.query('Books', where: 'id = ?', whereArgs: [id]);
    if (books.isEmpty) return null;

    final book = Map<String, dynamic>.from(books.first);

    // Lấy hình ảnh đi kèm
    final images = await db.query(
      'BookImages',
      where: 'book_id = ?',
      whereArgs: [id],
      orderBy: 'sort_order ASC',
    );

    book['images'] = images;
    return book;
  }

  /// 4. Đổi trạng thái tin đăng (Duyệt, Từ chối, Ẩn, Đã bán, Submit)
  Future<int> updateBookStatus(
    String id,
    String newStatus, {
    String? rejectReason,
  }) async {
    final db = await dbHelper.database;
    final now = DateTime.now().toIso8601String();

    Map<String, dynamic> updateData = {'status': newStatus, 'updated_at': now};

    if (newStatus == 'rejected' && rejectReason != null) {
      updateData['reject_reason'] = rejectReason;
    } else if (newStatus == 'approved') {
      updateData['published_at'] = now;
    }

    return await db.update(
      'Books',
      updateData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// 5. Xóa tin đăng và ảnh (do Cascade đã cấu hình ở DB, hình sẽ tự chia tay)
  Future<int> deleteBook(String id, String requestUserId) async {
    final db = await dbHelper.database;

    // Kiểm tra quyền sở hữu (Security logic cơ bản)
    final book = await db.query(
      'Books',
      columns: ['seller_id'],
      where: 'id = ?',
      whereArgs: [id],
    );
    if (book.isEmpty) throw Exception('Không tìm thấy tin đăng.');
    if (book.first['seller_id'] != requestUserId)
      throw Exception('Không có quyền xóa tin của người khác.');

    return await db.delete('Books', where: 'id = ?', whereArgs: [id]);
  }
}
