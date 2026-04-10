import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _hasSearched = false;
  bool _showFilter = false;

  // Filter state
  String _selectedSort = 'Mới nhất';
  String _selectedCondition = 'Tất cả';
  double _minPrice = 0;
  double _maxPrice = 500;

  final List<String> _sortOptions = ['Mới nhất', 'Giá tăng dần', 'Giá giảm dần', 'Đánh giá cao'];
  final List<String> _conditionOptions = ['Tất cả', 'Mới 100%', 'Mới 90%+', 'Mới 80%+', 'Mới 70%+'];

  final List<String> _trending = [
    'Đắc Nhân Tâm', 'Sapiens', 'Nhà Giả Kim',
    'Tôi Tài Giỏi', 'Dune', 'Harry Potter',
    'Muôn Kiếp Nhân Sinh', 'Think and Grow Rich',
  ];

  List<String> _recentSearches = ['Văn học', 'Tâm lý học', 'Sapiens'];

  final List<Map<String, dynamic>> _allBooks = [
    {'title': 'Đắc Nhân Tâm', 'author': 'Dale Carnegie', 'price': 45000, 'originalPrice': 85000, 'rating': 4.8, 'condition': 'Mới 90%', 'location': 'Q.1, TP.HCM', 'emoji': '📘', 'timeAgo': '2 giờ trước', 'sold': 23},
    {'title': 'Đắc Nhân Tâm - Bìa cứng', 'author': 'Dale Carnegie', 'price': 60000, 'originalPrice': 120000, 'rating': 4.9, 'condition': 'Mới 95%', 'location': 'Q.3, TP.HCM', 'emoji': '📘', 'timeAgo': '5 giờ trước', 'sold': 8},
    {'title': 'Nhà Giả Kim', 'author': 'Paulo Coelho', 'price': 38000, 'originalPrice': 70000, 'rating': 4.9, 'condition': 'Mới 95%', 'location': 'Q.7, TP.HCM', 'emoji': '📘', 'timeAgo': '3 giờ trước', 'sold': 15},
    {'title': 'Sapiens: Lược Sử Loài Người', 'author': 'Yuval Noah Harari', 'price': 65000, 'originalPrice': 139000, 'rating': 4.9, 'condition': 'Mới 88%', 'location': 'Gò Vấp', 'emoji': '📘', 'timeAgo': '6 giờ trước', 'sold': 31},
    {'title': 'Tôi Tài Giỏi', 'author': 'Adam Khoo', 'price': 52000, 'originalPrice': 98000, 'rating': 4.7, 'condition': 'Mới 85%', 'location': 'Bình Thạnh', 'emoji': '📘', 'timeAgo': '1 ngày', 'sold': 19},
    {'title': 'Muôn Kiếp Nhân Sinh', 'author': 'Brian Weiss', 'price': 42000, 'originalPrice': 90000, 'rating': 4.7, 'condition': 'Mới 92%', 'location': 'Q.10, TP.HCM', 'emoji': '📘', 'timeAgo': '4 giờ trước', 'sold': 11},
  ];

  List<Map<String, dynamic>> _results = [];
  bool _isGridView = false;

  void _doSearch(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      _hasSearched = true;
      _showFilter = false;
      if (!_recentSearches.contains(query)) {
        _recentSearches.insert(0, query);
        if (_recentSearches.length > 5) _recentSearches.removeLast();
      }
      _results = _allBooks.where((b) =>
      b['title'].toString().toLowerCase().contains(query.toLowerCase()) ||
          b['author'].toString().toLowerCase().contains(query.toLowerCase())
      ).toList();
    });
  }

  void _searchTrending(String query) {
    _controller.text = query;
    _doSearch(query);
  }

  String _formatPrice(int price) {
    return '${(price / 1000).toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}.000đ';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: _buildAppBar(context),
      body: Column(
        children: [
          if (_hasSearched) _buildResultInfo(),
          if (_showFilter) _buildFilterPanel(),
          Expanded(
            child: _hasSearched ? _buildResults() : _buildSuggest(),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      titleSpacing: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1A1A2E), size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: Container(
        height: 40,
        margin: const EdgeInsets.only(right: 8),
        decoration: BoxDecoration(color: const Color(0xFFF5F7FA), borderRadius: BorderRadius.circular(10)),
        child: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          onSubmitted: _doSearch,
          decoration: InputDecoration(
            hintText: 'Tìm kiếm sách, tác giả...',
            hintStyle: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
            prefixIcon: const Icon(Icons.search, color: Color(0xFF9E9E9E), size: 20),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.close, color: Color(0xFF9E9E9E), size: 18),
              onPressed: () {
                _controller.clear();
                setState(() => _hasSearched = false);
              },
            )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
          onChanged: (v) => setState(() {}),
        ),
      ),
      actions: [
        if (_hasSearched)
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.tune, color: Color(0xFF1A1A2E)),
                if (_selectedCondition != 'Tất cả' || _selectedSort != 'Mới nhất')
                  Positioned(right: 0, top: 0, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle))),
              ],
            ),
            onPressed: () => setState(() => _showFilter = !_showFilter),
          ),
      ],
    );
  }

  Widget _buildSuggest() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent searches
          if (_recentSearches.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Tìm kiếm gần đây', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
                TextButton(
                  onPressed: () => setState(() => _recentSearches.clear()),
                  child: const Text('Xoá tất cả', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: _recentSearches.map((r) => GestureDetector(
                onTap: () => _searchTrending(r),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFE0E0E0))),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.history, size: 14, color: Color(0xFF9E9E9E)),
                      const SizedBox(width: 6),
                      Text(r, style: const TextStyle(color: Color(0xFF616161), fontSize: 13)),
                    ],
                  ),
                ),
              )).toList(),
            ),
            const SizedBox(height: 24),
          ],

          // Trending
          const Text('Xu hướng tìm kiếm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)]),
            child: Column(
              children: List.generate(_trending.length, (i) {
                return InkWell(
                  onTap: () => _searchTrending(_trending[i]),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 30, height: 30,
                          decoration: BoxDecoration(
                            color: i < 3 ? const Color(0xFF1565C0) : const Color(0xFFF0F4FF),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text('${i + 1}', style: TextStyle(color: i < 3 ? Colors.white : const Color(0xFF757575), fontWeight: FontWeight.bold, fontSize: 13)),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(_trending[i], style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E))),
                        ),
                        const Icon(Icons.trending_up, color: Color(0xFF9E9E9E), size: 18),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),

          // Quick categories
          const Text('Danh mục phổ biến', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 2.2,
            children: const [
              _CategoryChip('', 'Văn học'),
              _CategoryChip('', 'Tâm lý'),
              _CategoryChip('', 'Khoa học'),
              _CategoryChip('', 'Lịch sử'),
              _CategoryChip('', 'Kinh tế'),
              _CategoryChip('', 'Thiếu nhi'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultInfo() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Text('${_results.length} kết quả cho "${_controller.text}"', style: const TextStyle(fontSize: 13, color: Color(0xFF757575))),
          const Spacer(),
          GestureDetector(
            onTap: () => setState(() => _isGridView = !_isGridView),
            child: Icon(_isGridView ? Icons.view_list : Icons.grid_view, color: const Color(0xFF1565C0), size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          // Sort
          const Text('Sắp xếp theo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _sortOptions.map((s) {
                final sel = _selectedSort == s;
                return GestureDetector(
                  onTap: () => setState(() => _selectedSort = s),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0xFF1565C0) : Colors.white,
                      border: Border.all(color: sel ? const Color(0xFF1565C0) : const Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(s, style: TextStyle(color: sel ? Colors.white : const Color(0xFF616161), fontSize: 12, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          // Condition
          const Text('Tình trạng', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _conditionOptions.map((c) {
                final sel = _selectedCondition == c;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCondition = c),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? const Color(0xFF1565C0) : Colors.white,
                      border: Border.all(color: sel ? const Color(0xFF1565C0) : const Color(0xFFE0E0E0)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(c, style: TextStyle(color: sel ? Colors.white : const Color(0xFF616161), fontSize: 12, fontWeight: sel ? FontWeight.bold : FontWeight.normal)),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          // Price range
          Row(
            children: [
              const Text('Khoảng giá', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1A1A2E))),
              const Spacer(),
              Text('${_minPrice.toInt()}k - ${_maxPrice.toInt()}k đ', style: const TextStyle(fontSize: 12, color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
            ],
          ),
          RangeSlider(
            values: RangeValues(_minPrice, _maxPrice),
            min: 0, max: 500,
            activeColor: const Color(0xFF1565C0),
            inactiveColor: const Color(0xFFE0E0E0),
            onChanged: (v) => setState(() { _minPrice = v.start; _maxPrice = v.end; }),
          ),

          // Apply button
          SizedBox(
            width: double.infinity, height: 44,
            child: ElevatedButton(
              onPressed: () => setState(() => _showFilter = false),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1565C0),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text('Áp dụng bộ lọc', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_results.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🔍', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 16),
            Text('Không tìm thấy "${_controller.text}"', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
            const SizedBox(height: 8),
            const Text('Thử từ khoá khác hoặc xem xu hướng bên dưới', style: TextStyle(fontSize: 13, color: Color(0xFF9E9E9E)), textAlign: TextAlign.center),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => setState(() { _hasSearched = false; _controller.clear(); }),
              child: const Text('Quay lại tìm kiếm', style: TextStyle(color: Color(0xFF1565C0))),
            ),
          ],
        ),
      );
    }

    if (_isGridView) {
      return GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.75,
        ),
        itemCount: _results.length,
        itemBuilder: (context, i) => _buildGridCard(context, _results[i]),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _results.length,
      itemBuilder: (context, i) => _buildListCard(context, _results[i]),
    );
  }

  Widget _buildListCard(BuildContext context, Map<String, dynamic> book) {
    final discount = (((book['originalPrice'] - book['price']) / book['originalPrice']) * 100).toInt();
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(book: book))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Book cover
              Container(
                width: 70, height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F4FD),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Text(book['emoji'], style: const TextStyle(fontSize: 38))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(book['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1A1A2E)), maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 2),
                    Text(book['author'], style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(6)),
                          child: Text(book['condition'], style: const TextStyle(fontSize: 10, color: Color(0xFF4CAF50), fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(6)),
                          child: Text('-$discount%', style: const TextStyle(fontSize: 10, color: Colors.red, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 12, color: Color(0xFFFFC107)),
                        Text(' ${book['rating']}', style: const TextStyle(fontSize: 11, color: Color(0xFF757575))),
                        const SizedBox(width: 8),
                        const Icon(Icons.location_on, size: 12, color: Color(0xFF9E9E9E)),
                        Expanded(child: Text(' ${book['location']}', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)), maxLines: 1, overflow: TextOverflow.ellipsis)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(_formatPrice(book['price'] as int), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1565C0))),
                        const SizedBox(width: 6),
                        Text(_formatPrice(book['originalPrice'] as int), style: const TextStyle(fontSize: 11, color: Color(0xFFBDBDBD), decoration: TextDecoration.lineThrough)),
                      ],
                    ),
                  ],
                ),
              ),
              // Favorite button
              Align(
                alignment: Alignment.topRight,
                child: Icon(Icons.favorite_border, color: Colors.grey[300], size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGridCard(BuildContext context, Map<String, dynamic> book) {
    final discount = (((book['originalPrice'] - book['price']) / book['originalPrice']) * 100).toInt();
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(book: book))),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 110,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4FD),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
              ),
              child: Stack(
                children: [
                  Center(child: Text(book['emoji'], style: const TextStyle(fontSize: 52))),
                  Positioned(
                    top: 8, right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(6)),
                      child: Text('-$discount%', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(book['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF1A1A2E)), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(book['author'], style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E)), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(_formatPrice(book['price'] as int), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1565C0))),
                      const Spacer(),
                      const Icon(Icons.star, size: 11, color: Color(0xFFFFC107)),
                      Text(' ${book['rating']}', style: const TextStyle(fontSize: 10, color: Color(0xFF757575))),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String emoji;
  final String label;
  const _CategoryChip(this.emoji, this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE0E0E0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF616161), fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}