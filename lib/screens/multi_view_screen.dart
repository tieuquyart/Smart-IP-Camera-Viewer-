import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import '../models/camera_model.dart';
import '../services/camera_service.dart';

/// Màn hình xem nhiều camera cùng lúc (grid view)
class MultiViewScreen extends StatefulWidget {
  const MultiViewScreen({Key? key}) : super(key: key);

  @override
  State<MultiViewScreen> createState() => _MultiViewScreenState();
}

class _MultiViewScreenState extends State<MultiViewScreen> {
  int _gridSize = 2; // 2x2 hoặc 3x3
  final Map<String, VlcPlayerController> _controllers = {};
  final Map<String, bool> _hasErrors = {};

  @override
  void initState() {
    super.initState();
    _initializePlayers();
  }

  void _initializePlayers() {
    final cameraService = context.read<CameraService>();
    
    for (final camera in cameraService.cameras) {
      try {
        final controller = VlcPlayerController.network(
          camera.authenticatedUrl,
          hwAcc: HwAcc.full,
          autoPlay: true,
          options: VlcPlayerOptions(
            advanced: VlcAdvancedOptions([
              VlcAdvancedOptions.networkCaching(1000),
            ]),
            rtp: VlcRtpOptions([
              '--rtsp-tcp',
            ]),
          ),
        );

        controller.addListener(() {
          if (!mounted) return;
          if (controller.value.hasError) {
            setState(() {
              _hasErrors[camera.id] = true;
            });
            cameraService.updateCameraStatus(camera.id, false);
          } else if (controller.value.isPlaying) {
            setState(() {
              _hasErrors[camera.id] = false;
            });
            cameraService.updateCameraStatus(camera.id, true);
          }
        });

        _controllers[camera.id] = controller;
        _hasErrors[camera.id] = false;
      } catch (e) {
        _hasErrors[camera.id] = true;
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cameraService = context.watch<CameraService>();
    final cameras = cameraService.cameras;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Multi View'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          // Grid size selector
          PopupMenuButton<int>(
            icon: const Icon(Icons.grid_view),
            onSelected: (value) {
              setState(() {
                _gridSize = value;
              });
            },
            itemBuilder: (context) => [
              CheckedPopupMenuItem(
                value: 2,
                checked: _gridSize == 2,
                child: const Text('2x2 Grid'),
              ),
              CheckedPopupMenuItem(
                value: 3,
                checked: _gridSize == 3,
                child: const Text('3x3 Grid'),
              ),
              CheckedPopupMenuItem(
                value: 4,
                checked: _gridSize == 4,
                child: const Text('4x4 Grid'),
              ),
            ],
          ),
          
          // Refresh all
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _reconnectAll,
            tooltip: 'Kết nối lại tất cả',
          ),
        ],
      ),
      body: cameras.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.videocam_off, size: 64, color: Colors.white54),
                  SizedBox(height: 16),
                  Text(
                    'Không có camera nào',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            )
          : _buildGrid(cameras),
    );
  }

  Widget _buildGrid(List<CameraModel> cameras) {
    // Limit cameras based on grid size
    final maxCameras = _gridSize * _gridSize;
    final displayCameras = cameras.take(maxCameras).toList();

    return GridView.builder(
      padding: const EdgeInsets.all(4),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _gridSize,
        crossAxisSpacing: 4,
        mainAxisSpacing: 4,
        childAspectRatio: 16 / 9,
      ),
      itemCount: displayCameras.length,
      itemBuilder: (context, index) {
        final camera = displayCameras[index];
        return _buildCameraTile(camera);
      },
    );
  }

  Widget _buildCameraTile(CameraModel camera) {
    final controller = _controllers[camera.id];
    final hasError = _hasErrors[camera.id] ?? false;

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24, width: 1),
        color: Colors.black,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video player or error
          if (controller != null && !hasError)
            VlcPlayer(
              controller: controller,
              aspectRatio: 16 / 9,
              placeholder: const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
            )
          else
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 32),
                  const SizedBox(height: 8),
                  const Text(
                    'Lỗi kết nối',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                  const SizedBox(height: 8),
                  IconButton(
                    icon: const Icon(Icons.refresh, color: Colors.white, size: 20),
                    onPressed: () => _reconnectCamera(camera.id),
                  ),
                ],
              ),
            ),

          // Camera name overlay
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Row(
                children: [
                  // Status indicator
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: camera.isOnline ? Colors.green : Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  
                  // Camera name
                  Expanded(
                    child: Text(
                      camera.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Tap to view fullscreen
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openSingleView(camera.id),
                child: Container(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _reconnectCamera(String cameraId) {
    final cameraService = context.read<CameraService>();
    final camera = cameraService.getCameraById(cameraId);
    
    if (camera == null) return;

    // Dispose old controller
    _controllers[cameraId]?.dispose();

    // Create new controller
    try {
      final controller = VlcPlayerController.network(
        camera.authenticatedUrl,
        hwAcc: HwAcc.full,
        autoPlay: true,
        options: VlcPlayerOptions(
          advanced: VlcAdvancedOptions([
            VlcAdvancedOptions.networkCaching(1000),
          ]),
          rtp: VlcRtpOptions([
            '--rtsp-tcp',
          ]),
        ),
      );

      controller.addListener(() {
        if (!mounted) return;
        if (controller.value.hasError) {
          setState(() {
            _hasErrors[camera.id] = true;
          });
          cameraService.updateCameraStatus(camera.id, false);
        } else if (controller.value.isPlaying) {
          setState(() {
            _hasErrors[camera.id] = false;
          });
          cameraService.updateCameraStatus(camera.id, true);
        }
      });

      setState(() {
        _controllers[cameraId] = controller;
        _hasErrors[cameraId] = false;
      });
    } catch (e) {
      setState(() {
        _hasErrors[cameraId] = true;
      });
    }
  }

  void _reconnectAll() {
    final cameraService = context.read<CameraService>();
    
    for (final camera in cameraService.cameras) {
      _reconnectCamera(camera.id);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đang kết nối lại tất cả camera...'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _openSingleView(String cameraId) {
    Navigator.pushNamed(
      context,
      '/player',
      arguments: cameraId,
    );
  }
}
