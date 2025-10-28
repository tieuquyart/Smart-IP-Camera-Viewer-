/// Model đại diện cho thông tin một camera IP
class CameraModel {
  final String id;
  final String name;
  final String url;
  final String? username;
  final String? password;
  final String type; // 'rtsp' | 'hls'
  final DateTime addedAt;
  bool isOnline;

  CameraModel({
    required this.id,
    required this.name,
    required this.url,
    this.username,
    this.password,
    required this.type,
    DateTime? addedAt,
    this.isOnline = false,
  }) : addedAt = addedAt ?? DateTime.now();

  /// Tạo URL đầy đủ có chứa username và password nếu có
  String get authenticatedUrl {
    if (username == null || password == null || username!.isEmpty) {
      return url;
    }

    // Parse URL để chèn credentials
    final uri = Uri.parse(url);
    if (uri.scheme == 'rtsp' || uri.scheme == 'http' || uri.scheme == 'https') {
      return uri.replace(
        userInfo: '$username:$password',
      ).toString();
    }
    return url;
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'username': username,
      'password': password,
      'type': type,
      'addedAt': addedAt.toIso8601String(),
      'isOnline': isOnline,
    };
  }

  /// Create from JSON
  factory CameraModel.fromJson(Map<String, dynamic> json) {
    return CameraModel(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String,
      username: json['username'] as String?,
      password: json['password'] as String?,
      type: json['type'] as String,
      addedAt: json['addedAt'] != null
          ? DateTime.parse(json['addedAt'] as String)
          : DateTime.now(),
      isOnline: json['isOnline'] as bool? ?? false,
    );
  }

  /// Copy with
  CameraModel copyWith({
    String? id,
    String? name,
    String? url,
    String? username,
    String? password,
    String? type,
    DateTime? addedAt,
    bool? isOnline,
  }) {
    return CameraModel(
      id: id ?? this.id,
      name: name ?? this.name,
      url: url ?? this.url,
      username: username ?? this.username,
      password: password ?? this.password,
      type: type ?? this.type,
      addedAt: addedAt ?? this.addedAt,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
