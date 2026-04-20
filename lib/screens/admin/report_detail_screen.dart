import 'package:flutter/material.dart';
import '../../data/report_dao.dart';

class ReportDetailScreen extends StatefulWidget {
  const ReportDetailScreen({super.key});

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

class _ReportDetailScreenState extends State<ReportDetailScreen> {
  final ReportDao _reportDao = ReportDao();
  List<Map<String, dynamic>> _reports = [];

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    final data = await _reportDao.getReports();
    setState(() {
      _reports = data;
    });
  }

  Future<void> _resolveReport(String id) async {
    await _reportDao.updateReportStatus(
      id,
      'resolved',
      adminNote: 'Admin đã xử lý ẩn tin đăng',
    );
    _loadReports();
  }

  Future<void> _rejectReport(String id) async {
    await _reportDao.updateReportStatus(
      id,
      'rejected',
      adminNote: 'Báo cáo sai, không có vi phạm',
    );
    _loadReports();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Danh sách Báo Cáo',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: _reports.isEmpty
          ? const Center(child: Text('Chưa có báo cáo vi phạm nào.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _reports.length,
              itemBuilder: (context, index) {
                final report = _reports[index];
                final isOpen = report['status'] == 'open';

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mã sách: ${report['book_id']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Lý do: ${report['reason']}',
                          style: const TextStyle(color: Colors.red),
                        ),
                        Text(
                          'Mô tả thêm: ${report['description'] ?? 'Không có'}',
                        ),
                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Trạng thái: ${report['status']}',
                              style: TextStyle(
                                color: isOpen ? Colors.orange : Colors.green,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (isOpen)
                              Row(
                                children: [
                                  TextButton(
                                    onPressed: () =>
                                        _resolveReport(report['id']),
                                    child: const Text(
                                      'Thực thi',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        _rejectReport(report['id']),
                                    child: const Text(
                                      'Bỏ qua',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ),
                                ],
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
