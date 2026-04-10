import 'package:flutter/material.dart';
import 'post_screen.dart';

class ManageScreen extends StatefulWidget {
  const ManageScreen({super.key});

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mutable data để demo xóa/ẩn
  final List<Map<String, dynamic>> _activeListings = [
    {'id': 1, 'title': 'Đắc Nhân Tâm', 'price': 45000, 'views': 150, 'favorites': 12, 'emoji': '📘', 'condition': 'Mới 90%', 'timeAgo': '2 ngày trước', 'status': 'active'},
    {'id': 2, 'title': 'Nhà Giả Kim', 'price': 38000, 'views': 89, 'favorites': 7, 'emoji': '📘', 'condition': 'Mới 95%', 'timeAgo': '5 ngày trước', 'status': 'active'},
    {'id': 3, 'title': 'Sapiens', 'price': 65000, 'views': 201, 'favorites': 24, 'emoji': '📘', 'condition': 'Mới 88%', 'timeAgo': '1 tuần trước', 'status': 'active'},
  ];

  final List<Map<String, dynamic>> _soldListings = [
    {'id': 4, 'title': 'Tôi Tài Giỏi', 'price': 52000, 'views': 310, 'favorites': 18, 'emoji': '📘', 'condition': 'Mới 85%', 'timeAgo': '10 ngày trước', 'soldDate': '20/06/2024'},
    {'id': 5, 'title': 'Cây Cam Ngọt Của Tôi', 'price': 35000, 'views': 178, 'favorites': 9, 'emoji': '📘', 'condition': 'Mới 80%', 'timeAgo': '2 tuần trước', 'soldDate': '15/06/2024'},
  ];

  final List<Map<String, dynamic>> _hiddenListings = [];

  String _formatPrice(int price) {
    if (price >= 1000) {
      return '${price ~/ 1000}.${(price % 1000).toString().padLeft(3, '0')}đ';
    }
    return '${price}đ';
  }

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

