import 'package:flutter/material.dart';
import 'admin_users.dart';
import 'admin_posts.dart';
import 'admin_stats.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const AdminHomeTab(),
    const AdminUsersScreen(),
    const AdminPostsScreen(),
    const AdminStatsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -2))],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (i) => setState(() => _selectedIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: const Color(0xFF6C3EB8),
          unselectedItemColor: const Color(0xFFBDBDBD),
          selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 10),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), activeIcon: Icon(Icons.dashboard), label: 'Tổng quan'),
            BottomNavigationBarItem(icon: Icon(Icons.people_outline), activeIcon: Icon(Icons.people), label: 'Người dùng'),
            BottomNavigationBarItem(icon: Icon(Icons.article_outlined), activeIcon: Icon(Icons.article), label: 'Duyệt tin'),
            BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), activeIcon: Icon(Icons.bar_chart), label: 'Thống kê'),
          ],
        ),
      ),
    );
  }
}

// ===================== HOME TAB =====================
class AdminHomeTab extends StatelessWidget {
  const AdminHomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EDF8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C3EB8),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Xin chào, Admin 👋', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text('BookMart Admin', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.white),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: const Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCards(context),
            const SizedBox(height: 20),
            _buildPendingAlert(context),
            const SizedBox(height: 20),
            _buildQuickActions(context),
            const SizedBox(height: 20),
            _buildRecentActivity(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards(BuildContext context) {
    final cards = [
      {'label': 'Người dùng', 'value': '1.248', 'icon': Icons.people, 'color': const Color(0xFF6C3EB8), 'bg': const Color(0xFFEDE7F6), 'change': '+12 hôm nay'},
      {'label': 'Tin đăng', 'value': '3.561', 'icon': Icons.menu_book, 'color': const Color(0xFF1565C0), 'bg': const Color(0xFFE8F4FD), 'change': '+47 hôm nay'},
      {'label': 'Chờ duyệt', 'value': '23', 'icon': Icons.pending_actions, 'color': const Color(0xFFE65100), 'bg': const Color(0xFFFFF3E0), 'change': 'Cần xử lý'},
      {'label': 'Doanh thu', 'value': '12.4M', 'icon': Icons.monetization_on, 'color': const Color(0xFF2E7D32), 'bg': const Color(0xFFE8F5E9), 'change': '+8% tháng này'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.4,
      ),
      itemCount: cards.length,
      itemBuilder: (context, i) {
        final c = cards[i];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: c['bg'] as Color, borderRadius: BorderRadius.circular(10)),
                    child: Icon(c['icon'] as IconData, color: c['color'] as Color, size: 20),
                  ),
                  const Spacer(),
                  Icon(Icons.trending_up, color: Colors.green[400], size: 16),
                ],
              ),
              const Spacer(),
              Text(c['value'] as String, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: c['color'] as Color)),
              Text(c['label'] as String, style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
              const SizedBox(height: 2),
              Text(c['change'] as String, style: const TextStyle(fontSize: 10, color: Color(0xFF4CAF50), fontWeight: FontWeight.w500)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPendingAlert(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // navigate sang tab duyệt tin
        final nav = context.findAncestorStateOfType<_AdminDashboardState>();
        nav?.setState(() => nav._selectedIndex = 2);
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFFE65100), Color(0xFFFF8F00)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
              child: const Icon(Icons.pending_actions, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('23 tin đăng chờ duyệt', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                  Text('Nhấn để xem và xử lý ngay', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Thao tác nhanh', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildQuickBtn(Icons.person_add_outlined, 'Thêm\nAdmin', const Color(0xFF6C3EB8), const Color(0xFFEDE7F6), () {}),
            const SizedBox(width: 10),
            _buildQuickBtn(Icons.block_outlined, 'Khoá\ntài khoản', const Color(0xFFD32F2F), const Color(0xFFFFEBEE), () {
              final nav = context.findAncestorStateOfType<_AdminDashboardState>();
              nav?.setState(() => nav._selectedIndex = 1);
            }),
            const SizedBox(width: 10),
            _buildQuickBtn(Icons.check_circle_outline, 'Duyệt\nloạt', const Color(0xFF2E7D32), const Color(0xFFE8F5E9), () {
              final nav = context.findAncestorStateOfType<_AdminDashboardState>();
              nav?.setState(() => nav._selectedIndex = 2);
            }),
            const SizedBox(width: 10),
            _buildQuickBtn(Icons.bar_chart, 'Báo\ncáo', const Color(0xFF1565C0), const Color(0xFFE8F4FD), () {
              final nav = context.findAncestorStateOfType<_AdminDashboardState>();
              nav?.setState(() => nav._selectedIndex = 3);
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickBtn(IconData icon, String label, Color color, Color bg, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)]),
          child: Column(
            children: [
              Container(
                width: 40, height: 40,
                decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 6),
              Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF616161), fontWeight: FontWeight.w500), textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {'icon': Icons.person_add, 'color': const Color(0xFF6C3EB8), 'text': 'Người dùng mới đăng ký', 'sub': 'nguyenvana@gmail.com', 'time': '5 phút trước'},
      {'icon': Icons.article, 'color': const Color(0xFF1565C0), 'text': 'Tin đăng mới cần duyệt', 'sub': '"Đắc Nhân Tâm - Mới 90%"', 'time': '12 phút trước'},
      {'icon': Icons.block, 'color': Colors.red, 'text': 'Tài khoản bị khoá', 'sub': 'user_spam_123', 'time': '1 giờ trước'},
      {'icon': Icons.check_circle, 'color': Colors.green, 'text': 'Duyệt tin thành công', 'sub': '"Nhà Giả Kim - Mới 95%"', 'time': '2 giờ trước'},
      {'icon': Icons.report, 'color': Colors.orange, 'text': 'Báo cáo vi phạm mới', 'sub': 'Tin đăng #1234', 'time': '3 giờ trước'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Hoạt động gần đây', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]),
          child: Column(
            children: List.generate(activities.length, (i) {
              final a = activities[i];
              return Column(
                children: [
                  ListTile(
                    leading: Container(
                      width: 38, height: 38,
                      decoration: BoxDecoration(color: (a['color'] as Color).withOpacity(0.12), shape: BoxShape.circle),
                      child: Icon(a['icon'] as IconData, color: a['color'] as Color, size: 20),
                    ),
                    title: Text(a['text'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
                    subtitle: Text(a['sub'] as String, style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                    trailing: Text(a['time'] as String, style: const TextStyle(fontSize: 10, color: Color(0xFFBDBDBD))),
                  ),
                  if (i < activities.length - 1) const Divider(height: 1, indent: 16, endIndent: 16),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}