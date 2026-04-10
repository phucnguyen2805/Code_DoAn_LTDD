import 'package:flutter/material.dart';

class AdminStatsScreen extends StatefulWidget {
  const AdminStatsScreen({super.key});

  @override
  State<AdminStatsScreen> createState() => _AdminStatsScreenState();
}

class _AdminStatsScreenState extends State<AdminStatsScreen> {
  String _selectedPeriod = 'Tháng này';
  final List<String> _periods = ['Hôm nay', 'Tuần này', 'Tháng này', 'Năm nay'];

  // Dữ liệu biểu đồ doanh thu theo tuần
  final List<Map<String, dynamic>> _revenueData = [
    {'day': 'T2', 'value': 1.2},
    {'day': 'T3', 'value': 2.8},
    {'day': 'T4', 'value': 1.9},
    {'day': 'T5', 'value': 3.5},
    {'day': 'T6', 'value': 2.1},
    {'day': 'T7', 'value': 4.2},
    {'day': 'CN', 'value': 3.8},
  ];

  final List<Map<String, dynamic>> _categoryStats = [
    {'name': 'Văn học', 'count': 892, 'percent': 0.25, 'color': const Color(0xFF6C3EB8)},
    {'name': 'Tâm lý', 'count': 714, 'percent': 0.20, 'color': const Color(0xFF1565C0)},
    {'name': 'Kỹ năng', 'count': 607, 'percent': 0.17, 'color': const Color(0xFF2E7D32)},
    {'name': 'Khoa học', 'count': 536, 'percent': 0.15, 'color': const Color(0xFFE65100)},
    {'name': 'Lịch sử', 'count': 428, 'percent': 0.12, 'color': const Color(0xFFC62828)},
    {'name': 'Khác', 'count': 384, 'percent': 0.11, 'color': const Color(0xFF757575)},
  ];

