// lib/screens/tabs/notification_tab.dart

import 'package:flutter/material.dart';
import '../../utils/app_theme.dart';

class NotificationTab extends StatelessWidget {
  const NotificationTab({super.key});

  // Data notifikasi statis sebagai contoh feed pemberitahuan
  static const List<_NotifData> _notifications = [
    _NotifData(
      icon: Icons.rocket_launch,
      iconColor: AppColors.accent,
      title: 'Berita Terbaru Tersedia',
      body:
          'SpaceX berhasil meluncurkan roket Falcon 9 dengan 60 satelit Starlink ke orbit.',
      time: 'Baru saja',
      isNew: true,
    ),
    _NotifData(
      icon: Icons.notifications_active,
      iconColor: AppColors.gold,
      title: 'Breaking: Penemuan Baru NASA',
      body:
          'NASA mengumumkan penemuan tanda-tanda air di permukaan Mars melalui misi Curiosity.',
      time: '2 jam lalu',
      isNew: true,
    ),
    _NotifData(
      icon: Icons.star,
      iconColor: AppColors.accentGlow,
      title: 'Artikel Populer Minggu Ini',
      body:
          'Teleskop James Webb berhasil mengabadikan foto galaksi terjauh yang pernah ditemukan.',
      time: '5 jam lalu',
      isNew: false,
    ),
    _NotifData(
      icon: Icons.public,
      iconColor: AppColors.success,
      title: 'Update Misi Artemis',
      body:
          'NASA mengonfirmasi tanggal peluncuran Artemis IV untuk membawa astronot ke Bulan.',
      time: '1 hari lalu',
      isNew: false,
    ),
    _NotifData(
      icon: Icons.satellite_alt,
      iconColor: AppColors.accent,
      title: 'ISS Perbaikan Berhasil',
      body:
          'Astronot ISS berhasil menyelesaikan spacewalk perbaikan modul pendingin selama 7 jam.',
      time: '2 hari lalu',
      isNew: false,
    ),
    _NotifData(
      icon: Icons.science,
      iconColor: AppColors.gold,
      title: 'Riset: Potensi Kehidupan di Europa',
      body:
          'Studi baru mengungkap bahwa bulan Jupiter, Europa, mungkin memiliki kondisi untuk kehidupan.',
      time: '3 hari lalu',
      isNew: false,
    ),
    _NotifData(
      icon: Icons.flight_takeoff,
      iconColor: AppColors.textSecond,
      title: 'Virgin Galactic Penerbangan Komersial',
      body:
          'Virgin Galactic resmi membuka tiket penerbangan wisata luar angkasa seharga \$450.000.',
      time: '5 hari lalu',
      isNew: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final newNotifs = _notifications.where((n) => n.isNew).toList();
    final oldNotifs = _notifications.where((n) => !n.isNew).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Notifikasi',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        '${newNotifs.length} pemberitahuan baru',
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textSecond),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${newNotifs.length} Baru',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accentGlow,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                children: [
                  // Baru
                  if (newNotifs.isNotEmpty) ...[
                    _SectionLabel(label: 'BARU'),
                    const SizedBox(height: 8),
                    ...newNotifs.map((n) => _NotifCard(data: n)),
                    const SizedBox(height: 16),
                  ],

                  // Sebelumnya
                  if (oldNotifs.isNotEmpty) ...[
                    _SectionLabel(label: 'SEBELUMNYA'),
                    const SizedBox(height: 8),
                    ...oldNotifs.map((n) => _NotifCard(data: n)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.textSecond,
        letterSpacing: 1.2,
      ),
    );
  }
}

class _NotifCard extends StatelessWidget {
  final _NotifData data;
  const _NotifCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            data.isNew ? AppColors.accent.withOpacity(0.06) : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: data.isNew
              ? AppColors.accent.withOpacity(0.2)
              : AppColors.divider,
          width: 0.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ikon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: data.iconColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(data.icon, color: data.iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          // Teks
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: data.isNew
                              ? AppColors.textPrimary
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                    if (data.isNew)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  data.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecond,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  data.time,
                  style: const TextStyle(
                      fontSize: 10, color: AppColors.textSecond),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotifData {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String body;
  final String time;
  final bool isNew;

  const _NotifData({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.body,
    required this.time,
    required this.isNew,
  });
}
