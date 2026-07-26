import 'dart:io';
import 'package:flutter/foundation.dart';

/// Holds the photos captured during the current app session.
/// Deliberately in-memory only (per demo scope) — photos disappear
/// on app restart. Swap this out for a persisted store later by
/// loading/saving `_photos` paths with shared_preferences or a DB.
class GalleryModel extends ChangeNotifier {
  final List<File> _photos = [];

  List<File> get photos => List.unmodifiable(_photos);

  bool get isEmpty => _photos.isEmpty;

  void addPhoto(File photo) {
    _photos.insert(0, photo); // newest photo appears first
    notifyListeners();
  }

  void removePhoto(File photo) {
    _photos.remove(photo);
    notifyListeners();
  }
}
