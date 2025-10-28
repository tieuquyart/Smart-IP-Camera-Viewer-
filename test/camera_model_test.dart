import 'package:flutter_test/flutter_test.dart';
import 'package:smart_ip_camera_viewer/models/camera_model.dart';

void main() {
  group('CameraModel Tests', () {
    test('Should create CameraModel with required fields', () {
      final camera = CameraModel(
        id: 'test-id',
        name: 'Test Camera',
        url: 'rtsp://192.168.1.100:554/stream',
        type: 'rtsp',
      );

      expect(camera.id, 'test-id');
      expect(camera.name, 'Test Camera');
      expect(camera.url, 'rtsp://192.168.1.100:554/stream');
      expect(camera.type, 'rtsp');
      expect(camera.username, null);
      expect(camera.password, null);
      expect(camera.isOnline, false);
    });

    test('Should create authenticated URL with credentials', () {
      final camera = CameraModel(
        id: 'test-id',
        name: 'Test Camera',
        url: 'rtsp://192.168.1.100:554/stream',
        username: 'admin',
        password: 'password123',
        type: 'rtsp',
      );

      expect(
        camera.authenticatedUrl,
        'rtsp://admin:password123@192.168.1.100:554/stream',
      );
    });

    test('Should return original URL when no credentials', () {
      final camera = CameraModel(
        id: 'test-id',
        name: 'Test Camera',
        url: 'rtsp://192.168.1.100:554/stream',
        type: 'rtsp',
      );

      expect(camera.authenticatedUrl, 'rtsp://192.168.1.100:554/stream');
    });

    test('Should convert to JSON correctly', () {
      final camera = CameraModel(
        id: 'test-id',
        name: 'Test Camera',
        url: 'rtsp://192.168.1.100:554/stream',
        username: 'admin',
        password: 'pass',
        type: 'rtsp',
      );

      final json = camera.toJson();

      expect(json['id'], 'test-id');
      expect(json['name'], 'Test Camera');
      expect(json['url'], 'rtsp://192.168.1.100:554/stream');
      expect(json['username'], 'admin');
      expect(json['password'], 'pass');
      expect(json['type'], 'rtsp');
    });

    test('Should create from JSON correctly', () {
      final json = {
        'id': 'test-id',
        'name': 'Test Camera',
        'url': 'rtsp://192.168.1.100:554/stream',
        'username': 'admin',
        'password': 'pass',
        'type': 'rtsp',
        'addedAt': '2025-10-28T10:00:00.000',
        'isOnline': true,
      };

      final camera = CameraModel.fromJson(json);

      expect(camera.id, 'test-id');
      expect(camera.name, 'Test Camera');
      expect(camera.url, 'rtsp://192.168.1.100:554/stream');
      expect(camera.username, 'admin');
      expect(camera.password, 'pass');
      expect(camera.type, 'rtsp');
      expect(camera.isOnline, true);
    });

    test('Should copy with new values', () {
      final camera = CameraModel(
        id: 'test-id',
        name: 'Test Camera',
        url: 'rtsp://192.168.1.100:554/stream',
        type: 'rtsp',
        isOnline: false,
      );

      final updated = camera.copyWith(
        name: 'Updated Camera',
        isOnline: true,
      );

      expect(updated.id, 'test-id'); // Unchanged
      expect(updated.name, 'Updated Camera'); // Changed
      expect(updated.url, 'rtsp://192.168.1.100:554/stream'); // Unchanged
      expect(updated.isOnline, true); // Changed
    });
  });
}
