import 'package:flutter/material.dart';

class MoodCheckinPage extends StatelessWidget {
  final Function(String emoji, String label) onMoodSelected;

  const MoodCheckinPage({super.key, required this.onMoodSelected});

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
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Date & Status
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _getFormattedDate().toUpperCase(),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFD4A373),
                      letterSpacing: 1.1,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAEDCD),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      '✨ Todayy',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD4A373),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Halo, Mutiara!',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Bagaimana perasaanmu\nhari ini?',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFD4A373),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 28),

              // Kartu Utama yang bisa diklik
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {
                  onMoodSelected('😊', 'Hari yang Damai');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Apakah ingin curhat sesuatu kawand!?'),
                      backgroundColor: Color(0xFFD4A373),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5D9),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFD4A373).withOpacity(0.12),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          shape: BoxShape.circle,
                        ),
                        child: const Text('😊', style: TextStyle(fontSize: 42)),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Hari yang Damai',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF5C3D21),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'ayoo cerita bagaimana harimuu!',
                              style: TextStyle(
                                color: Colors.black54,
                                fontSize: 11,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Color(0xFFD4A373),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Section Title
              const Text(
                'Pilih Mood Lainnya',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4A373),
                ),
              ),
              const SizedBox(height: 16),

              // GridView Opsi Mood
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.3,
                children: [
                  _buildMoodItem(context, '😄', 'Senang\nayo ceritakan harimu'),
                  _buildMoodItem(
                    context,
                    '😐',
                    'Biasa Saja\nhari ini biasa aja? tidak ada yang spesial?',
                  ),
                  _buildMoodItem(
                    context,
                    '😔',
                    'Sedih\nkenapa, apa yang membuatmu sedih?',
                  ),
                  _buildMoodItem(
                    context,
                    '😤',
                    'Marah\nada yang membuatmu kesal ya?',
                  ),
                  _buildMoodItem(
                    context,
                    '😴',
                    'Lelah\nistirahat dulu ya cantikkk',
                  ),
                  _buildMoodItem(
                    context,
                    '✨',
                    'Semangat\nayoo lakukan hal yang baruu',
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi untuk membangun item mood
  Widget _buildMoodItem(BuildContext context, String emoji, String label) {
    // Memisahkan Judul dan Subtitle menggunakan split \n
    final parts = label.split('\n');
    final title = parts.isNotEmpty ? parts[0] : '';
    final subtitle = parts.length > 1 ? parts[1] : '';

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        onMoodSelected(emoji, label);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Otomatis ditambahkan ke Jurnal Syukur: $title!'),
            backgroundColor: const Color(0xFFD4A373),
            duration: const Duration(seconds: 2),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFFFE5D9), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 26)),
                const Icon(
                  Icons.add_circle_outline,
                  color: Color(0xFFD4A373),
                  size: 16,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5C3D21),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 9,
                color: Colors.black54,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
