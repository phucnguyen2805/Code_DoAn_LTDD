import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  String _selectedCondition = 'Mới 90%';
  String _selectedCategory = 'Văn học';
  final List<String> _conditions = ['Mới 100%', 'Mới 95%', 'Mới 90%', 'Mới 80%', 'Mới 70%'];
  final List<String> _categories = ['Văn học', 'Khoa học', 'Lịch sử', 'Tâm lý', 'Thiếu nhi', 'Kinh tế', 'Kỹ năng', 'Giáo khoa'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF1A1A2E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Đăng bán sách', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Đăng', style: TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImagePicker(),
            const SizedBox(height: 20),
            _buildSection('Thông tin sách', [
              _buildTextField('Tên sách *', Icons.book_outlined),
              const SizedBox(height: 12),
              _buildTextField('Tác giả', Icons.person_outline),
              const SizedBox(height: 12),
              _buildTextField('Nhà xuất bản', Icons.business_outlined),
              const SizedBox(height: 12),
              _buildTextField('Năm xuất bản', Icons.calendar_today_outlined, isNumber: true),
            ]),
            const SizedBox(height: 16),
            _buildSection('Tình trạng', [
              Wrap(
                spacing: 8, runSpacing: 8,
                children: _conditions.map((c) => _buildChip(c, _selectedCondition == c, () => setState(() => _selectedCondition = c))).toList(),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('Danh mục', [
              Wrap(
                spacing: 8, runSpacing: 8,
                children: _categories.map((c) => _buildChip(c, _selectedCategory == c, () => setState(() => _selectedCategory = c))).toList(),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('Giá bán', [
              Row(
                children: [
                  Expanded(child: _buildTextField('Giá bán (đ) *', Icons.payments_outlined, isNumber: true)),
                  const SizedBox(width: 12),
                  Expanded(child: _buildTextField('Giá gốc (đ)', Icons.money_off_outlined, isNumber: true)),
                ],
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('Mô tả', [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: const TextField(
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Mô tả chi tiết về sách (tình trạng, ghi chú, lý do bán...)',
                    hintStyle: TextStyle(color: Color(0xFFBDBDBD), fontSize: 13),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(14),
                  ),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('Địa chỉ', [
              _buildTextField('Địa chỉ gặp mặt / giao hàng', Icons.location_on_outlined),
            ]),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity, height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1565C0),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: const Text('Đăng bán ngay', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Ảnh sách *', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 8),
        Row(
          children: [
            GestureDetector(
              onTap: () {},
              child: Container(
                width: 100, height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE0E0E0), style: BorderStyle.solid),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.add_a_photo_outlined, color: Color(0xFF9E9E9E), size: 28),
                    SizedBox(height: 6),
                    Text('Thêm ảnh', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Placeholder images
            ...List.generate(2, (i) => Container(
              width: 100, height: 100,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: i == 0 ? const Color(0xFFE8F4FD) : const Color(0xFFE8F4FD),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(child: Text(i == 0 ? '📘' : '📘', style: const TextStyle(fontSize: 44))),
            )),
          ],
        ),
        const SizedBox(height: 6),
        const Text('Thêm tối đa 5 ảnh', style: TextStyle(fontSize: 11, color: Color(0xFFBDBDBD))),
      ],
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 10),
        ...children,
      ],
    );
  }

  Widget _buildTextField(String hint, IconData icon, {bool isNumber = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: TextField(
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF9E9E9E), size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1565C0) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFF1565C0) : const Color(0xFFE0E0E0)),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : const Color(0xFF757575), fontSize: 13, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      ),
    );
  }
}