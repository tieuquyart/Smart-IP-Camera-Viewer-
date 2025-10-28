import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/camera_model.dart';

/// Service quản lý lưu trữ bảo mật cho thông tin camera
class SecureStorageService {
  static const String _camerasKey = 'cameras_list';
  
  final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );

  /// Lưu danh sách camera
  Future<void> saveCameras(List<CameraModel> cameras) async {
    try {
      final jsonList = cameras.map((camera) => camera.toJson()).toList();
      final jsonString = jsonEncode(jsonList);
      await _storage.write(key: _camerasKey, value: jsonString);
    } catch (e) {
      // Không log password hoặc credentials
      print('Error saving cameras: ${e.toString()}');
      rethrow;
    }
  }

  /// Đọc danh sách camera
  Future<List<CameraModel>> loadCameras() async {
    try {
      final jsonString = await _storage.read(key: _camerasKey);
      if (jsonString == null || jsonString.isEmpty) {
        return [];
      }

      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((json) => CameraModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error loading cameras: ${e.toString()}');
      return [];
    }
  }

  /// Xóa tất cả dữ liệu
  Future<void> clearAll() async {
    await _storage.delete(key: _camerasKey);
  }

  /// Export danh sách camera ra JSON (không bao gồm password)
  Future<String> exportCameras(List<CameraModel> cameras) async {
    final safeList = cameras.map((camera) {
      final json = camera.toJson();
      json.remove('password'); // Không export password
      return json;
    }).toList();
    return jsonEncode(safeList);
  }

  /// Import danh sách camera từ JSON
  Future<List<CameraModel>> importCameras(String jsonString) async {
    try {
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((json) => CameraModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error importing cameras: ${e.toString()}');
      throw Exception('Invalid JSON format');
    }
  }
}
