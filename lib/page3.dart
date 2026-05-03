import 'dart:async';
import 'package:flutter/material.dart';

class BreathingPage extends StatefulWidget {
  const BreathingPage({super.key});

  @override
  State<BreathingPage> createState() => _BreathingPageState();
}

class _BreathingPageState extends State<BreathingPage> {
  String _instruction = 'Pilih teknik, lalu tekan Mulai Rileksasi';
  Color _boxColor = const Color(0xFFFAEDCD);
  bool _isRunning = false;
  int _timerCount = 0;
  Timer? _timer;
  int _selectedTechnique =
      0; // 0: Imajinasi, 1: Rileksasi Wajah, 2: Napas Harmonis

  final List<String> _techniques = [
    'Imajinasi Terbimbing',
    'Rileksasi Wajah',
    'Napas Harmonis',
  ];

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

  void _startBreathing() {
    setState(() {
      _isRunning = true;
    });

    if (_selectedTechnique == 0) {
      // Imajinasi Terbimbing (Pantai Tenang)
      setState(() {
        _instruction = 'Tutup mata, bayangkan pantai yang tenang...';
        _boxColor = const Color(0xFFFFE5D9);
        _timerCount = 15;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_timerCount > 1) {
            _timerCount--;
          } else {
            if (_instruction == 'Tutup mata, bayangkan pantai yang tenang...') {
              _instruction = 'Dengarkan suara ombak pelan...';
              _boxColor = const Color(0xFFD4A373);
              _timerCount = 15;
            } else if (_instruction == 'Dengarkan suara ombak pelan...') {
              _instruction = 'Rasakan kehangatan matahari...';
              _boxColor = const Color(0xFFFAEDCD);
              _timerCount = 15;
            } else if (_instruction == 'Rasakan kehangatan matahari...') {
              _instruction = 'Selesai dan kembali rileks.';
              _boxColor = const Color(0xFFFAEDCD);
              _timerCount = 0;
              _stopBreathing();
            }
          }
        });
      });
    } else if (_selectedTechnique == 1) {
      // Rileksasi Wajah (Face Yoga Sederhana)
      setState(() {
        _instruction = 'Kembungkan pipi (seperti ikan balon) & tahan';
        _boxColor = const Color(0xFFFFE5D9);
        _timerCount = 10;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_timerCount > 1) {
            _timerCount--;
          } else {
            if (_instruction ==
                'Kembungkan pipi (seperti ikan balon) & tahan') {
              _instruction = 'Lepaskan dan rilekskan rahang...';
              _boxColor = const Color(0xFFD4A373);
              _timerCount = 10;
            } else if (_instruction == 'Lepaskan dan rilekskan rahang...') {
              _instruction = 'Angkat alis setinggi mungkin & tahan';
              _boxColor = const Color(0xFFFAEDCD);
              _timerCount = 10;
            } else if (_instruction == 'Angkat alis setinggi mungkin & tahan') {
              _instruction = 'Lepaskan dan rilekskan dahi...';
              _boxColor = const Color(0xFFFFE5D9);
              _timerCount = 10;
            } else {
              _instruction = 'Rileksasi Wajah Selesai!';
              _boxColor = const Color(0xFFFAEDCD);
              _timerCount = 0;
              _stopBreathing();
            }
          }
        });
      });
    } else {
      // Napas Harmonis (Coherent Breathing)
      setState(() {
        _instruction = 'Tarik Napas Pelan (5 detik)...';
        _boxColor = const Color(0xFFFFE5D9);
        _timerCount = 5;
      });

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_timerCount > 1) {
            _timerCount--;
          } else {
            if (_instruction == 'Tarik Napas Pelan (5 detik)...') {
              _instruction = 'Buang Napas Pelan (5 detik)...';
              _boxColor = const Color(0xFFD4A373);
              _timerCount = 5;
            } else {
              _instruction = 'Tarik Napas Pelan (5 detik)...';
              _boxColor = const Color(0xFFFFE5D9);
              _timerCount = 5;
            }
          }
        });
      });
    }
  }

  void _stopBreathing() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _instruction = 'Pilih teknik, lalu tekan Mulai Rileksasi';
      _boxColor = const Color(0xFFFAEDCD);
      _timerCount = 0;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25.0),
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
              const SizedBox(height: 16),
              const Text(
                'Teknik Relaksasi',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD4A373),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Pilih metode relaksasi yang paling cocok untuk meredakan stres harianmu.',
                style: TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const SizedBox(height: 24),

              // Pilihan Teknik (Choice Chips)
              if (!_isRunning) ...[
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: List.generate(
                    _techniques.length,
                    (index) => ChoiceChip(
                      label: Text(
                        _techniques[index],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _selectedTechnique == index
                              ? Colors.white
                              : const Color(0xFFD4A373),
                        ),
                      ),
                      selected: _selectedTechnique == index,
                      selectedColor: const Color(0xFFD4A373),
                      backgroundColor: const Color(0xFFFFE5D9),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: _selectedTechnique == index
                              ? Colors.transparent
                              : const Color(0xFFD4A373),
                          width: 1,
                        ),
                      ),
                      onSelected: (bool selected) {
                        setState(() {
                          _selectedTechnique = index;
                        });
                      },
                    ),
                  ),
                ),
              ] else ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE5D9),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Mode Aktif: ${_techniques[_selectedTechnique]}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4A373),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 40),

              // Pusat Timer dan Instruksi
              Center(
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _boxColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          _instruction,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C3D21),
                            height: 1.3,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      if (_isRunning)
                        Text(
                          '0:$_timerCount',
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD4A373),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Tombol Mulai/Selesai
              Center(
                child: !_isRunning
                    ? ElevatedButton.icon(
                        onPressed: _startBreathing,
                        icon: const Icon(Icons.spa),
                        label: const Text('Mulai Rileksasi'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD4A373),
                          foregroundColor: Colors.white,
                          elevation: 2,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      )
                    : ElevatedButton.icon(
                        onPressed: _stopBreathing,
                        icon: const Icon(Icons.stop),
                        label: const Text('Selesai'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade300,
                          foregroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
