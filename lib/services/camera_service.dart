import 'package:flutter/foundation.dart';
import '../models/camera_model.dart';
import 'secure_storage.dart';

/// Service quản lý danh sách camera và trạng thái
class CameraService extends ChangeNotifier {
  final SecureStorageService _storage = SecureStorageService();
  List<CameraModel> _cameras = [];
  bool _isLoading = false;

  List<CameraModel> get cameras => _cameras;
  bool get isLoading => _isLoading;

  /// Load cameras từ storage khi khởi động
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _cameras = await _storage.loadCameras();
    } catch (e) {
      print('Error initializing cameras: $e');
      _cameras = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Thêm camera mới
  Future<void> addCamera(CameraModel camera) async {
    _cameras.add(camera);
    await _saveCameras();
    notifyListeners();
  }

  /// Cập nhật camera
  Future<void> updateCamera(CameraModel camera) async {
    final index = _cameras.indexWhere((c) => c.id == camera.id);
    if (index != -1) {
      _cameras[index] = camera;
      await _saveCameras();
      notifyListeners();
    }
  }

  /// Xóa camera
  Future<void> removeCamera(String cameraId) async {
    _cameras.removeWhere((c) => c.id == cameraId);
    await _saveCameras();
    notifyListeners();
  }

  /// Cập nhật trạng thái online/offline
  void updateCameraStatus(String cameraId, bool isOnline) {
    final index = _cameras.indexWhere((c) => c.id == cameraId);
    if (index != -1) {
      _cameras[index] = _cameras[index].copyWith(isOnline: isOnline);
      notifyListeners();
    }
  }

  /// Lưu cameras vào storage
  Future<void> _saveCameras() async {
    try {
      await _storage.saveCameras(_cameras);
    } catch (e) {
      print('Error saving cameras: $e');
    }
  }

  /// Export cameras
  Future<String> exportCameras() async {
    return await _storage.exportCameras(_cameras);
  }

  /// Import cameras
  Future<void> importCameras(String jsonString) async {
    try {
      final importedCameras = await _storage.importCameras(jsonString);
      
      // Merge với cameras hiện tại, tránh trùng ID
      for (var camera in importedCameras) {
        if (!_cameras.any((c) => c.id == camera.id)) {
          _cameras.add(camera);
        }
      }
      
      await _saveCameras();
      notifyListeners();
    } catch (e) {
      throw Exception('Failed to import cameras: $e');
    }
  }

  /// Xóa tất cả cameras
  Future<void> clearAll() async {
    _cameras.clear();
    await _storage.clearAll();
    notifyListeners();
  }

  /// Tìm camera theo ID
  CameraModel? getCameraById(String id) {
    try {
      return _cameras.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }
}
