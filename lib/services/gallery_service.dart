import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class GalleryService {
  static final _picker = ImagePicker();
  static const _subDir = 'photo_library';

  /// Opens the device gallery and returns selected photos (0 = cancelled).
  static Future<List<File>> pickPhotos() async {
    final picked = await _picker.pickMultiImage(imageQuality: 90);
    return picked.map((xf) => File(xf.path)).toList();
  }

  /// Copies [photos] into the app's private document directory.
  /// Returns the newly saved [File] list.
  static Future<List<File>> saveToLibrary(List<File> photos) async {
    final dir = await _libraryDir();
    final saved = <File>[];
    for (final photo in photos) {
      final name = '${DateTime.now().microsecondsSinceEpoch}_${_basename(photo.path)}';
      final dest = File('${dir.path}/$name');
      saved.add(await photo.copy(dest.path));
    }
    return saved;
  }

  /// Returns all photos in the app library, newest first.
  static Future<List<File>> getLibraryPhotos() async {
    final dir = await _libraryDir();
    final files = dir
        .listSync()
        .whereType<File>()
        .where((f) => _isImage(f.path))
        .toList()
      ..sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
    return files;
  }

  /// Deletes [photo] from the app library.
  static void deletePhoto(File photo) {
    if (photo.existsSync()) photo.deleteSync();
  }

  // ── helpers ───────────────────────────────────────────────────────────────

  static Future<Directory> _libraryDir() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory('${base.path}/$_subDir');
    if (!dir.existsSync()) dir.createSync(recursive: true);
    return dir;
  }

  static String _basename(String path) => path.split('/').last;

  static bool _isImage(String path) {
    final ext = path.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'webp', 'heic', 'avif'].contains(ext);
  }
}
