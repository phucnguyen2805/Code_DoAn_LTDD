import 'package:flutter/material.dart';

// ===================== CATEGORY SCREEN =====================
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  final List<Map<String, dynamic>> _categories = const [
    {'emoji': '📚', 'name': 'Văn học', 'count': 234, 'color': Color(0xFFE8F4FD)},
    {'emoji': '🔬', 'name': 'Khoa học', 'count': 156, 'color': Color(0xFFE8F5E9)},
    {'emoji': '📜', 'name': 'Lịch sử', 'count': 98, 'color': Color(0xFFFFF3E0)},
    {'emoji': '🧠', 'name': 'Tâm lý học', 'count': 187, 'color': Color(0xFFF3E5F5)},
    {'emoji': '🧒', 'name': 'Thiếu nhi', 'count': 143, 'color': Color(0xFFFCE4EC)},
    {'emoji': '💼', 'name': 'Kinh tế', 'count': 211, 'color': Color(0xFFE0F7FA)},
    {'emoji': '🌟', 'name': 'Kỹ năng sống', 'count': 302, 'color': Color(0xFFFFF8E1)},
    {'emoji': '📐', 'name': 'Giáo khoa', 'count': 78, 'color': Color(0xFFE8EAF6)},
    {'emoji': '🌍', 'name': 'Du lịch', 'count': 54, 'color': Color(0xFFE0F2F1)},
    {'emoji': '🍳', 'name': 'Ẩm thực', 'count': 67, 'color': Color(0xFFFFEBEE)},
    {'emoji': '🎨', 'name': 'Nghệ thuật', 'count': 89, 'color': Color(0xFFEDE7F6)},
    {'emoji': '💻', 'name': 'Công nghệ', 'count': 123, 'color': Color(0xFFE3F2FD)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Danh mục sách', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Tìm danh mục...',
                  hintStyle: TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF9E9E9E)),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.4,
              ),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                return GestureDetector(
                  onTap: () {},
                  child: Container(
                    decoration: BoxDecoration(
                      color: cat['color'],
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Text(cat['emoji'], style: const TextStyle(fontSize: 32)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(cat['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E))),
                                Text('${cat['count']} cuốn', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ===================== MANAGE SCREEN (Quản lý tin đăng) =====================
class ManageScreen extends StatefulWidget {
  const ManageScreen({super.key});

  @override
  State<ManageScreen> createState() => _ManageScreenState();
}

class _ManageScreenState extends State<ManageScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _activeListings = [
    {'title': 'Đắc Nhân Tâm', 'price': '45.000đ', 'views': 150, 'emoji': '📘', 'status': 'Đang bán'},
    {'title': 'Nhà Giả Kim', 'price': '38.000đ', 'views': 89, 'emoji': '📙', 'status': 'Đang bán'},
    {'title': 'Sapiens', 'price': '65.000đ', 'views': 201, 'emoji': '🌍', 'status': 'Đang bán'},
  ];

  final List<Map<String, dynamic>> _soldListings = [
    {'title': 'Tôi Tài Giỏi', 'price': '52.000đ', 'views': 310, 'emoji': '📗', 'status': 'Đã bán'},
    {'title': 'Cây Cam Ngọt', 'price': '35.000đ', 'views': 178, 'emoji': '🍊', 'status': 'Đã bán'},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Tin đăng của tôi', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, color: Color(0xFF1565C0), size: 28),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1565C0),
          unselectedLabelColor: const Color(0xFF9E9E9E),
          indicatorColor: const Color(0xFF1565C0),
          indicatorWeight: 2,
          tabs: const [
            Tab(text: 'Đang bán (3)'),
            Tab(text: 'Đã bán (2)'),
            Tab(text: 'Ẩn (0)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildListingList(_activeListings, isActive: true),
          _buildListingList(_soldListings, isActive: false),
          const Center(child: Text('Không có tin ẩn', style: TextStyle(color: Color(0xFF9E9E9E)))),
        ],
      ),
    );
  }

  Widget _buildListingList(List<Map<String, dynamic>> listings, {required bool isActive}) {
    if (listings.isEmpty) {
      return const Center(child: Text('Không có tin đăng', style: TextStyle(color: Color(0xFF9E9E9E))));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: listings.length,
      itemBuilder: (context, index) {
        final listing = listings[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(color: const Color(0xFFF5F7FA), borderRadius: BorderRadius.circular(12)),
                  child: Center(child: Text(listing['emoji'], style: const TextStyle(fontSize: 32))),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(listing['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 4),
                      Text(listing['price'], style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.visibility_outlined, size: 12, color: Color(0xFF9E9E9E)),
                          Text(' ${listing['views']} lượt xem', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isActive ? const Color(0xFFE8F5E9) : const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(listing['status'], style: TextStyle(color: isActive ? const Color(0xFF4CAF50) : const Color(0xFF9E9E9E), fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                    if (isActive) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(color: const Color(0xFFF0F4FF), borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.edit_outlined, size: 16, color: Color(0xFF1565C0)),
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(8)),
                              child: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}