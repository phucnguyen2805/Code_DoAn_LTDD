import 'package:flutter/material.dart';

class AdminPostsScreen extends StatefulWidget {
  const AdminPostsScreen({super.key});

  @override
  State<AdminPostsScreen> createState() => _AdminPostsScreenState();
}

class _AdminPostsScreenState extends State<AdminPostsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _posts = [
    {'id': 101, 'title': 'Đắc Nhân Tâm - Mới 90%', 'author': 'Nguyễn Văn A', 'price': 45000, 'emoji': '📘', 'condition': 'Mới 90%', 'category': 'Tâm lý', 'submittedAt': '10:30 - 22/06', 'status': 'pending', 'description': 'Sách còn mới, không ố vàng, không rách trang.'},
    {'id': 102, 'title': 'Nhà Giả Kim - Paulo Coelho', 'author': 'Trần Thị B', 'price': 38000, 'emoji': '📘', 'condition': 'Mới 95%', 'category': 'Văn học', 'submittedAt': '09:15 - 22/06', 'status': 'pending', 'description': 'Mua về chưa đọc, giữ gìn kỹ.'},
    {'id': 103, 'title': 'Sapiens: Lược Sử Loài Người', 'author': 'Phạm Quốc D', 'price': 65000, 'emoji': '📘', 'condition': 'Mới 88%', 'category': 'Lịch sử', 'submittedAt': '08:00 - 22/06', 'status': 'pending', 'description': 'Bìa cứng, đọc 1 lần.'},
    {'id': 104, 'title': 'Sách lậu không rõ nguồn gốc', 'author': 'Lê Minh Spam', 'price': 5000, 'emoji': '📘', 'condition': 'Mới 50%', 'category': 'Khác', 'submittedAt': '07:45 - 22/06', 'status': 'pending', 'description': 'Không rõ.', 'flagged': true},
    {'id': 105, 'title': 'Tôi Tài Giỏi, Bạn Cũng Thế', 'author': 'Đinh Thị G', 'price': 52000, 'emoji': '📘', 'condition': 'Mới 85%', 'category': 'Kỹ năng', 'submittedAt': '06:00 - 21/06', 'status': 'approved', 'description': 'Sách đọc xong, còn tốt.'},
    {'id': 106, 'title': 'Nội dung vi phạm', 'author': 'Hoàng Fake', 'price': 1000, 'emoji': '📘', 'condition': 'Mới 30%', 'category': 'Khác', 'submittedAt': '05:00 - 21/06', 'status': 'rejected', 'description': 'xxx', 'flagged': true},
    {'id': 107, 'title': 'Muôn Kiếp Nhân Sinh', 'author': 'Vũ Hương E', 'price': 42000, 'emoji': '📘', 'condition': 'Mới 92%', 'category': 'Tâm linh', 'submittedAt': '14:00 - 21/06', 'status': 'approved', 'description': 'Đọc nhẹ nhàng, sách còn mới.'},
  ];

  List<Map<String, dynamic>> get _pending => _posts.where((p) => p['status'] == 'pending').toList();
  List<Map<String, dynamic>> get _approved => _posts.where((p) => p['status'] == 'approved').toList();
  List<Map<String, dynamic>> get _rejected => _posts.where((p) => p['status'] == 'rejected').toList();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EDF8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C3EB8),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Duyệt tin đăng', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          if (_pending.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                onPressed: () => _approveAll(context),
                icon: const Icon(Icons.done_all, color: Colors.white, size: 16),
                label: const Text('Duyệt tất', style: TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          indicatorWeight: 2.5,
          tabs: [
            Tab(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Text('Chờ duyệt'),
                if (_pending.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(10)),
                    child: Text('${_pending.length}', style: const TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ]),
            ),
            Tab(text: 'Đã duyệt (${_approved.length})'),
            Tab(text: 'Từ chối (${_rejected.length})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPostList(context, _pending, isPending: true),
          _buildPostList(context, _approved, isPending: false),
          _buildPostList(context, _rejected, isPending: false),
        ],
      ),
    );
  }

  Widget _buildPostList(BuildContext context, List<Map<String, dynamic>> posts, {required bool isPending}) {
    if (posts.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(isPending ? Icons.check_circle_outline : Icons.article_outlined, size: 56, color: Colors.grey[300]),
          const SizedBox(height: 12),
          Text(isPending ? 'Không có tin chờ duyệt' : 'Chưa có tin nào',
              style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: posts.length,
      itemBuilder: (context, i) => _buildPostCard(context, posts[i], isPending: isPending),
    );
  }

  Widget _buildPostCard(BuildContext context, Map<String, dynamic> post, {required bool isPending}) {
    final isFlagged = post['flagged'] == true;
    final status = post['status'] as String;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isFlagged ? Border.all(color: Colors.red.withOpacity(0.4), width: 1.5) : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 64, height: 80,
                  decoration: BoxDecoration(
                    color: isFlagged ? const Color(0xFFFFEBEE) : const Color(0xFFEDE7F6),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Text(post['emoji'], style: const TextStyle(fontSize: 32))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(post['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1A1A2E)), maxLines: 2, overflow: TextOverflow.ellipsis),
                          ),
                          if (isFlagged)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(6)),
                              child: const Text('Nghi vấn', style: TextStyle(fontSize: 9, color: Colors.red, fontWeight: FontWeight.bold)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('👤 ${post['author']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                      const SizedBox(height: 4),
                      Row(children: [
                        _miniTag(post['condition'], const Color(0xFF4CAF50), const Color(0xFFE8F5E9)),
                        const SizedBox(width: 6),
                        _miniTag(post['category'], const Color(0xFF6C3EB8), const Color(0xFFEDE7F6)),
                      ]),
                      const SizedBox(height: 6),
                      Row(children: [
                        Text('${_fmtPrice(post['price'] as int)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1565C0))),
                        const Spacer(),
                        Text(post['submittedAt'], style: const TextStyle(fontSize: 10, color: Color(0xFFBDBDBD))),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Description preview
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Text('Mô tả: ${post['description']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)), maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(height: 10),

          // Action buttons
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _showPostDetail(context, post),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(color: const Color(0xFFEDE7F6), borderRadius: BorderRadius.circular(8)),
                    child: const Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.visibility_outlined, size: 14, color: Color(0xFF6C3EB8)),
                      SizedBox(width: 4),
                      Text('Xem chi tiết', style: TextStyle(fontSize: 11, color: Color(0xFF6C3EB8), fontWeight: FontWeight.bold)),
                    ]),
                  ),
                ),
                const Spacer(),
                if (isPending || status == 'rejected') ...[
                  GestureDetector(
                    onTap: () => _approvePost(context, post),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8)),
                      child: const Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.check, size: 14, color: Colors.green),
                        SizedBox(width: 4),
                        Text('Duyệt', style: TextStyle(fontSize: 11, color: Colors.green, fontWeight: FontWeight.bold)),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                if (isPending || status == 'approved')
                  GestureDetector(
                    onTap: () => _rejectPost(context, post),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(8)),
                      child: const Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(Icons.close, size: 14, color: Colors.red),
                        SizedBox(width: 4),
                        Text('Từ chối', style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.bold)),
                      ]),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniTag(String label, Color color, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
      child: Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.bold)),
    );
  }

  String _fmtPrice(int p) {
    final s = p.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '${buf}đ';
  }

  void _approvePost(BuildContext context, Map<String, dynamic> post) {
    setState(() => post['status'] = 'approved');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('✅ Đã duyệt: ${post['title']}'),
      backgroundColor: Colors.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _rejectPost(BuildContext context, Map<String, dynamic> post) {
    final reasons = ['Nội dung không phù hợp', 'Hình ảnh kém chất lượng', 'Giá không hợp lý', 'Thông tin không rõ ràng', 'Vi phạm quy định'];
    String selectedReason = reasons[0];

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setS) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Từ chối tin đăng', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('"${post['title']}"', style: const TextStyle(fontSize: 13, fontStyle: FontStyle.italic)),
              const SizedBox(height: 12),
              const Text('Chọn lý do từ chối:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 8),
              ...reasons.map((r) => GestureDetector(
                onTap: () => setS(() => selectedReason = r),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(children: [
                    Icon(selectedReason == r ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                        size: 16, color: selectedReason == r ? Colors.red : const Color(0xFF9E9E9E)),
                    const SizedBox(width: 8),
                    Text(r, style: TextStyle(fontSize: 13, color: selectedReason == r ? Colors.red : const Color(0xFF1A1A2E))),
                  ]),
                ),
              )),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E)))),
            ElevatedButton(
              onPressed: () {
                setState(() => post['status'] = 'rejected');
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text('❌ Đã từ chối: ${post['title']}'),
                  backgroundColor: Colors.red,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ));
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 0),
              child: const Text('Từ chối', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _approveAll(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Duyệt tất cả?', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Bạn có chắc muốn duyệt tất cả ${_pending.length} tin đang chờ không?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E)))),
          ElevatedButton(
            onPressed: () {
              setState(() { for (final p in _pending) { p['status'] = 'approved'; } });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: const Text('✅ Đã duyệt tất cả tin đăng'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ));
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6C3EB8), elevation: 0),
            child: const Text('Duyệt tất', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showPostDetail(BuildContext context, Map<String, dynamic> post) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.55,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (_, ctrl) => SingleChildScrollView(
          controller: ctrl,
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 16),
              Center(child: Text(post['emoji'], style: const TextStyle(fontSize: 64))),
              const SizedBox(height: 12),
              Text(post['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1A1A2E))),
              const SizedBox(height: 8),
              _detailRow('Người đăng', post['author']),
              _detailRow('Giá', _fmtPrice(post['price'] as int)),
              _detailRow('Tình trạng', post['condition']),
              _detailRow('Danh mục', post['category']),
              _detailRow('Thời gian', post['submittedAt']),
              const SizedBox(height: 8),
              const Text('Mô tả:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 4),
              Text(post['description'], style: const TextStyle(fontSize: 13, color: Color(0xFF616161))),
              const SizedBox(height: 16),
              if (post['status'] == 'pending')
                Row(children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () { Navigator.pop(context); _approvePost(context, post); },
                      icon: const Icon(Icons.check, size: 16),
                      label: const Text('Duyệt'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () { Navigator.pop(context); _rejectPost(context, post); },
                      icon: const Icon(Icons.close, size: 16),
                      label: const Text('Từ chối'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                    ),
                  ),
                ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
          Text(value, style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}