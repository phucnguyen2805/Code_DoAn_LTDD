import 'package:flutter/material.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';

  final List<Map<String, dynamic>> _users = [
    {'id': 1, 'name': 'Nguyễn Văn A', 'email': 'nguyenvana@gmail.com', 'phone': '0901234567', 'avatar': 'N', 'joined': '01/01/2024', 'posts': 12, 'sold': 8, 'rating': 4.9, 'status': 'active', 'role': 'user', 'reported': 0},
    {'id': 2, 'name': 'Trần Thị B', 'email': 'tranthib@gmail.com', 'phone': '0912345678', 'avatar': 'T', 'joined': '15/02/2024', 'posts': 5, 'sold': 3, 'rating': 4.7, 'status': 'active', 'role': 'user', 'reported': 0},
    {'id': 3, 'name': 'Lê Minh Spam', 'email': 'spam123@gmail.com', 'phone': '0923456789', 'avatar': 'L', 'joined': '20/03/2024', 'posts': 45, 'sold': 0, 'rating': 1.2, 'status': 'locked', 'role': 'user', 'reported': 7},
    {'id': 4, 'name': 'Phạm Quốc D', 'email': 'phamquocd@gmail.com', 'phone': '0934567890', 'avatar': 'P', 'joined': '05/04/2024', 'posts': 20, 'sold': 15, 'rating': 4.8, 'status': 'active', 'role': 'user', 'reported': 0},
    {'id': 5, 'name': 'Vũ Hương E', 'email': 'vuhuonge@gmail.com', 'phone': '0945678901', 'avatar': 'V', 'joined': '10/05/2024', 'posts': 3, 'sold': 2, 'rating': 4.5, 'status': 'active', 'role': 'user', 'reported': 1},
    {'id': 6, 'name': 'Hoàng Fake', 'email': 'fake_account@gmail.com', 'phone': '0956789012', 'avatar': 'H', 'joined': '01/06/2024', 'posts': 2, 'sold': 0, 'rating': 0.0, 'status': 'locked', 'role': 'user', 'reported': 3},
    {'id': 7, 'name': 'Đinh Thị G', 'email': 'dinhthig@gmail.com', 'phone': '0967890123', 'avatar': 'Đ', 'joined': '20/06/2024', 'posts': 8, 'sold': 6, 'rating': 4.6, 'status': 'active', 'role': 'user', 'reported': 0},
  ];

  List<Map<String, dynamic>> get _activeUsers => _users.where((u) => u['status'] == 'active').toList();
  List<Map<String, dynamic>> get _lockedUsers => _users.where((u) => u['status'] == 'locked').toList();

  List<Map<String, dynamic>> _filtered(List<Map<String, dynamic>> list) {
    if (_searchQuery.isEmpty) return list;
    return list.where((u) =>
    u['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
        u['email'].toString().toLowerCase().contains(_searchQuery.toLowerCase()) ||
        u['phone'].toString().contains(_searchQuery)
    ).toList();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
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
        title: const Text('Quản lý người dùng', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Text('${_users.length} users', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                  child: TextField(
                    controller: _searchCtrl,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: const InputDecoration(
                      hintText: 'Tìm tên, email, số điện thoại...',
                      hintStyle: TextStyle(color: Colors.white60, fontSize: 13),
                      prefixIcon: Icon(Icons.search, color: Colors.white60, size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 10),
                    ),
                    onChanged: (v) => setState(() => _searchQuery = v),
                  ),
                ),
              ),
              TabBar(
                controller: _tabController,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white60,
                indicatorColor: Colors.white,
                indicatorWeight: 2.5,
                tabs: [
                  Tab(text: 'Đang hoạt động (${_activeUsers.length})'),
                  Tab(text: 'Bị khoá (${_lockedUsers.length})'),
                ],
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildUserList(_filtered(_activeUsers), isLocked: false),
          _buildUserList(_filtered(_lockedUsers), isLocked: true),
        ],
      ),
    );
  }

  Widget _buildUserList(List<Map<String, dynamic>> users, {required bool isLocked}) {
    if (users.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(isLocked ? Icons.lock_open : Icons.people_outline, size: 56, color: Colors.grey[300]),
          const SizedBox(height: 12),
          Text(isLocked ? 'Không có tài khoản bị khoá' : 'Không tìm thấy người dùng',
              style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14)),
        ]),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: users.length,
      itemBuilder: (context, i) => _buildUserCard(context, users[i]),
    );
  }

  Widget _buildUserCard(BuildContext context, Map<String, dynamic> user) {
    final isLocked = user['status'] == 'locked';
    final hasReport = (user['reported'] as int) > 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isLocked ? Border.all(color: Colors.red.withOpacity(0.3), width: 1) : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: isLocked ? Colors.grey[300] : const Color(0xFF6C3EB8),
                      child: Text(user['avatar'], style: TextStyle(color: isLocked ? Colors.grey : Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    if (isLocked)
                      Positioned(right: 0, bottom: 0,
                        child: Container(
                          width: 16, height: 16,
                          decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          child: const Icon(Icons.lock, size: 10, color: Colors.white),
                        ),
                      ),
                    if (hasReport && !isLocked)
                      Positioned(right: 0, bottom: 0,
                        child: Container(
                          width: 16, height: 16,
                          decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                          child: Center(child: Text('${user['reported']}', style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold))),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(user['name'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isLocked ? Colors.grey : const Color(0xFF1A1A2E))),
                          if (hasReport) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(6)),
                              child: Text('${user['reported']} báo cáo', style: const TextStyle(fontSize: 9, color: Colors.orange, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      Text(user['email'], style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                      Text(user['phone'], style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: isLocked ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(isLocked ? '🔒 Khoá' : '✅ Hoạt động',
                          style: TextStyle(fontSize: 10, color: isLocked ? Colors.red : Colors.green, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 4),
                    Text('Từ ${user['joined']}', style: const TextStyle(fontSize: 10, color: Color(0xFFBDBDBD))),
                  ],
                ),
              ],
            ),
          ),

          // Stats row
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Row(
              children: [
                _buildMiniStat('📦', '${user['posts']} tin'),
                _buildMiniStat('✅', '${user['sold']} bán'),
                _buildMiniStat('⭐', '${user['rating']}'),
                const Spacer(),
                // Action buttons
                _buildActionChip(
                  icon: Icons.info_outline,
                  label: 'Chi tiết',
                  color: const Color(0xFF6C3EB8),
                  onTap: () => _showUserDetail(context, user),
                ),
                const SizedBox(width: 8),
                _buildActionChip(
                  icon: isLocked ? Icons.lock_open : Icons.lock_outline,
                  label: isLocked ? 'Mở khoá' : 'Khoá',
                  color: isLocked ? Colors.green : Colors.red,
                  onTap: () => _toggleLock(context, user),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniStat(String emoji, String val) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 3),
          Text(val, style: const TextStyle(fontSize: 11, color: Color(0xFF757575), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildActionChip({required IconData icon, required String label, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
            Text(label, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  void _toggleLock(BuildContext context, Map<String, dynamic> user) {
    final isLocked = user['status'] == 'locked';
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(isLocked ? Icons.lock_open : Icons.lock, color: isLocked ? Colors.green : Colors.red),
            const SizedBox(width: 8),
            Text(isLocked ? 'Mở khoá tài khoản' : 'Khoá tài khoản', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(isLocked
                ? 'Bạn có chắc muốn mở khoá tài khoản của "${user['name']}"?'
                : 'Bạn có chắc muốn khoá tài khoản của "${user['name']}"?'),
            if (!isLocked) ...[
              const SizedBox(height: 12),
              const Text('Lý do khoá:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 8),
              ...[
                'Vi phạm quy định đăng tin',
                'Tài khoản spam',
                'Gian lận / lừa đảo',
                'Nội dung không phù hợp',
              ].map((r) => GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      const Icon(Icons.radio_button_unchecked, size: 16, color: Color(0xFF9E9E9E)),
                      const SizedBox(width: 8),
                      Text(r, style: const TextStyle(fontSize: 13)),
                    ],
                  ),
                ),
              )),
            ],
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E)))),
          ElevatedButton(
            onPressed: () {
              setState(() => user['status'] = isLocked ? 'active' : 'locked');
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text(isLocked ? '✅ Đã mở khoá ${user['name']}' : '🔒 Đã khoá ${user['name']}'),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                backgroundColor: isLocked ? Colors.green : Colors.red,
              ));
            },
            style: ElevatedButton.styleFrom(backgroundColor: isLocked ? Colors.green : Colors.red, elevation: 0),
            child: Text(isLocked ? 'Mở khoá' : 'Khoá', style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showUserDetail(BuildContext context, Map<String, dynamic> user) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.6,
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
              Row(
                children: [
                  CircleAvatar(radius: 30, backgroundColor: const Color(0xFF6C3EB8), child: Text(user['avatar'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22))),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text('ID: #${user['id']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                      Text('Tham gia: ${user['joined']}', style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _detailRow(Icons.email_outlined, 'Email', user['email']),
              _detailRow(Icons.phone_outlined, 'Điện thoại', user['phone']),
              _detailRow(Icons.inventory_2_outlined, 'Tin đăng', '${user['posts']} tin'),
              _detailRow(Icons.check_circle_outline, 'Đã bán', '${user['sold']} cuốn'),
              _detailRow(Icons.star_outline, 'Đánh giá', '${user['rating']} / 5.0'),
              _detailRow(Icons.report_outlined, 'Báo cáo', '${user['reported']} lần'),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () { Navigator.pop(context); _toggleLock(context, user); },
                    icon: Icon(user['status'] == 'locked' ? Icons.lock_open : Icons.lock_outline, size: 16),
                    label: Text(user['status'] == 'locked' ? 'Mở khoá' : 'Khoá tài khoản'),
                    style: OutlinedButton.styleFrom(foregroundColor: user['status'] == 'locked' ? Colors.green : Colors.red, side: BorderSide(color: user['status'] == 'locked' ? Colors.green : Colors.red)),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF9E9E9E)),
          const SizedBox(width: 10),
          Text('$label: ', style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
          Text(value, style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 13, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}