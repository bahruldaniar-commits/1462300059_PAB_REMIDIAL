// lib/screens/detail_screen.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/article_model.dart';
import '../services/firestore_service.dart';
import '../utils/app_theme.dart';

class DetailScreen extends StatefulWidget {
  final ArticleModel article;

  const DetailScreen({super.key, required this.article});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final FirestoreService _firestore = FirestoreService();
  bool _isFavorite = false;
  bool _favLoading = true;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final fav = await _firestore.isFavorite(widget.article.id);
    if (mounted) setState(() { _isFavorite = fav; _favLoading = false; });
  }

  Future<void> _toggleFavorite() async {
    setState(() => _favLoading = true);
    try {
      if (_isFavorite) {
        await _firestore.removeFavorite(widget.article.id);
        setState(() => _isFavorite = false);
        _showSnack('Dihapus dari favorit', AppColors.textSecond);
      } else {
        await _firestore.addFavorite(widget.article.id, widget.article.title);
        setState(() => _isFavorite = true);
        _showSnack('Ditambahkan ke favorit ❤️', AppColors.danger);
      }
    } catch (e) {
      _showSnack('Terjadi kesalahan', AppColors.danger);
    } finally {
      if (mounted) setState(() => _favLoading = false);
    }
  }

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ---- SliverAppBar dengan foto besar ----
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.black54,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new,
                      size: 16, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: _favLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : IconButton(
                          icon: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: Icon(
                              _isFavorite ? Icons.favorite : Icons.favorite_border,
                              key: ValueKey(_isFavorite),
                              color: _isFavorite ? AppColors.danger : Colors.white,
                              size: 20,
                            ),
                          ),
                          onPressed: _toggleFavorite,
                        ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: article.imageUrl,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(
                      color: AppColors.surfaceAlt,
                      child: const Icon(Icons.image_not_supported,
                          color: AppColors.textSecond, size: 60),
                    ),
                  ),
                  // Gradient bawah
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xDD000000)],
                        stops: [0.5, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ---- Konten Artikel ----
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sumber & tanggal
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                              color: AppColors.accent.withOpacity(0.3)),
                        ),
                        child: Text(
                          article.newsSite,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.accentGlow,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.schedule,
                          size: 12, color: AppColors.textSecond),
                      const SizedBox(width: 4),
                      Text(
                        article.formattedDate,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecond,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Judul
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Garis divider
                  Container(
                    height: 1,
                    color: AppColors.divider,
                  ),
                  const SizedBox(height: 20),

                  // Label ringkasan
                  const Row(
                    children: [
                      Icon(Icons.article_outlined,
                          size: 16, color: AppColors.textSecond),
                      SizedBox(width: 6),
                      Text(
                        'Ringkasan',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecond,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Summary / Ringkasan
                  Text(
                    article.summary.isNotEmpty
                        ? article.summary
                        : 'Tidak ada ringkasan tersedia untuk artikel ini.',
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Divider
                  Container(height: 1, color: AppColors.divider),
                  const SizedBox(height: 16),

                  // Footer info
                  Row(
                    children: [
                      const Icon(Icons.language, size: 14, color: AppColors.textSecond),
                      const SizedBox(width: 6),
                      const Text(
                        'Sumber: ',
                        style: TextStyle(fontSize: 12, color: AppColors.textSecond),
                      ),
                      Expanded(
                        child: Text(
                          article.newsSite,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.accentGlow,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
