import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/gallery_model.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onViewGallery});

  /// Lets Home ask MainNavigation to switch tabs to the Gallery.
  final VoidCallback onViewGallery;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ImagePicker _picker = ImagePicker();
  bool _isCapturing = false;

  // Change this to your real wedding date.
  static final DateTime weddingDate = DateTime(2026, 07, 26);

  int get _daysToGo =>
      weddingDate.difference(DateTime.now()).inDays.clamp(0, 99999);

  Future<void> _capturePhoto() async {
    setState(() => _isCapturing = true);
    try {
      final XFile? shot = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      if (shot != null && mounted) {
        context.read<GalleryModel>().addPhoto(File(shot.path));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Added to the wedding gallery 💛'),
            backgroundColor: AppTheme.rose,
            behavior: SnackBarBehavior.floating,
            action: SnackBarAction(
              label: 'VIEW',
              textColor: Colors.white,
              onPressed: widget.onViewGallery,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open camera: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            Text(
              'THE WEDDING OF',
              style: TextStyle(
                letterSpacing: 4,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppTheme.ink.withOpacity(0.55),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Mr Mark Mensah & Julia Mensah',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '27th July 2026 · Accra, Ghana',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
              decoration: BoxDecoration(
                color: AppTheme.blush,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    '$_daysToGo',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepRose,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'days to go',
                    style: TextStyle(color: AppTheme.ink, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            Icon(Icons.favorite, color: AppTheme.gold, size: 28),
            const SizedBox(height: 16),
            Text(
              'Help us capture every moment',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Snap a photo anytime during the celebration — it will '
              'appear instantly in our shared gallery for everyone to see.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: _isCapturing ? null : _capturePhoto,
              icon: _isCapturing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.camera_alt_rounded),
              label: Text(_isCapturing ? 'Opening camera…' : 'Capture a Moment'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: widget.onViewGallery,
              child: const Text('View the gallery →'),
            ),
          ],
        ),
      ),
    );
  }
}
