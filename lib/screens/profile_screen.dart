import 'package:flutter/material.dart';

// ===================== PROFILE SCREEN =====================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            _buildStats(),
            _buildMenuSection('Quản lý', [
              _buildMenuItem(Icons.inventory_2_outlined, 'Tin đăng của tôi', '5 tin'),
              _buildMenuItem(Icons.favorite_outline, 'Sách yêu thích', '12 cuốn'),
              _buildMenuItem(Icons.history, 'Lịch sử mua hàng', ''),
              _buildMenuItem(Icons.rate_review_outlined, 'Đánh giá của tôi', ''),
            ]),
            const SizedBox(height: 12),
            _buildMenuSection('Tài khoản', [
              _buildMenuItem(Icons.person_outline, 'Thông tin cá nhân', ''),
              _buildMenuItem(Icons.location_on_outlined, 'Địa chỉ của tôi', ''),
              _buildMenuItem(Icons.notifications_outlined, 'Thông báo', ''),
              _buildMenuItem(Icons.security_outlined, 'Bảo mật', ''),
            ]),
            const SizedBox(height: 12),
            _buildMenuSection('Hỗ trợ', [
              _buildMenuItem(Icons.help_outline, 'Trung tâm hỗ trợ', ''),
              _buildMenuItem(Icons.info_outline, 'Về BookMart', ''),
            ]),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity, height: 50,
                child: OutlinedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        title: const Text('Đăng xuất', style: TextStyle(fontWeight: FontWeight.bold)),
                        content: const Text('Bạn có chắc muốn đăng xuất không?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Huỷ', style: TextStyle(color: Color(0xFF9E9E9E))),
                          ),
                          ElevatedButton(
                            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false),
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, elevation: 0),
                            child: const Text('Đăng xuất', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: const Text('Đăng xuất', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ),
      padding: const EdgeInsets.fromLTRB(20, 60, 20, 30),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: Colors.white,
                child: const Text('👤', style: TextStyle(fontSize: 44)),
              ),
              Positioned(
                right: 0, bottom: 0,
                child: Container(
                  width: 28, height: 28,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.camera_alt, size: 16, color: Color(0xFF1565C0)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text('Nguyễn Văn A', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 4),
          const Text('nguyenvana@gmail.com', style: TextStyle(fontSize: 13, color: Colors.white70)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.star, color: Color(0xFFFFC107), size: 16),
              const Text(' 4.9 · ', style: TextStyle(color: Colors.white, fontSize: 13)),
              const Text('Thành viên từ 2023', style: TextStyle(color: Colors.white70, fontSize: 13)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10)],
      ),
      child: Row(
        children: [
          _buildStat('', '23', 'Đã bán'),
          _buildStatDivider(),
          _buildStat('', '15', 'Đã mua'),
          _buildStatDivider(),
          _buildStat('⭐', '4.9', 'Đánh giá'),
          _buildStatDivider(),
          _buildStat('👥', '47', 'Người theo dõi'),
        ],
      ),
    );
  }

  Widget _buildStat(String emoji, String val, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 4),
          Text(val, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1A1A2E))),
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E))),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(width: 1, height: 40, color: const Color(0xFFE0E0E0));
  }

  Widget _buildMenuSection(String title, List<Widget> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF9E9E9E))),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
            ),
            child: Column(children: items),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, String trailing) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(color: const Color(0xFFF0F4FF), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: const Color(0xFF1565C0), size: 20),
      ),
      title: Text(label, style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E))),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: const Color(0xFFE8F4FD), borderRadius: BorderRadius.circular(10)),
              child: Text(trailing, style: const TextStyle(fontSize: 11, color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Color(0xFFBDBDBD), size: 18),
        ],
      ),
    );
  }
}