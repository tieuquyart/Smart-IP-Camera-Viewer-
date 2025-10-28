# Quick Start - Build APK Ngay

## 🚀 Các Bước Nhanh

### 1. Download Android Studio (ĐANG LÀM)
👉 **Đã mở link:** https://developer.android.com/studio

**Làm gì:**
- Click nút **"Download Android Studio"** màu xanh
- Chấp nhận Terms and Conditions
- File khoảng **1-1.5 GB**
- Đợi download xong (~5-15 phút tùy internet)

---

### 2. Cài Đặt Android Studio (SAU KHI DOWNLOAD XONG)

**Chạy file:** `android-studio-XXXX.exe`

**Chọn:**
- ✅ Android Studio
- ✅ Android Virtual Device
- Install Type: **Standard** ⭐
- Accept all licenses
- Đợi download SDK (~3-4 GB, 15-30 phút)

---

### 3. Setup Flutter với Android (SAU KHI CÀI ANDROID STUDIO XONG)

**Mở PowerShell và chạy:**

```powershell
# Accept Android licenses
C:\src\flutter\bin\flutter.bat doctor --android-licenses
```

Nhấn **y** cho tất cả licenses

**Kiểm tra:**
```powershell
C:\src\flutter\bin\flutter.bat doctor -v
```

Phải thấy ✅ cho "Android toolchain"

---

### 4. Build APK (SAU KHI SETUP XONG)

```powershell
cd c:\workspace\mobile
C:\src\flutter\bin\flutter.bat build apk --release
```

**Thời gian:** 
- Lần đầu: 5-15 phút
- Các lần sau: 1-3 phút

**File APK sẽ ở:**
```
c:\workspace\mobile\build\app\outputs\flutter-apk\app-release.apk
```

---

### 5. Cài APK Lên Điện Thoại

**Cách 1 - USB (Nhanh):**
1. Bật USB Debugging trên điện thoại (Settings > Developer Options)
2. Cắm USB
3. Chạy: `C:\src\flutter\bin\flutter.bat install`

**Cách 2 - Copy File (Đơn giản):**
1. Copy file `app-release.apk` từ máy tính
2. Paste vào điện thoại (Download folder)
3. Mở file APK trên điện thoại
4. Cho phép install from unknown sources
5. Install

---

### 6. Test App

**Đăng nhập:**
- Username: `admin`
- Password: `password`

**Test camera demo:**
- Type: RTSP
- URL: `rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4`

---

## ⏱️ Timeline

| Bước | Thời Gian |
|------|-----------|
| 1. Download Android Studio | 5-15 phút |
| 2. Cài Android Studio + SDK | 20-40 phút |
| 3. Accept licenses | 2 phút |
| 4. Build APK lần đầu | 5-15 phút |
| 5. Cài lên điện thoại | 1-2 phút |
| **Tổng** | **~45-90 phút** |

---

## 📱 Tính Năng App

✅ **Login screen** với animation đẹp
✅ **RTSP/HLS streaming** với VLC player
✅ **Multi-view** xem nhiều camera cùng lúc
✅ **Auto-discovery** tìm camera trong mạng
✅ **Snapshot** chụp ảnh từ video
✅ **Fullscreen** xem toàn màn hình
✅ **Secure storage** lưu mật khẩu an toàn
✅ **Material 3 UI** giao diện hiện đại

---

## 🆘 Nếu Gặp Lỗi

**"Android toolchain not found":**
```powershell
# Mở Android Studio > Tools > SDK Manager
# Cài Android SDK Platform-Tools
# Chạy lại: flutter doctor --android-licenses
```

**"Gradle build failed":**
```powershell
C:\src\flutter\bin\flutter.bat clean
C:\src\flutter\bin\flutter.bat build apk --release
```

**APK không cài được:**
- Bật "Install from unknown sources" trong Settings
- Điện thoại phải Android 5.0 trở lên

---

## 📚 Tài Liệu Chi Tiết

Xem file **ANDROID_STUDIO_SETUP.md** để có hướng dẫn chi tiết với screenshots và troubleshooting đầy đủ.

---

## ✅ Hiện Tại

👉 **BẠN ĐANG Ở BƯỚC 1:** Download Android Studio

**Link đã mở:** https://developer.android.com/studio

**Hành động tiếp theo:** Click "Download Android Studio" và đợi download xong!

Sau khi download xong, báo tôi biết để chuyển sang bước 2! 🚀
