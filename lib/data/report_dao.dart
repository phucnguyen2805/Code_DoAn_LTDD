import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import 'database_helper.dart';

class ReportDao {
  final dbHelper = DatabaseHelper.instance;
  final uuid = const Uuid();

  /// 1. User báo cáo tin đăng
  Future<String> createReport(
    String reporterId,
    String bookId,
    String reason,
    String? description,
  ) async {
    final db = await dbHelper.database;

    // Kiểm tra xem sách có đang ở trạng thái approved
    final book = await db.query(
      'Books',
      columns: ['status'],
      where: 'id = ?',
      whereArgs: [bookId],
    );

    if (book.isEmpty) throw Exception('Sách không tồn tại.');
    if (book.first['status'] != 'approved') {
      throw Exception('Không thể báo cáo tin đăng chưa được công khai.');
    }

    final id = uuid.v4();
    final now = DateTime.now().toIso8601String();

    try {
      await db.insert('BookReports', {
        'id': id,
        'reporter_id': reporterId,
        'book_id': bookId,
        'reason': reason,
        'description': description,
        'status': 'open',
        'created_at': now,
        'updated_at': now,
      });
      return id;
    } on DatabaseException catch (e) {
      if (e.isUniqueConstraintError()) {
        throw Exception('Bạn đã báo cáo tin đăng này trước đó rồi.');
      }
      rethrow;
    }
  }

  /// 2. Lấy danh sách báo cáo cho Admin (kèm thông tin sách và user gửi)
  Future<List<Map<String, dynamic>>> getReports({String? status}) async {
    final db = await dbHelper.database;

    String where = '';
    List<dynamic> whereArgs = [];

    if (status != null) {
      where = 'r.status = ?';
      whereArgs.add(status);
    }

    final String query =
        '''
      SELECT r.*, 
             b.title as book_title, b.status as book_status, 
             u.username as reporter_name
      FROM BookReports r
      INNER JOIN Books b ON r.book_id = b.id
      INNER JOIN Users u ON r.reporter_id = u.id
      ${where.isNotEmpty ? 'WHERE $where' : ''}
      ORDER BY r.created_at DESC
    ''';

    return await db.rawQuery(query, whereArgs);
  }

  /// 3. Admin xử lý/cập nhật trạng thái báo cáo
  Future<int> updateReportStatus(
    String id,
    String newStatus, {
    String? adminNote,
  }) async {
    final db = await dbHelper.database;
    final now = DateTime.now().toIso8601String();

    Map<String, dynamic> updateData = {'status': newStatus, 'updated_at': now};

    if (adminNote != null) {
      updateData['admin_note'] = adminNote;
    }

    return await db.update(
      'BookReports',
      updateData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
