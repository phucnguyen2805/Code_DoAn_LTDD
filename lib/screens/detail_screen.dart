import 'package:flutter/material.dart';
import 'chat_screen.dart';

class DetailScreen extends StatefulWidget {
  final Map<String, dynamic> book;

  const DetailScreen({super.key, required this.book});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;

  // Danh sách màu nền tương ứng với emoji
  Color get _bgColor {
    final colors = [
      const Color(0xFFE8F4FD)
    ];
    return colors[(widget.book['title'] as String).length % colors.length];
  }

  String get _title => widget.book['title'] ?? '';
  String get _author => widget.book['author'] ?? '';
  String get _emoji => widget.book['emoji'] ?? '📖';
  String get _condition => widget.book['condition'] ?? 'Mới 90%';
  double get _rating => (widget.book['rating'] ?? 4.5).toDouble();
  int get _views => widget.book['views'] ?? 0;
  int get _sold => widget.book['sold'] ?? 0;

  int get _price {
    final p = widget.book['price'];
    if (p is int) return p;
    if (p is String) return int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    return 0;
  }

  int get _originalPrice {
    final p = widget.book['originalPrice'];
    if (p is int) return p;
    if (p is String) return int.tryParse(p.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    return (_price * 1.5).toInt();
  }

  int get _discount {
    if (_originalPrice == 0) return 0;
    return (((_originalPrice - _price) / _originalPrice) * 100).toInt();
  }

  String _fmtPrice(int p) {
    if (p == 0) return '0đ';
    final s = p.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return '${buf}đ';
  }

  final List<Map<String, dynamic>> _related = [
    {'title': 'Nhà Giả Kim', 'price': 38000, 'emoji': '📘', 'rating': 4.9},
    {'title': 'Sapiens', 'price': 65000, 'emoji': '📘', 'rating': 4.9},
    {'title': 'Tôi Tài Giỏi', 'price': 52000, 'emoji': '📘', 'rating': 4.7},
    {'title': 'Think & Grow', 'price': 48000, 'emoji': '📘', 'rating': 4.6},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              _buildSliverAppBar(context),
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    _buildBookInfo(),
                    _buildSellerCard(context),
                    _buildDescription(),
                    _buildRelatedBooks(context),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
          _buildBottomActions(context),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: Colors.white,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
          ),
          child: const Icon(Icons.arrow_back_ios, size: 18, color: Color(0xFF1A1A2E)),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () => setState(() => _isFavorite = !_isFavorite),
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
            ),
            child: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : const Color(0xFF1A1A2E),
              size: 20,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
          ),
          child: const Icon(Icons.share_outlined, color: Color(0xFF1A1A2E), size: 20),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [_bgColor, _bgColor.withOpacity(0.6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(_emoji, style: const TextStyle(fontSize: 120)),
          ),
        ),
      ),
    );
  }

  Widget _buildBookInfo() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(20)),
                child: Text(_condition, style: const TextStyle(color: Color(0xFF4CAF50), fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(20)),
                child: Text(
                  widget.book['category'] ?? 'Sách',
                  style: const TextStyle(color: Color(0xFFFF9800), fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(_title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 4),
          Text(_author, style: const TextStyle(fontSize: 14, color: Color(0xFF9E9E9E))),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(_fmtPrice(_price), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1565C0))),
              const SizedBox(width: 12),
              if (_originalPrice > _price)
                Text(_fmtPrice(_originalPrice), style: const TextStyle(fontSize: 16, color: Color(0xFFBDBDBD), decoration: TextDecoration.lineThrough)),
              const Spacer(),
              if (_discount > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(8)),
                  child: Text('-$_discount%', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStat('⭐', _rating.toStringAsFixed(1), 'Đánh giá'),
              _buildStatDivider(),
              _buildStat('', '$_sold', 'Đã bán'),
              _buildStatDivider(),
              _buildStat('', '$_views', 'Lượt xem'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text('$icon $value', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
        ],
      ),
    );
  }

  Widget _buildStatDivider() => Container(width: 1, height: 30, color: const Color(0xFFE0E0E0));

  Widget _buildSellerCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFF1565C0),
            child: Text('N', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nguyễn Văn A', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Row(
                  children: [
                    Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                    Text(' 4.9 · ', style: TextStyle(fontSize: 12, color: Color(0xFF757575))),
                    Text('47 đánh giá', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                  ],
                ),
                Text('TP. Hồ Chí Minh', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailScreen(name: 'Nguyễn Văn A'))),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF1565C0)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            ),
            child: const Text('Nhắn tin', style: TextStyle(color: Color(0xFF1565C0), fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Mô tả sách', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 10),
          Text(
            widget.book['description'] ??
                'Cuốn sách "$_title" của tác giả $_author là một trong những tác phẩm được yêu thích nhất. '
                    'Sách được giữ gìn cẩn thận, $_condition, không bị rách hay ố vàng. '
                    'Phù hợp cho bạn đọc muốn sở hữu sách chất lượng với giá tốt.',
            style: const TextStyle(fontSize: 14, color: Color(0xFF616161), height: 1.6),
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          _buildDetailRow('Tình trạng', _condition),
          _buildDetailRow('Tác giả', _author),
          if (widget.book['location'] != null)
            _buildDetailRow('Địa điểm', widget.book['location']),
          if (widget.book['timeAgo'] != null)
            _buildDetailRow('Đăng', widget.book['timeAgo']),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String key, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(key, style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 13)),
          Text(value, style: const TextStyle(color: Color(0xFF1A1A2E), fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildRelatedBooks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text('Sách liên quan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _related.length,
            itemBuilder: (context, i) {
              final b = _related[i];
              return GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailScreen(book: {
                        'title': b['title'],
                        'author': 'Tác giả',
                        'emoji': b['emoji'],
                        'price': b['price'],
                        'rating': b['rating'],
                        'condition': 'Mới 90%',
                        'views': 0,
                        'sold': 0,
                      }),
                    ),
                  );
                },
                child: Container(
                  width: 120,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
                  ),
                  child: Column(
                    children: [
                      Text(b['emoji'], style: const TextStyle(fontSize: 40)),
                      const SizedBox(height: 8),
                      Text(b['title'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11), textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
                      const Spacer(),
                      Text(_fmtPrice(b['price'] as int), style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 11)),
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

  Widget _buildBottomActions(BuildContext context) {
    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatDetailScreen(name: 'Nguyễn Văn A'))),
              child: Container(
                width: 54, height: 54,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF1565C0)),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.chat_bubble_outline, color: Color(0xFF1565C0)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                  child: const Text('Mua ngay', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}