  // Summary stats
  int get _totalViews => [..._activeListings, ..._soldListings].fold(0, (sum, b) => sum + (b['views'] as int));
  int get _totalFavorites => [..._activeListings, ..._soldListings].fold(0, (sum, b) => sum + (b['favorites'] as int));
  int get _totalRevenue => _soldListings.fold(0, (sum, b) => sum + (b['price'] as int));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Quản lý tin đăng', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: Color(0xFF1565C0), size: 28),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PostScreen())),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1565C0),
          unselectedLabelColor: const Color(0xFF9E9E9E),
          indicatorColor: const Color(0xFF1565C0),
          indicatorWeight: 2.5,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          unselectedLabelStyle: const TextStyle(fontSize: 13),
          tabs: [
            Tab(text: 'Đang bán (${_activeListings.length})'),
            Tab(text: 'Đã bán (${_soldListings.length})'),
            Tab(text: 'Ẩn (${_hiddenListings.length})'),
          ],
        ),
      ),
      body: Column(
        children: [
          _buildStatsRow(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildActiveTab(),
                _buildSoldTab(),
                _buildHiddenTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        children: [
          _buildStat('', '$_totalViews', 'Lượt xem'),
          _buildStatDivider(),
          _buildStat('', '$_totalFavorites', 'Yêu thích'),
          _buildStatDivider(),
          _buildStat('', '${_formatPrice(_totalRevenue)}', 'Doanh thu'),
          _buildStatDivider(),
          _buildStat('', '${_soldListings.length}', 'Đã bán'),
        ],
      ),
    );
  }

  Widget _buildStat(String emoji, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E))),
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E))),
        ],
      ),
    );
  }

  Widget _buildStatDivider() => Container(width: 1, height: 36, color: const Color(0xFFE0E0E0));

  // ── TAB ĐANG BÁN ──
  Widget _buildActiveTab() {
    if (_activeListings.isEmpty) return _buildEmptyState('Chưa có tin đang bán', 'Đăng bán sách ngay để bắt đầu!', Icons.inventory_2_outlined);
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _activeListings.length,
      itemBuilder: (context, i) => _buildActiveCard(context, _activeListings[i], i),
    );
  }

  Widget _buildActiveCard(BuildContext context, Map<String, dynamic> listing, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Book thumb
                Container(
                  width: 64, height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F4FD),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(child: Text(listing['emoji'], style: const TextStyle(fontSize: 34))),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(listing['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E)), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                          Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
                            child: Text(listing['condition'], style: const TextStyle(fontSize: 10, color: Color(0xFF4CAF50), fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 6),
                          Text(listing['timeAgo'], style: const TextStyle(fontSize: 11, color: Color(0xFFBDBDBD))),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(_formatPrice(listing['price'] as int), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1565C0))),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.visibility_outlined, size: 13, color: Color(0xFF9E9E9E)),
                          Text('  ${listing['views']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                          const SizedBox(width: 14),
                          const Icon(Icons.favorite_border, size: 13, color: Color(0xFF9E9E9E)),
                          Text('  ${listing['favorites']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Action buttons
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
            ),
            child: Row(
              children: [
                _buildActionBtn(Icons.edit_outlined, 'Sửa', const Color(0xFF1565C0), () => _editListing(context, index)),
                _buildDividerV(),
                _buildActionBtn(Icons.mark_as_unread_outlined, 'Đánh dấu bán', const Color(0xFF4CAF50), () => _markSold(context, index)),
                _buildDividerV(),
                _buildActionBtn(Icons.visibility_off_outlined, 'Ẩn tin', const Color(0xFFFF9800), () => _hideListing(context, index)),
                _buildDividerV(),
                _buildActionBtn(Icons.delete_outline, 'Xoá', Colors.red, () => _deleteListing(context, index)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBtn(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(height: 2),
              Text(label, style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDividerV() => Container(width: 1, height: 36, color: const Color(0xFFE0E0E0));

  // ── TAB ĐÃ BÁN ──
  Widget _buildSoldTab() {
    if (_soldListings.isEmpty) return _buildEmptyState('Chưa có sách nào được bán', 'Hãy tiếp tục đăng tin để bán sách nhanh hơn!', Icons.shopping_bag_outlined);
    return Column(
      children: [
        // Revenue summary
        Container(
          margin: const EdgeInsets.all(14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Text('💰', style: TextStyle(fontSize: 32)),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tổng doanh thu', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text(_formatPrice(_totalRevenue), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
                  Text('Từ ${_soldListings.length} cuốn sách đã bán', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            itemCount: _soldListings.length,
            itemBuilder: (context, i) => _buildSoldCard(_soldListings[i]),
          ),
        ),
      ],
    );
  }

  Widget _buildSoldCard(Map<String, dynamic> listing) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 56, height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(child: Text(listing['emoji'], style: const TextStyle(fontSize: 30))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(listing['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1A1A2E)), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.visibility_outlined, size: 12, color: Color(0xFF9E9E9E)),
                      Text('  ${listing['views']}', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                      const SizedBox(width: 10),
                      const Icon(Icons.favorite_border, size: 12, color: Color(0xFF9E9E9E)),
                      Text('  ${listing['favorites']}', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.check_circle, size: 13, color: Color(0xFF4CAF50)),
                      Text('  Đã bán: ${listing['soldDate']}', style: const TextStyle(fontSize: 11, color: Color(0xFF4CAF50))),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(_formatPrice(listing['price'] as int), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8)),
                  child: const Text('Đã bán', style: TextStyle(fontSize: 10, color: Color(0xFF4CAF50), fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── TAB ẨN ──
  Widget _buildHiddenTab() {
    if (_hiddenListings.isEmpty) return _buildEmptyState('Không có tin đang ẩn', 'Các tin bạn ẩn sẽ xuất hiện ở đây', Icons.visibility_off_outlined);
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: _hiddenListings.length,
      itemBuilder: (context, i) {
        final listing = _hiddenListings[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Opacity(
                  opacity: 0.5,
                  child: Container(
                    width: 56, height: 70,
                    decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
                    child: Center(child: Text(listing['emoji'], style: const TextStyle(fontSize: 30))),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(listing['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF9E9E9E)), maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(_formatPrice(listing['price'] as int), style: const TextStyle(fontSize: 14, color: Color(0xFFBDBDBD))),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _unhideListing(i),
                  icon: const Icon(Icons.visibility_outlined, size: 16),
                  label: const Text('Hiện lại', style: TextStyle(fontSize: 12)),
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFF1565C0)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80, height: 80,
            decoration: BoxDecoration(color: const Color(0xFFF0F4FF), shape: BoxShape.circle),
            child: Icon(icon, size: 38, color: const Color(0xFF1565C0)),
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 6),
          Text(subtitle, style: const TextStyle(fontSize: 13, color: Color(0xFF9E9E9E)), textAlign: TextAlign.center),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Đăng bán ngay'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1565C0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  // ── ACTIONS ──
  void _editListing(BuildContext context, int index) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const PostScreen()));
  }

  void _markSold(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Xác nhận đã bán', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Text('Đánh dấu "${_activeListings[index]['title']}" là đã bán?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E)))),
          ElevatedButton(
            onPressed: () {
              setState(() {
                final item = _activeListings.removeAt(index);
                item['soldDate'] = '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}';
                _soldListings.insert(0, item);
              });
              Navigator.pop(context);
              _showSnack(context, 'Đã đánh dấu bán thành công!');
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4CAF50), elevation: 0),
            child: const Text('Xác nhận', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _hideListing(BuildContext context, int index) {
    setState(() {
      final item = _activeListings.removeAt(index);
      _hiddenListings.add(item);
    });
    _showSnack(context, 'Đã ẩn tin đăng');
  }

  void _unhideListing(int index) {
    setState(() {
      final item = _hiddenListings.removeAt(index);
      _activeListings.insert(0, item);
    });
  }

  void _deleteListing(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Xoá tin đăng', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
        content: Text('Bạn có chắc muốn xoá "${_activeListings[index]['title']}"? Hành động này không thể hoàn tác.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E)))),
          ElevatedButton(
            onPressed: () {
              setState(() => _activeListings.removeAt(index));
              Navigator.pop(context);
              _showSnack(context, 'Đã xoá tin đăng');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 0),
            child: const Text('Xoá', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: const Color(0xFF1A1A2E),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}