import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_vlc_player/flutter_vlc_player.dart';
import '../models/camera_model.dart';
import '../services/camera_service.dart';

/// Màn hình xem camera đơn lẻ với đầy đủ chức năng
class PlayerScreen extends StatefulWidget {
  final String cameraId;

  const PlayerScreen({
    Key? key,
    required this.cameraId,
  }) : super(key: key);

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late VlcPlayerController _vlcController;
  CameraModel? _camera;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  bool _isPlaying = true;
  bool _isFullscreen = false;

  @override
  void initState() {
    super.initState();
    _loadCamera();
  }

  void _loadCamera() {
    final cameraService = context.read<CameraService>();
    _camera = cameraService.getCameraById(widget.cameraId);

    if (_camera == null) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Không tìm thấy camera';
        _isLoading = false;
      });
      return;
    }

    _initializePlayer();
  }

  void _initializePlayer() {
    try {
      _vlcController = VlcPlayerController.network(
        _camera!.authenticatedUrl,
        hwAcc: HwAcc.full,
        autoPlay: true,
        options: VlcPlayerOptions(
          advanced: VlcAdvancedOptions([
            VlcAdvancedOptions.networkCaching(1000),
          ]),
          rtp: VlcRtpOptions([
            '--rtsp-tcp', // Force TCP for RTSP
          ]),
        ),
      );

      _vlcController.addListener(_vlcListener);

      setState(() {
        _isLoading = false;
        _hasError = false;
      });

      // Update camera status
      context.read<CameraService>().updateCameraStatus(widget.cameraId, true);
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Lỗi khởi tạo player: ${e.toString()}';
        _isLoading = false;
      });
      
      // Update camera status
      context.read<CameraService>().updateCameraStatus(widget.cameraId, false);
    }
  }

  void _vlcListener() {
    if (!mounted) return;

    // Check for errors
    if (_vlcController.value.hasError) {
      setState(() {
        _hasError = true;
        _errorMessage = 'Không thể kết nối camera.\nKiểm tra URL và thông tin đăng nhập.';
      });
      context.read<CameraService>().updateCameraStatus(widget.cameraId, false);
    } else if (_vlcController.value.isPlaying) {
      setState(() {
        _hasError = false;
        _isPlaying = true;
      });
      context.read<CameraService>().updateCameraStatus(widget.cameraId, true);
    }
  }

  @override
  void dispose() {
    _vlcController.removeListener(_vlcListener);
    _vlcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_camera == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Lỗi')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                _errorMessage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _isFullscreen
          ? null
          : AppBar(
              title: Text(_camera!.name),
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              actions: [
                IconButton(
                  icon: const Icon(Icons.info_outline),
                  onPressed: _showCameraInfo,
                ),
              ],
            ),
      body: _buildBody(),
      bottomNavigationBar: _isFullscreen ? null : _buildControls(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 16),
            Text(
              'Đang kết nối...',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    if (_hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam_off, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                _errorMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _reconnect,
              icon: const Icon(Icons.refresh),
              label: const Text('Thử lại'),
            ),
          ],
        ),
      );
    }

    return Center(
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: VlcPlayer(
          controller: _vlcController,
          aspectRatio: 16 / 9,
          placeholder: const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Play/Pause
          IconButton(
            icon: Icon(
              _isPlaying ? Icons.pause : Icons.play_arrow,
              color: Colors.white,
            ),
            onPressed: _togglePlayPause,
            tooltip: _isPlaying ? 'Pause' : 'Play',
          ),

          // Snapshot
          IconButton(
            icon: const Icon(Icons.camera_alt, color: Colors.white),
            onPressed: _takeSnapshot,
            tooltip: 'Chụp ảnh',
          ),

          // Reconnect
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _reconnect,
            tooltip: 'Kết nối lại',
          ),

          // Fullscreen
          IconButton(
            icon: Icon(
              _isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen,
              color: Colors.white,
            ),
            onPressed: _toggleFullscreen,
            tooltip: _isFullscreen ? 'Thoát toàn màn hình' : 'Toàn màn hình',
          ),
        ],
      ),
    );
  }

  void _togglePlayPause() {
    if (_isPlaying) {
      _vlcController.pause();
    } else {
      _vlcController.play();
    }
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  Future<void> _takeSnapshot() async {
    try {
      final snapshot = await _vlcController.takeSnapshot();
      if (snapshot != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Đã chụp ảnh (chức năng lưu đang phát triển)'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi chụp ảnh: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _reconnect() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    _vlcController.dispose();
    _initializePlayer();
  }

  void _toggleFullscreen() {
    setState(() {
      _isFullscreen = !_isFullscreen;
    });

    if (_isFullscreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
  }

  void _showCameraInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_camera!.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoRow('Loại', _camera!.type.toUpperCase()),
            _buildInfoRow('URL', _maskUrl(_camera!.url)),
            _buildInfoRow('Username', _camera!.username ?? '(không có)'),
            _buildInfoRow(
              'Trạng thái',
              _camera!.isOnline ? 'Online' : 'Offline',
            ),
            _buildInfoRow(
              'Thêm lúc',
              _formatDateTime(_camera!.addedAt),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  String _maskUrl(String url) {
    try {
      final uri = Uri.parse(url);
      return '${uri.scheme}://${uri.host}:${uri.port}${uri.path}';
    } catch (e) {
      return url;
    }
  }

  String _formatDateTime(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
