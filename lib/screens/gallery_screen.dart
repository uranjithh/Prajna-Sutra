import 'dart:io';
import 'package:flutter/material.dart';
import '../services/gallery_service.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<File> _photos = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    final photos = await GalleryService.getLibraryPhotos();
    if (mounted) setState(() { _photos = photos; _loading = false; });
  }

  Future<void> _pickAndSave() async {
    final picked = await GalleryService.pickPhotos();
    if (picked.isEmpty || !mounted) return;

    setState(() => _loading = true);
    final saved = await GalleryService.saveToLibrary(picked);
    if (!mounted) return;

    setState(() {
      _photos.insertAll(0, saved);
      _loading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${saved.length} photo${saved.length == 1 ? '' : 's'} saved to library'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _confirmDelete(File photo) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: const Text('Delete photo?', style: TextStyle(color: Colors.white)),
        content: const Text('This removes the photo from your library.',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      GalleryService.deletePhoto(photo);
      setState(() => _photos.remove(photo));
    }
  }

  void _viewPhoto(File photo) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _PhotoViewer(photo: photo),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      appBar: AppBar(
        title: Text(
          _loading ? 'Library' : 'Library (${_photos.length})',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0A0A0F),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_photo_alternate_outlined),
            tooltip: 'Add from Gallery',
            onPressed: _loading ? null : _pickAndSave,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _photos.isEmpty
              ? _emptyState()
              : GridView.builder(
                  padding: const EdgeInsets.all(4),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 3,
                    mainAxisSpacing: 3,
                  ),
                  itemCount: _photos.length,
                  itemBuilder: (_, i) => _photoTile(_photos[i]),
                ),
      floatingActionButton: _photos.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: _loading ? null : _pickAndSave,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: const Text('Add Photos'),
              backgroundColor: const Color(0xFF7C6EF5),
            ),
    );
  }

  Widget _emptyState() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.photo_library_outlined,
                size: 72, color: Colors.white24),
            const SizedBox(height: 16),
            const Text('Your library is empty',
                style: TextStyle(color: Colors.white54, fontSize: 16)),
            const SizedBox(height: 8),
            const Text('Tap below to pick photos from your gallery',
                style: TextStyle(color: Colors.white38, fontSize: 13)),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _pickAndSave,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: const Text('Pick from Gallery'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7C6EF5),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      );

  Widget _photoTile(File photo) => GestureDetector(
        onTap: () => _viewPhoto(photo),
        onLongPress: () => _confirmDelete(photo),
        child: Hero(
          tag: photo.path,
          child: Image.file(
            photo,
            fit: BoxFit.cover,
            cacheWidth: 300,
            errorBuilder: (_, __, ___) => Container(
              color: Colors.white10,
              child: const Icon(Icons.broken_image_outlined,
                  color: Colors.white38),
            ),
          ),
        ),
      );
}

// ── Full-screen photo viewer ───────────────────────────────────────────────

class _PhotoViewer extends StatelessWidget {
  final File photo;
  const _PhotoViewer({required this.photo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Hero(
          tag: photo.path,
          child: InteractiveViewer(
            child: Image.file(photo),
          ),
        ),
      ),
    );
  }
}
