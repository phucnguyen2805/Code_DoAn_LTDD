import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.all_inclusive, 'label': 'Tất cả'},
    {'icon': Icons.auto_stories, 'label': 'Văn học'},
    {'icon': Icons.science, 'label': 'Khoa học'},
    {'icon': Icons.history_edu, 'label': 'Lịch sử'},
    {'icon': Icons.psychology, 'label': 'Tâm lý'},
    {'icon': Icons.child_care, 'label': 'Thiếu nhi'},
  ];

  int _selectedCategory = 0;

  final List<Map<String, dynamic>> _featuredBooks = [
    {
      'title': 'Đắc Nhân Tâm',
      'author': 'Dale Carnegie',
      'price': '45.000đ',
      'originalPrice': '85.000đ',
      'rating': 4.8,
      'condition': 'Mới 90%',
      'color': const Color(0xFFE8F4FD),
      'accentColor': const Color(0xFF2196F3),
      'emoji': '📘',
    },
    {
      'title': 'Nhà Giả Kim',
      'author': 'Paulo Coelho',
      'price': '38.000đ',
      'originalPrice': '70.000đ',
      'rating': 4.9,
      'condition': 'Mới 95%',
      'color': const Color(0xFFE8F4FD),
      'accentColor': const Color(0xFF2196F3),
      'emoji': '📘',
    },
    {
      'title': 'Tôi Tài Giỏi',
      'author': 'Adam Khoo',
      'price': '52.000đ',
      'originalPrice': '98.000đ',
      'rating': 4.7,
      'condition': 'Mới 85%',
      'color': const Color(0xFFE8F4FD),
      'accentColor': const Color(0xFF2196F3),
      'emoji': '📘',
    },
  ];

  final List<Map<String, dynamic>> _recentBooks = [
    {
      'title': 'Sapiens',
      'author': 'Yuval Noah Harari',
      'price': '65.000đ',
      'rating': 4.9,
      'condition': 'Mới 88%',
      'emoji': '📘',
    },
    {
      'title': 'Tuổi Trẻ Đáng Giá Bao Nhiêu',
      'author': 'Rosie Nguyễn',
      'price': '30.000đ',
      'rating': 4.6,
      'condition': 'Mới 80%',
      'emoji': '📘',
    },
    {
      'title': 'Muôn Kiếp Nhân Sinh',
      'author': 'Brian Weiss',
      'price': '42.000đ',
      'rating': 4.7,
      'condition': 'Mới 92%',
      'emoji': '📘',
    },
    {
      'title': 'Cây Cam Ngọt Của Tôi',
      'author': 'José Mauro',
      'price': '35.000đ',
      'rating': 4.8,
      'condition': 'Mới 85%',
      'emoji': '📘',
    },
  ];

  void _goToDetail(BuildContext context, Map<String, dynamic> book) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(book: book)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      // KHÔNG có bottomNavigationBar ở đây - để MainNavigation quản lý
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(context),
            _buildBanner(),
            _buildCategories(),
            _buildFeaturedSection(context),
            _buildRecentSection(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: const Color(0xFF1565C0),
          child: const Text('U', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Xin chào!', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
          Text('Sách Cũ Giá Tốt', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        ],
      ),
      actions: [
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined, color: Color(0xFF1A1A2E)),
              onPressed: () {},
            ),
            Positioned(
              right: 8, top: 8,
              child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
            ),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xFF1A1A2E)),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Color(0xFF9E9E9E), size: 20),
                    SizedBox(width: 8),
                    Text('Tìm kiếm sách, tác giả...', style: TextStyle(color: Color(0xFFBDBDBD), fontSize: 14)),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
            child: Container(
              width: 48, height: 48,
              decoration: BoxDecoration(color: const Color(0xFF1565C0), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.tune, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF1565C0), Color(0xFF42A5F5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(right: -20, top: -20, child: Container(width: 120, height: 120, decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle))),
            Positioned(right: 30, bottom: -30, child: Container(width: 80, height: 80, decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), shape: BoxShape.circle))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                          child: const Text('Siêu khuyến mãi', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(height: 6),
                        const Text('Giảm đến 70%\nSách cũ chất lượng', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, height: 1.3)),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF1565C0),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text('Mua ngay', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                  const Text('📚', style: TextStyle(fontSize: 56)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Text('Danh mục', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        ),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final isSelected = _selectedCategory == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = index),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF1565C0) : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 2))],
                        ),
                        child: Icon(_categories[index]['icon'], color: isSelected ? Colors.white : const Color(0xFF757575), size: 24),
                      ),
                      const SizedBox(height: 4),
                      Text(_categories[index]['label'], style: TextStyle(fontSize: 10, color: isSelected ? const Color(0xFF1565C0) : const Color(0xFF757575), fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Nổi bật', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
              TextButton(onPressed: () {}, child: const Text('Xem tất cả', style: TextStyle(color: Color(0xFF1565C0)))),
            ],
          ),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _featuredBooks.length,
            itemBuilder: (context, index) {
              final book = _featuredBooks[index];
              return GestureDetector(
                onTap: () => _goToDetail(context, book),
                child: Container(
                  width: 160,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: book['color'],
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(child: Text(book['emoji'], style: const TextStyle(fontSize: 48))),
                        const SizedBox(height: 8),
                        Text(book['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E)), maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(book['author'], style: const TextStyle(fontSize: 11, color: Color(0xFF757575)), maxLines: 1, overflow: TextOverflow.ellipsis),
                        const Spacer(),
                        Row(
                          children: [
                            Text(book['price'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: book['accentColor'])),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: (book['accentColor'] as Color).withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                              child: Text(book['condition'], style: TextStyle(fontSize: 9, color: book['accentColor'], fontWeight: FontWeight.w600)),
                            ),
                          ],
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
    );
  }

  Widget _buildRecentSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Mới đăng', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
              TextButton(onPressed: () {}, child: const Text('Xem tất cả', style: TextStyle(color: Color(0xFF1565C0)))),
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _recentBooks.length,
          itemBuilder: (context, index) {
            final book = _recentBooks[index];
            return GestureDetector(
              onTap: () => _goToDetail(context, book),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  leading: Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(color: const Color(0xFFF5F7FA), borderRadius: BorderRadius.circular(10)),
                    child: Center(child: Text(book['emoji'], style: const TextStyle(fontSize: 28))),
                  ),
                  title: Text(book['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(book['author'], style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                          Text(' ${book['rating']}', style: const TextStyle(fontSize: 11, color: Color(0xFF757575))),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
                            child: Text(book['condition'], style: const TextStyle(fontSize: 10, color: Color(0xFF4CAF50), fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(book['price'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1565C0))),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(color: const Color(0xFF1565C0), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}