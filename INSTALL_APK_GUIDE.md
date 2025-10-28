# 📱 Hướng Dẫn Cài APK Lên Điện Thoại

## ✅ Build APK Đang Chạy...

Quá trình build đang diễn ra. Khi xong bạn sẽ thấy:
```
✓ Built build\app\outputs\flutter-apk\app-release.apk (XX.X MB)
```

## 📍 Vị Trí File APK

Sau khi build xong, file APK sẽ ở:
```
c:\workspace\mobile\build\app\outputs\flutter-apk\app-release.apk
```

## 🔧 Cách 1: Cài Qua USB (Nhanh - Khuyến Nghị)

### Bước 1: Bật USB Debugging

**Trên điện thoại:**

1. Vào **Settings** (Cài đặt)
2. Vào **About phone** (Về điện thoại)
3. Tìm **Build number** (Số bản dựng)
4. **Nhấn liên tục 7 lần** vào Build number
5. Sẽ thấy thông báo "You are now a developer!"

6. Quay lại **Settings**
7. Vào **System** > **Developer options** (Tùy chọn nhà phát triển)
8. Bật **Developer options** (nếu đang tắt)
9. Bật **USB debugging** ✅

### Bước 2: Kết Nối USB

1. Kết nối điện thoại vào máy tính bằng cáp USB
2. Trên điện thoại: Chọn **File Transfer** hoặc **MTP** mode
3. Sẽ có popup "Allow USB debugging?" - Nhấn **OK**
4. (Tùy chọn) Check ✅ "Always allow from this computer"

### Bước 3: Kiểm Tra Kết Nối

**Trong PowerShell:**
```powershell
C:\src\flutter\bin\flutter.bat devices
```

Nên thấy điện thoại của bạn trong danh sách. Ví dụ:
```
SM-G998B (mobile) • 1234567890 • android-arm64 • Android 14 (API 34)
```

### Bước 4: Cài APK

**Cách A - Dùng Flutter:**
```powershell
cd c:\workspace\mobile
C:\src\flutter\bin\flutter.bat install
```

**Cách B - Dùng ADB trực tiếp:**
```powershell
cd c:\workspace\mobile
adb install build\app\outputs\flutter-apk\app-release.apk
```

### Bước 5: Mở App

Tìm app **"Smart IP Camera Viewer"** trong app drawer và mở!

---

## 📦 Cách 2: Copy File APK (Đơn Giản Nhất)

### Bước 1: Copy APK Vào Điện Thoại

**Option A - Qua USB Cable:**
1. Kết nối điện thoại vào máy tính
2. Chọn **File Transfer** mode
3. Mở File Explorer trên máy tính
4. Vào thư mục điện thoại (ví dụ: "SM-G998B")
5. Vào thư mục **Download** hoặc **Documents**
6. Copy file `app-release.apk` từ:
   ```
   c:\workspace\mobile\build\app\outputs\flutter-apk\app-release.apk
   ```
   Paste vào điện thoại

**Option B - Qua Google Drive:**
1. Upload file APK lên Google Drive từ máy tính
2. Mở Google Drive trên điện thoại
3. Download file APK

**Option C - Qua Email:**
1. Gửi email cho chính mình với file APK đính kèm
2. Mở email trên điện thoại
3. Download file APK

### Bước 2: Cài Đặt APK Trên Điện Thoại

1. Mở **File Manager** (Quản lý tệp) trên điện thoại
2. Vào thư mục **Download** (hoặc nơi bạn copy file)
3. Tìm file **app-release.apk**
4. Nhấn vào file APK

5. **Nếu lần đầu cài app từ nguồn này:**
   - Sẽ có thông báo "For your security, your phone is not allowed to install unknown apps from this source"
   - Nhấn **Settings**
   - Bật **Allow from this source** ✅
   - Nhấn nút **Back** để quay lại

6. Nhấn **Install**
7. Đợi cài đặt xong (~10-30 giây)
8. Nhấn **Open** hoặc **Done**

---

## 🎯 Cách 3: Share APK Qua WiFi/Bluetooth

### Dùng Nearby Share (Android)
1. Trên máy tính: Click phải file APK > Share > Nearby Share
2. Trên điện thoại: Bật Bluetooth và WiFi
3. Chấp nhận file transfer
4. Mở file APK và cài đặt

