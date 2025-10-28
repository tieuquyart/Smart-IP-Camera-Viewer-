import 'dart:async';
import 'dart:io';
import 'package:multicast_dns/multicast_dns.dart';

/// Service tự động phát hiện camera trong mạng LAN qua mDNS/SSDP
class DiscoveryService {
  /// Tìm kiếm camera qua mDNS
  /// Tìm các service như _rtsp._tcp, _http._tcp
  Future<List<DiscoveredCamera>> discoverViaMDNS() async {
    final List<DiscoveredCamera> discoveredCameras = [];
    
    try {
      final MDnsClient client = MDnsClient();
      await client.start();

      // Tìm kiếm các service phổ biến của camera
      final List<String> serviceTypes = [
        '_rtsp._tcp',
        '_http._tcp',
        '_onvif._tcp',
      ];

      for (final serviceType in serviceTypes) {
        await for (final PtrResourceRecord ptr in client.lookup<PtrResourceRecord>(
          ResourceRecordQuery.serverPointer(serviceType),
        )) {
          // Query thêm thông tin về service
          await for (final SrvResourceRecord srv in client.lookup<SrvResourceRecord>(
            ResourceRecordQuery.service(ptr.domainName),
          )) {
            // Query địa chỉ IP
            await for (final IPAddressResourceRecord ip in client.lookup<IPAddressResourceRecord>(
              ResourceRecordQuery.addressIPv4(srv.target),
            )) {
              final camera = DiscoveredCamera(
                name: ptr.domainName,
                host: ip.address.address,
                port: srv.port,
                serviceType: serviceType,
              );
              
              if (!discoveredCameras.any((c) => c.host == camera.host && c.port == camera.port)) {
                discoveredCameras.add(camera);
              }
            }
          }
        }
      }

      client.stop();
    } catch (e) {
      print('mDNS discovery error: $e');
    }

    return discoveredCameras;
  }

  /// Tìm kiếm camera qua SSDP (UPnP)
  /// Gửi M-SEARCH message để tìm devices
  Future<List<DiscoveredCamera>> discoverViaSSDP() async {
    final List<DiscoveredCamera> discoveredCameras = [];
    
    try {
      // SSDP multicast address
      final address = InternetAddress('239.255.255.250');
      final port = 1900;
      
      final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
      
      // M-SEARCH message
      final message = 'M-SEARCH * HTTP/1.1\r\n'
          'HOST: 239.255.255.250:1900\r\n'
          'MAN: "ssdp:discover"\r\n'
          'MX: 3\r\n'
          'ST: ssdp:all\r\n\r\n';
      
      socket.send(message.codeUnits, address, port);
      
      // Lắng nghe response trong 5 giây
      final completer = Completer<List<DiscoveredCamera>>();
      final timer = Timer(const Duration(seconds: 5), () {
        socket.close();
        if (!completer.isCompleted) {
          completer.complete(discoveredCameras);
        }
      });
      
      socket.listen((event) {
        if (event == RawSocketEvent.read) {
          final datagram = socket.receive();
          if (datagram != null) {
            final response = String.fromCharCodes(datagram.data);
            
            // Parse response để lấy thông tin camera
            if (response.contains('LOCATION:')) {
              final location = _extractLocation(response);
              if (location != null) {
                final uri = Uri.parse(location);
                final camera = DiscoveredCamera(
                  name: 'Camera ${uri.host}',
                  host: uri.host,
                  port: uri.port,
                  serviceType: 'upnp',
                );
                
                if (!discoveredCameras.any((c) => c.host == camera.host)) {
                  discoveredCameras.add(camera);
                }
              }
            }
          }
        }
      });
      
      return await completer.future;
    } catch (e) {
      print('SSDP discovery error: $e');
      return discoveredCameras;
    }
  }

  String? _extractLocation(String response) {
    final lines = response.split('\r\n');
    for (final line in lines) {
      if (line.toUpperCase().startsWith('LOCATION:')) {
        return line.substring(9).trim();
      }
    }
    return null;
  }

  /// Kết hợp cả mDNS và SSDP
  Future<List<DiscoveredCamera>> discoverAll() async {
    final results = <DiscoveredCamera>[];
    
    // Chạy song song
    final mdnsResults = await discoverViaMDNS();
    final ssdpResults = await discoverViaSSDP();
    
    results.addAll(mdnsResults);
    
    // Thêm SSDP results, tránh trùng lặp
    for (final camera in ssdpResults) {
      if (!results.any((c) => c.host == camera.host && c.port == camera.port)) {
        results.add(camera);
      }
    }
    
    return results;
  }
}

/// Model cho camera được phát hiện
class DiscoveredCamera {
  final String name;
  final String host;
  final int port;
  final String serviceType;

  DiscoveredCamera({
    required this.name,
    required this.host,
    required this.port,
    required this.serviceType,
  });

  /// Tạo URL RTSP mặc định
  String get rtspUrl => 'rtsp://$host:$port/';
  
  /// Tạo URL HTTP mặc định
  String get httpUrl => 'http://$host:$port/';
}
