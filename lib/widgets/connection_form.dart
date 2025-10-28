import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/camera_model.dart';

/// Form để thêm/chỉnh sửa thông tin camera
class ConnectionForm extends StatefulWidget {
  final CameraModel? camera; // null nếu là thêm mới
  final Function(CameraModel) onSave;

  const ConnectionForm({
    Key? key,
    this.camera,
    required this.onSave,
  }) : super(key: key);

  @override
  State<ConnectionForm> createState() => _ConnectionFormState();
}

class _ConnectionFormState extends State<ConnectionForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _urlController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  
  String _streamType = 'rtsp';
  bool _isLoading = false;
  bool _showPassword = false;

  @override
  void initState() {
    super.initState();
    
    // Nếu đang edit, điền thông tin sẵn
    if (widget.camera != null) {
      _nameController.text = widget.camera!.name;
      _urlController.text = widget.camera!.url;
      _usernameController.text = widget.camera!.username ?? '';
      _passwordController.text = widget.camera!.password ?? '';
      _streamType = widget.camera!.type;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _urlController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Title
                Text(
                  widget.camera == null ? 'Thêm Camera Mới' : 'Chỉnh Sửa Camera',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                // Camera name
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Tên Camera *',
                    hintText: 'Ví dụ: Camera cửa trước',
                    prefixIcon: Icon(Icons.label),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập tên camera';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Stream type
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'rtsp',
                      label: Text('RTSP'),
                      icon: Icon(Icons.router),
                    ),
                    ButtonSegment(
                      value: 'hls',
                      label: Text('HLS'),
                      icon: Icon(Icons.http),
                    ),
                  ],
                  selected: {_streamType},
                  onSelectionChanged: (Set<String> selected) {
                    setState(() {
                      _streamType = selected.first;
                    });
                  },
                ),
                const SizedBox(height: 16),

                // URL
                TextFormField(
                  controller: _urlController,
                  decoration: InputDecoration(
                    labelText: 'URL Stream *',
                    hintText: _streamType == 'rtsp'
                        ? 'rtsp://192.168.1.100:554/stream'
                        : 'http://192.168.1.100:8080/stream.m3u8',
                    prefixIcon: const Icon(Icons.link),
                    border: const OutlineInputBorder(),
                    helperText: 'URL đầy đủ của stream camera',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập URL';
                    }
                    if (!value.startsWith('rtsp://') && 
                        !value.startsWith('http://') && 
                        !value.startsWith('https://')) {
                      return 'URL phải bắt đầu bằng rtsp://, http:// hoặc https://';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.url,
                ),
                const SizedBox(height: 16),

                // Username (optional)
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username (tùy chọn)',
                    hintText: 'admin',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Password (optional)
                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password (tùy chọn)',
                    hintText: '••••••••',
                    prefixIcon: const Icon(Icons.lock),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _showPassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _showPassword = !_showPassword;
                        });
                      },
                    ),
                  ),
                  obscureText: !_showPassword,
                ),
                const SizedBox(height: 24),

                // Example URLs
                _buildExampleSection(),
                const SizedBox(height: 24),

                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: _isLoading ? null : () => Navigator.pop(context),
                      child: const Text('Hủy'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton(
                      onPressed: _isLoading ? null : _handleSave,
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Lưu'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExampleSection() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 16, color: Colors.blue[700]),
              const SizedBox(width: 8),
              Text(
                'Ví dụ URL Demo',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildExampleUrl('rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4'),
          _buildExampleUrl('rtsp://demo.kuisioner.com:554/live'),
        ],
      ),
    );
  }

  Widget _buildExampleUrl(String url) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: GestureDetector(
        onTap: () {
          _urlController.text = url;
        },
        child: Text(
          url,
          style: const TextStyle(
            fontSize: 11,
            color: Colors.blue,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }

  void _handleSave() {
    if (_formKey.currentState?.validate() ?? false) {
      final camera = CameraModel(
        id: widget.camera?.id ?? const Uuid().v4(),
        name: _nameController.text.trim(),
        url: _urlController.text.trim(),
        username: _usernameController.text.trim().isEmpty 
            ? null 
            : _usernameController.text.trim(),
        password: _passwordController.text.trim().isEmpty 
            ? null 
            : _passwordController.text.trim(),
        type: _streamType,
        addedAt: widget.camera?.addedAt,
      );

      widget.onSave(camera);
      Navigator.pop(context);
    }
  }
}