### Dùng AirDrop (Nếu có Mac)
Similar process với AirDrop

---

## 🔐 Cho Phép Cài Từ Unknown Sources

**Android 8.0 trở lên:**
- Settings > Apps > Special app access > Install unknown apps
- Chọn app bạn dùng để cài (File Manager, Chrome, etc.)
- Bật "Allow from this source"

**Android cũ hơn:**
- Settings > Security > Unknown sources ✅

---

## 🎨 Test App Sau Khi Cài

### 1. Mở App
Tìm app **"Smart IP Camera Viewer"** trong app drawer

### 2. Màn Hình Đăng Nhập
Sẽ thấy login screen với:
- Logo camera icon
- Gradient background đẹp
- Form đăng nhập

**Đăng nhập:**
- Username: `admin`
- Password: `password`

### 3. Thêm Camera Demo
Sau khi đăng nhập, nhấn nút **+** (góc dưới bên phải)

**Điền thông tin:**
- Name: `Demo Camera`
- Type: `RTSP`
- URL: `rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4`
- Username: (để trống)
- Password: (để trống)

Nhấn **Save**

### 4. Xem Video
Nhấn vào camera card để xem video

**Test các nút:**
- ▶️ Play/Pause
- 🔄 Reconnect
- 📷 Snapshot (chụp ảnh)
- ⛶ Fullscreen
- ↩️ Back

### 5. Test Multi-View
Từ home screen:
- Nhấn icon **Grid** (góc trên bên phải)
- Xem nhiều camera cùng lúc
- Chọn layout: 2x2, 3x3, 4x4

---

## ❓ Troubleshooting

### App không cài được
**"App not installed":**
- Xóa phiên bản cũ nếu đã cài trước đó
- Đảm bảo có đủ dung lượng trống (~100MB)
- Reboot điện thoại và thử lại

### App bị crash khi mở
**Kiểm tra:**
- Android phải từ 5.0 trở lên
- Có quyền Internet
- Thử cài lại app

### Không thấy app sau khi cài
- Check trong app drawer
- Search "Smart IP Camera"
- Reboot điện thoại

### Video không phát
**Kiểm tra:**
- Điện thoại có kết nối internet
- URL camera đúng
- Camera có đang online không
- Thử camera demo trước

### Login không được
- Đảm bảo đúng: `admin` / `password`
- Không có khoảng trống thừa
- Chữ thường, không viết hoa

---

## 📊 Thông Tin APK

### Kích Thước:
- **Release APK:** ~45-65 MB
- Lần đầu mở sẽ extract thêm ~50MB

### Quyền Yêu Cầu:
- ✅ Internet - Xem camera
- ✅ WiFi state - Discovery
- ✅ Network state - Check connection
- ✅ Storage - Lưu snapshot

### Yêu Cầu:
- **Android:** 5.0 (Lollipop) trở lên
- **RAM:** Tối thiểu 2GB
- **Storage:** ~150MB trống

---

## 🚀 Lưu Ý Khi Test

### ✅ Nên Test:
- Login/Logout
- Thêm/Sửa/Xóa camera
- Phát video RTSP
- Phát video HLS
- Multi-view
- Snapshot
- Fullscreen
- Rotate screen (landscape/portrait)
- Pause/Resume app
- Reconnect khi mất mạng

### ⚠️ Biết Trước:
- VLC player cần vài giây để khởi động stream lần đầu
- RTSP stream có thể lag nếu mạng yếu
- Multi-view có thể tốn pin khi xem nhiều camera
- Snapshot được lưu vào Pictures/SmartCamera/

---

## 🎉 Hoàn Thành!

Sau khi cài và test thành công:
1. ✅ App chạy mượt mà
2. ✅ Login được
3. ✅ Video phát được
4. ✅ Các tính năng hoạt động

**Bạn đã có APK production-ready để deploy!**

---

## 📞 Cần Giúp?

Nếu gặp vấn đề:
1. Check log trong PowerShell khi build
2. Chạy: `flutter doctor -v`
3. Clean và build lại: `flutter clean && flutter build apk --release`
4. Share error message để debug

Good luck! 🚀
