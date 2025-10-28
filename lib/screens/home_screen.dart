import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/camera_service.dart';
import '../services/auth_service.dart';
import '../services/discovery_service.dart';
import '../widgets/camera_card.dart';
import '../widgets/connection_form.dart';
import 'player_screen.dart';
import 'multi_view_screen.dart';
import 'login_screen.dart';

/// Màn hình chính - danh sách camera
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DiscoveryService _discoveryService = DiscoveryService();
  bool _isDiscovering = false;

  @override
  Widget build(BuildContext context) {
    final cameraService = context.watch<CameraService>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart IP Camera Viewer'),
        actions: [
          // User info
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              child: Consumer<AuthService>(
                builder: (context, authService, _) {
                  return Text(
                    authService.currentUser ?? '',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  );
                },
              ),
            ),
          ),
          
          // Refresh/Discovery button
          IconButton(
            icon: _isDiscovering
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.wifi_find),
            onPressed: _isDiscovering ? null : _handleDiscovery,
            tooltip: 'Tìm camera trong mạng',
          ),
          
          // Multi-view button
          if (cameraService.cameras.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.grid_view),
              onPressed: () => _navigateToMultiView(),
              tooltip: 'Xem nhiều camera',
            ),
          
          // Menu
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    Icon(Icons.upload_file),
                    SizedBox(width: 12),
                    Text('Export danh sách'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'import',
                child: Row(
                  children: [
                    Icon(Icons.download),
                    SizedBox(width: 12),
                    Text('Import danh sách'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'clear',
                child: Row(
                  children: [
                    Icon(Icons.delete_forever, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Xóa tất cả', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout),
                    SizedBox(width: 12),
                    Text('Đăng xuất'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: cameraService.isLoading
          ? const Center(child: CircularProgressIndicator())
          : cameraService.cameras.isEmpty
              ? _buildEmptyState()
              : _buildCameraGrid(cameraService),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddCameraDialog,
        icon: const Icon(Icons.add),
        label: const Text('Thêm Camera'),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.videocam_off,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'Chưa có camera nào',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Nhấn nút bên dưới để thêm camera',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[500],
                ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _showAddCameraDialog,
            icon: const Icon(Icons.add),
            label: const Text('Thêm Camera Đầu Tiên'),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraGrid(CameraService cameraService) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: _getCrossAxisCount(context),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: cameraService.cameras.length,
        itemBuilder: (context, index) {
          final camera = cameraService.cameras[index];
          return CameraCard(
            camera: camera,
            onTap: () => _navigateToPlayer(camera.id),
            onDelete: () => _handleDeleteCamera(camera.id),
            onEdit: () => _showEditCameraDialog(camera.id),
          );
        },
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 1;
  }

  void _showAddCameraDialog() {
    showDialog(
      context: context,
      builder: (context) => ConnectionForm(
        onSave: (camera) {
          context.read<CameraService>().addCamera(camera);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Đã thêm ${camera.name}'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _showEditCameraDialog(String cameraId) {
    final cameraService = context.read<CameraService>();
    final camera = cameraService.getCameraById(cameraId);
    
    if (camera == null) return;

    showDialog(
      context: context,
      builder: (context) => ConnectionForm(
        camera: camera,
        onSave: (updatedCamera) {
          cameraService.updateCamera(updatedCamera);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Đã cập nhật ${updatedCamera.name}'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }

  void _handleDeleteCamera(String cameraId) {
    final cameraService = context.read<CameraService>();
    final camera = cameraService.getCameraById(cameraId);
    
    if (camera == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa camera "${camera.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () {
              cameraService.removeCamera(cameraId);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Đã xóa ${camera.name}'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleDiscovery() async {
    setState(() => _isDiscovering = true);

    try {
      final cameras = await _discoveryService.discoverAll();
      
      if (!mounted) return;

      if (cameras.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không tìm thấy camera nào trong mạng'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        _showDiscoveredCameras(cameras);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi khi tìm kiếm: ${e.toString()}'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isDiscovering = false);
      }
    }
  }

  void _showDiscoveredCameras(List<DiscoveredCamera> cameras) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Tìm thấy ${cameras.length} camera'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: cameras.length,
            itemBuilder: (context, index) {
              final camera = cameras[index];
              return ListTile(
                leading: const Icon(Icons.videocam),
                title: Text(camera.name),
                subtitle: Text(camera.rtspUrl),
                trailing: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    Navigator.pop(context);
                    // Pre-fill form với thông tin discovered
                    // TODO: Implement
                  },
                ),
              );
            },
          ),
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

  void _navigateToPlayer(String cameraId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PlayerScreen(cameraId: cameraId),
      ),
    );
  }

  void _navigateToMultiView() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const MultiViewScreen(),
      ),
    );
  }

  Future<void> _handleMenuAction(String action) async {
    final cameraService = context.read<CameraService>();

    switch (action) {
      case 'export':
        try {
          final json = await cameraService.exportCameras();
          // TODO: Share hoặc save file
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Export thành công (chức năng đang phát triển)'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        } catch (e) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Lỗi export: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
        break;

      case 'import':
        // TODO: Pick file và import
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Import (chức năng đang phát triển)'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        break;

      case 'clear':
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Xác nhận'),
            content: const Text('Xóa tất cả camera? Hành động này không thể hoàn tác.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Hủy'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Xóa tất cả'),
              ),
            ],
          ),
        );

        if (confirm == true) {
          await cameraService.clearAll();
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã xóa tất cả camera'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        break;

      case 'logout':
        final confirm = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Đăng xuất'),
            content: const Text('Bạn có chắc muốn đăng xuất?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Hủy'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Đăng xuất'),
              ),
            ],
          ),
        );

        if (confirm == true) {
          final authService = context.read<AuthService>();
          await authService.logout();
          if (!mounted) return;
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        }
        break;
    }
  }
}
