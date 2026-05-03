import 'package:flutter/material.dart';

class GratitudeListPage extends StatefulWidget {
  final List<String> gratitudeList;
  final Function(String) onAdd;
  final Function(int, String) onEdit;
  final Function(int) onDelete;

  const GratitudeListPage({
    super.key,
    required this.gratitudeList,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<GratitudeListPage> createState() => _GratitudeListPageState();
}

class _GratitudeListPageState extends State<GratitudeListPage> {
  final TextEditingController _controller = TextEditingController();

  // Fungsi menampilkan tanggal otomatis
  String _getFormattedDate() {
    final now = DateTime.now();
    final List<String> days = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu',
    ];
    final List<String> months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return '${days[now.weekday - 1]}, ${now.day} ${months[now.month - 1]} ${now.year}';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Menampilkan dialog untuk mengedit cerita
  void _showEditDialog(int index, String currentText) {
    final TextEditingController editController = TextEditingController(
      text: currentText,
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Edit Cerita Syukur',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFD4A373),
            ),
          ),
          content: TextField(
            controller: editController,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'Ubah cerita syukurmu di sini...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD4A373),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (editController.text.trim().isNotEmpty) {
                  widget.onEdit(index, editController.text.trim());
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Cerita berhasil diperbarui!'),
                      backgroundColor: Color(0xFFD4A373),
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _getFormattedDate().toUpperCase(),
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4A373),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Jurnal Syukur',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4A373),
                ),
              ),
              const SizedBox(height: 15),

              // Kolom Tambah Cerita Sendiri
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFFFFE5D9),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Tulis cerita syukur harimu...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Color(0xFFD4A373),
                      ),
                      onPressed: () {
                        if (_controller.text.trim().isNotEmpty) {
                          widget.onAdd(_controller.text.trim());
                          _controller.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Cerita syukur berhasil ditambahkan!',
                              ),
                              backgroundColor: Color(0xFFD4A373),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                'Riwayat Syukur:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              Expanded(
                child: ListView.builder(
                  itemCount: widget.gratitudeList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '${index + 1}.',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFD4A373),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              widget.gratitudeList[index],
                              style: const TextStyle(fontSize: 15, height: 1.3),
                            ),
                          ),
                          // Tombol Edit
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                              size: 20,
                            ),
                            onPressed: () => _showEditDialog(
                              index,
                              widget.gratitudeList[index],
                            ),
                            tooltip: 'Edit Cerita',
                          ),
                          // Tombol Hapus
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.redAccent,
                              size: 20,
                            ),
                            onPressed: () {
                              widget.onDelete(index);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Cerita syukur berhasil dihapus.',
                                  ),
                                  backgroundColor: Color(0xFFD4A373),
                                ),
                              );
                            },
                            tooltip: 'Hapus Cerita',
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