  final List<Map<String, dynamic>> _topSellers = [
    {'rank': 1, 'name': 'Nguyễn Văn A', 'sold': 47, 'revenue': 2115000, 'avatar': 'N', 'rating': 4.9},
    {'rank': 2, 'name': 'Trần Thị B', 'sold': 38, 'revenue': 1710000, 'avatar': 'T', 'rating': 4.8},
    {'rank': 3, 'name': 'Phạm Quốc D', 'sold': 31, 'revenue': 1395000, 'avatar': 'P', 'rating': 4.7},
    {'rank': 4, 'name': 'Đinh Thị G', 'sold': 24, 'revenue': 1080000, 'avatar': 'Đ', 'rating': 4.6},
    {'rank': 5, 'name': 'Vũ Hương E', 'sold': 19, 'revenue': 855000, 'avatar': 'V', 'rating': 4.5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EDF8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C3EB8),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text('Thống kê', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selectedPeriod,
                dropdownColor: const Color(0xFF6C3EB8),
                icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
                style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                items: _periods.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                onChanged: (v) => setState(() => _selectedPeriod = v!),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildKpiCards(),
            const SizedBox(height: 20),
            _buildRevenueChart(),
            const SizedBox(height: 20),
            _buildUserGrowth(),
            const SizedBox(height: 20),
            _buildCategoryStats(),
            const SizedBox(height: 20),
            _buildTopSellers(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildKpiCards() {
    final kpis = [
      {'label': 'Doanh thu', 'value': '12.4M', 'sub': '+8% so với tháng trước', 'icon': Icons.monetization_on_outlined, 'color': const Color(0xFF2E7D32), 'bg': const Color(0xFFE8F5E9)},
      {'label': 'Giao dịch', 'value': '847', 'sub': '+123 so với tháng trước', 'icon': Icons.swap_horiz, 'color': const Color(0xFF1565C0), 'bg': const Color(0xFFE8F4FD)},
      {'label': 'Người dùng mới', 'value': '312', 'sub': '+47 so với tháng trước', 'icon': Icons.person_add_outlined, 'color': const Color(0xFF6C3EB8), 'bg': const Color(0xFFEDE7F6)},
      {'label': 'Tin đăng mới', 'value': '1.247', 'sub': '+189 so với tháng trước', 'icon': Icons.article_outlined, 'color': const Color(0xFFE65100), 'bg': const Color(0xFFFFF3E0)},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.5,
      ),
      itemCount: kpis.length,
      itemBuilder: (_, i) {
        final k = kpis[i];
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(color: k['bg'] as Color, borderRadius: BorderRadius.circular(10)),
                child: Icon(k['icon'] as IconData, color: k['color'] as Color, size: 18),
              ),
              const Spacer(),
              Text(k['value'] as String, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: k['color'] as Color)),
              Text(k['label'] as String, style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
              Text(k['sub'] as String, style: const TextStyle(fontSize: 9, color: Color(0xFF4CAF50), fontWeight: FontWeight.w500)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRevenueChart() {
    final maxVal = _revenueData.map((d) => d['value'] as double).reduce((a, b) => a > b ? a : b);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Doanh thu theo ngày', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
              const Spacer(),
              const Text('Đơn vị: triệu đ', style: TextStyle(fontSize: 10, color: Color(0xFF9E9E9E))),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 170,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: _revenueData.map((d) {
                final val = d['value'] as double;
                final isMax = val == maxVal;
                final barH = (val / maxVal) * 100;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${val}M', style: TextStyle(fontSize: 9, color: isMax ? const Color(0xFF6C3EB8) : const Color(0xFF9E9E9E), fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Container(
                          height: barH,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: isMax
                                  ? [const Color(0xFF6C3EB8), const Color(0xFF9C6FE4)]
                                  : [const Color(0xFFB39DDB), const Color(0xFFD1C4E9)],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(d['day'] as String, style: const TextStyle(fontSize: 11, color: Color(0xFF757575))),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserGrowth() {
    final months = ['T1', 'T2', 'T3', 'T4', 'T5', 'T6'];
    final newUsers = [45, 82, 110, 95, 140, 168];
    final maxU = newUsers.reduce((a, b) => a > b ? a : b).toDouble();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Tăng trưởng người dùng', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 16),
          SizedBox(
            height: 130,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(months.length, (i) {
                final barH = (newUsers[i] / maxU) * 80;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('${newUsers[i]}', style: const TextStyle(fontSize: 9, color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Container(
                          height: barH,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(months[i], style: const TextStyle(fontSize: 11, color: Color(0xFF757575))),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryStats() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Phân bổ theo danh mục', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 16),
          ..._categoryStats.map((cat) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    child: Text(cat['name'], style: const TextStyle(fontSize: 12, color: Color(0xFF616161))),
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Container(height: 18, decoration: BoxDecoration(color: (cat['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(4))),
                        FractionallySizedBox(
                          widthFactor: cat['percent'] as double,
                          child: Container(
                            height: 18,
                            decoration: BoxDecoration(color: cat['color'] as Color, borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 40,
                    child: Text('${cat['count']}', style: TextStyle(fontSize: 12, color: cat['color'] as Color, fontWeight: FontWeight.bold), textAlign: TextAlign.right),
                  ),
                  SizedBox(
                    width: 36,
                    child: Text('${((cat['percent'] as double) * 100).toInt()}%', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E)), textAlign: TextAlign.right),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildTopSellers() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Top người bán', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          const SizedBox(height: 14),
          ..._topSellers.map((seller) {
            final isTop3 = seller['rank'] <= 3;
            final medals = ['🥇', '🥈', '🥉'];
            final rankLabel = isTop3 ? medals[seller['rank'] - 1] : '#${seller['rank']}';
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 28,
                    child: Text(rankLabel, style: TextStyle(fontSize: isTop3 ? 20 : 13, fontWeight: FontWeight.bold, color: isTop3 ? null : const Color(0xFF9E9E9E))),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: isTop3 ? const Color(0xFF6C3EB8) : const Color(0xFFEDE7F6),
                    child: Text(seller['avatar'], style: TextStyle(color: isTop3 ? Colors.white : const Color(0xFF6C3EB8), fontWeight: FontWeight.bold, fontSize: 13)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(seller['name'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF1A1A2E))),
                        Row(children: [
                          const Icon(Icons.star, size: 11, color: Color(0xFFFFC107)),
                          Text(' ${seller['rating']}', style: const TextStyle(fontSize: 11, color: Color(0xFF757575))),
                          Text('  ·  ${seller['sold']} cuốn', style: const TextStyle(fontSize: 11, color: Color(0xFF9E9E9E))),
                        ]),
                      ],
                    ),
                  ),
                  Text(_fmtRevenue(seller['revenue'] as int), style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isTop3 ? const Color(0xFF6C3EB8) : const Color(0xFF1A1A2E))),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  String _fmtRevenue(int val) {
    if (val >= 1000000) return '${(val / 1000000).toStringAsFixed(1)}M';
    if (val >= 1000) return '${(val / 1000).toStringAsFixed(0)}K';
    return '$val';
  }
}