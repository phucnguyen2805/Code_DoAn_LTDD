import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ChatScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

// ===================== WIDGET AVATAR CHỈ HIỂN THỊ CHỮ CÁI =====================
class UserAvatar extends StatelessWidget {
  final String name;
  final double radius;

  const UserAvatar({
    super.key,
    required this.name,
    this.radius = 26,
  });

  // Hàm tạo màu sắc cố định dựa trên tên người dùng
  Color _getColorFromName(String name) {
    final int hash = name.hashCode;
    final List<Color> colors = [
      Colors.blue, Colors.red, Colors.green,
      Colors.orange, Colors.purple, Colors.teal, Colors.pink, Colors.indigo
    ];
    return colors[hash.abs() % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    // Xử lý lấy chữ cái đầu (Ví dụ: "Nguyễn Văn A" -> "A")
    String initial = "U";
    if (name.trim().isNotEmpty) {
      List<String> parts = name.trim().split(' ');
      initial = parts.last[0].toUpperCase();
    }

    Color mainColor = _getColorFromName(name);

    return CircleAvatar(
      radius: radius,
      backgroundColor: mainColor.withOpacity(0.12), // Nền nhạt
      child: Text(
        initial,
        style: TextStyle(
          fontSize: radius * 0.9,
          fontWeight: FontWeight.bold,
          color: mainColor, // Chữ đậm màu tương ứng
        ),
      ),
    );
  }
}

// ===================== MÀN HÌNH DANH SÁCH TIN NHẮN =====================
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  final List<Map<String, dynamic>> _chats = const [
    {'name': 'Nguyễn Văn A', 'lastMsg': 'Sách còn không bạn ơi?', 'time': '10:30', 'unread': 2},
    {'name': 'Trần Thị B', 'lastMsg': 'Ok mình lấy nha!', 'time': '09:15', 'unread': 0},
    {'name': 'Lê Minh C', 'lastMsg': 'Bạn ship COD không?', 'time': 'Hôm qua', 'unread': 1},
    {'name': 'Phạm Quốc D', 'lastMsg': 'Giá có thể giảm không?', 'time': 'Hôm qua', 'unread': 0},
    {'name': 'Vũ Hương E', 'lastMsg': 'Cảm ơn bạn nhé 😊', 'time': '23/06', 'unread': 0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text('Tin nhắn',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
        actions: [
          IconButton(icon: const Icon(Icons.search, color: Color(0xFF1E293B)), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: _chats.length,
        itemBuilder: (context, index) {
          final chat = _chats[index];
          return InkWell(
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ChatDetailScreen(name: chat['name']))
            ),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: const Offset(0, 2))
                ],
              ),
              child: Row(
                children: [
                  Stack(
                    children: [
                      UserAvatar(name: chat['name']),
                      Positioned(
                        right: 0, bottom: 0,
                        child: Container(
                          width: 14, height: 14,
                          decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2.5)
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(chat['name'],
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
                        const SizedBox(height: 4),
                        Text(
                            chat['lastMsg'],
                            style: TextStyle(
                                fontSize: 13,
                                color: chat['unread'] > 0 ? Colors.black87 : Colors.grey[500],
                                fontWeight: chat['unread'] > 0 ? FontWeight.w600 : FontWeight.normal
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(chat['time'], style: TextStyle(fontSize: 11, color: Colors.grey[400])),
                      const SizedBox(height: 6),
                      if (chat['unread'] > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              color: const Color(0xFF2563EB),
                              borderRadius: BorderRadius.circular(10)
                          ),
                          child: Text('${chat['unread']}',
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===================== MÀN HÌNH CHI TIẾT ĐOẠN CHÁT =====================
class ChatDetailScreen extends StatefulWidget {
  final String name;
  const ChatDetailScreen({super.key, required this.name});

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _msgController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Chào bạn! Sách Đắc Nhân Tâm còn không?', 'isMe': false, 'time': '10:20'},
    {'text': 'Còn bạn ơi! Sách mình còn mới 90% nhé 😊', 'isMe': true, 'time': '10:22'},
    {'text': 'Bạn có thể ship COD không?', 'isMe': false, 'time': '10:24'},
    {'text': 'Mình có ship COD, phí ship bạn chịu nha.', 'isMe': true, 'time': '10:25'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF1E293B), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            UserAvatar(name: widget.name, radius: 18),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.name,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                      overflow: TextOverflow.ellipsis),
                  const Text('Đang hoạt động', style: TextStyle(fontSize: 11, color: Colors.green, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_horiz, color: Color(0xFF1E293B)), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          _buildProductHeader(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: _messages.length,
              itemBuilder: (context, index) => _buildBubble(_messages[index]),
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildProductHeader() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(color: Colors.blue[50], borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Text('📘', style: TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Đắc Nhân Tâm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('45.000đ', style: TextStyle(color: Color(0xFF2563EB), fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Xem', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(Map<String, dynamic> msg) {
    bool isMe = msg['isMe'];
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            margin: const EdgeInsets.only(top: 10, bottom: 2),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.7),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF2563EB) : Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(16),
                topRight: const Radius.circular(16),
                bottomLeft: Radius.circular(isMe ? 16 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 16),
              ),
              boxShadow: [
                if (!isMe) BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)
              ],
            ),
            child: Text(msg['text'], style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 15)),
          ),
          Text(msg['time'], style: TextStyle(fontSize: 10, color: Colors.grey[400])),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 30),
      color: Colors.white,
      child: Row(
        children: [
          IconButton(icon: const Icon(Icons.add_circle_outline, color: Colors.grey), onPressed: () {}),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(color: Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(24)),
              child: TextField(
                controller: _msgController,
                decoration: const InputDecoration(hintText: 'Nhập tin nhắn...', border: InputBorder.none, hintStyle: TextStyle(fontSize: 14)),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            backgroundColor: const Color(0xFF2563EB),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: () {
                if (_msgController.text.isNotEmpty) {
                  setState(() {
                    _messages.add({'text': _msgController.text, 'isMe': true, 'time': 'Vừa xong'});
                    _msgController.clear();
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}