# Hướng dẫn URL Camera phổ biến

## 🎥 Định dạng URL theo hãng

### Hikvision

**RTSP Main Stream (High Quality)**
```
rtsp://username:password@IP:554/Streaming/Channels/101
```

**RTSP Sub Stream (Low Quality)**
```
rtsp://username:password@IP:554/Streaming/Channels/102
```

**RTSP với channel khác**
```
rtsp://username:password@IP:554/Streaming/Channels/201  # Camera 2
rtsp://username:password@IP:554/Streaming/Channels/301  # Camera 3
```

**HTTP/HLS (nếu có)**
```
http://IP/ISAPI/Streaming/channels/101/httpPreview
```

### Dahua

**RTSP Main Stream**
```
rtsp://username:password@IP:554/cam/realmonitor?channel=1&subtype=0
```

**RTSP Sub Stream**
```
rtsp://username:password@IP:554/cam/realmonitor?channel=1&subtype=1
```

**Multiple Channels**
```
rtsp://username:password@IP:554/cam/realmonitor?channel=2&subtype=0  # Camera 2
rtsp://username:password@IP:554/cam/realmonitor?channel=3&subtype=0  # Camera 3
```

### Axis

**RTSP**
```
rtsp://username:password@IP/axis-media/media.amp
rtsp://username:password@IP/axis-media/media.amp?resolution=640x480
```

**HTTP/MJPEG**
```
http://username:password@IP/axis-cgi/mjpg/video.cgi
```

### Foscam

**RTSP (HD)**
```
rtsp://username:password@IP:554/videoMain
```

**RTSP (SD)**
```
rtsp://username:password@IP:554/videoSub
```

**HTTP/MJPEG**
```
http://username:password@IP:88/cgi-bin/CGIStream.cgi?cmd=GetMJStream
```

### TP-Link

**RTSP**
```
rtsp://username:password@IP:554/stream1  # Main
rtsp://username:password@IP:554/stream2  # Sub
```

### Xiaomi/Yi

**RTSP (sau khi enable)**
```
rtsp://IP:554/ch0_0.h264  # Main
rtsp://IP:554/ch0_1.h264  # Sub
```

### Reolink

**RTSP Main**
```
rtsp://username:password@IP:554/h264Preview_01_main
```

**RTSP Sub**
```
rtsp://username:password@IP:554/h264Preview_01_sub
```

### Amcrest

**RTSP Main**
```
rtsp://username:password@IP:554/cam/realmonitor?channel=1&subtype=0
```

**RTSP Sub**
```
rtsp://username:password@IP:554/cam/realmonitor?channel=1&subtype=1
```

### Generic ONVIF

**RTSP Profile 0 (Main)**
```
rtsp://username:password@IP:554/profile0
```

**RTSP Profile 1 (Sub)**
```
rtsp://username:password@IP:554/profile1
```

**RTSP Media Service**
```
rtsp://username:password@IP:554/MediaInput/h264/stream_1
```

## 📡 Port mặc định

| Protocol | Port mặc định |
|----------|---------------|
| RTSP     | 554           |
| HTTP     | 80            |
| HTTPS    | 443           |
| ONVIF    | 8080, 8000    |
| HLS      | 8080          |

## 🔍 Cách tìm URL của camera

### Phương pháp 1: Dùng ONVIF Device Manager (Windows)
1. Tải ONVIF Device Manager
2. Scan mạng để tìm camera
3. Xem Live Video URL

### Phương pháp 2: Kiểm tra manual camera
- Tìm trong tài liệu kỹ thuật
- Thường có trong phần "Network Settings" hoặc "RTSP Settings"

### Phương pháp 3: Dùng VLC Media Player
1. Mở VLC → Media → Open Network Stream
2. Thử các URL pattern phổ biến:
   ```
   rtsp://IP:554/stream1
   rtsp://IP:554/live
   rtsp://IP:554/
   ```

### Phương pháp 4: Dùng app của hãng
- Hikvision: SADP Tool, iVMS-4200
- Dahua: Config Tool
- Kiểm tra trong phần Stream settings

## ⚙️ Tips quan trọng

### 1. Substream vs Mainstream
- **Mainstream**: Độ phân giải cao, bit rate cao, dùng cho xem đơn
- **Substream**: Độ phân giải thấp, bit rate thấp, dùng cho multi-view

### 2. Authentication
Có 3 cách auth RTSP:
1. **URL auth** (khuyến nghị):
   ```
   rtsp://user:pass@IP:554/stream
   ```

2. **Digest auth**: VLC tự động xử lý

3. **None**: Không cần username/password

### 3. TCP vs UDP
- **TCP** (khuyến nghị): Ổn định hơn, không mất gói
- **UDP**: Nhanh hơn nhưng có thể bị mất gói

App đã config dùng TCP mặc định: `--rtsp-tcp`

### 4. Firewall
Mở các port:
```
RTSP: 554
HTTP: 80, 8080
ONVIF: 8000, 8080
```

### 5. HLS (HTTP Live Streaming)
HLS thường ổn định hơn RTSP trên mobile:
```
http://IP:8080/stream.m3u8
```

## 🧪 Test URL

### Dùng VLC Desktop
```bash
# Windows
vlc rtsp://user:pass@192.168.1.100:554/stream

# Mac
/Applications/VLC.app/Contents/MacOS/VLC rtsp://user:pass@192.168.1.100:554/stream
```

### Dùng FFplay
```bash
ffplay rtsp://user:pass@192.168.1.100:554/stream
```

### Dùng cURL (test HTTP stream)
```bash
curl -I http://user:pass@192.168.1.100:8080/stream.m3u8
```

## ❌ Troubleshooting

### URL không hoạt động

1. **Ping camera**
   ```bash
   ping 192.168.1.100
   ```

2. **Telnet test port**
   ```bash
   telnet 192.168.1.100 554
   ```

3. **Check credentials**
   - Username/password có đúng không?
   - Có ký tự đặc biệt cần encode không?

4. **URL encode special characters**
   ```
   @ → %40
   : → %3A
   / → %2F
   ```
   
   Ví dụ:
   ```
   user@domain:pass → user%40domain:pass
   ```

5. **Enable RTSP trên camera**
   - Một số camera mặc định tắt RTSP
   - Cần vào settings để bật

6. **Check codec support**
   - H.264 (MPEG-4 AVC): ✅ Supported
   - H.265 (HEVC): ✅ Supported
   - MJPEG: ✅ Supported

## 🌐 Demo/Test Streams

### Public RTSP Streams
```
rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4
rtsp://demo.kuisioner.com:554/live
```

### Public HLS Streams
```
https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8
http://sample.vodobox.net/skate_phantom_flex_4k/skate_phantom_flex_4k.m3u8
```

## 📚 Tài liệu thêm

- [ONVIF Official](https://www.onvif.org/)
- [RTSP RFC 2326](https://tools.ietf.org/html/rfc2326)
- [HLS Apple](https://developer.apple.com/streaming/)
- [IP Camera URL Database](http://www.ispyconnect.com/sources.aspx)

---

**Lưu ý**: Mỗi hãng camera có thể có nhiều biến thể URL. Nếu URL trên không hoạt động, check manual hoặc dùng ONVIF Device Manager để tìm URL chính xác.
