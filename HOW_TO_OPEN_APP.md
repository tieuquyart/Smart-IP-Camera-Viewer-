# 🌐 Cách xem App đang chạy

## ✅ App đã CHẠY thành công!

Nhưng bạn cần biết cách mở đúng:

---

## 🎯 CÁCH MỞ APP:

### Cách 1: Tìm Chrome Window (Khuyến nghị)
1. Nhìn vào **Taskbar** của Windows
2. Tìm icon **Chrome** 
3. Hover chuột lên để xem các tab
4. Tìm tab có tên: **"Smart IP Camera Viewer"** hoặc **"localhost"**
5. Click vào tab đó!

### Cách 2: Mở URL trực tiếp
Sau khi app connect xong (khoảng 10-30 giây), mở Chrome và gõ:

```
http://localhost:8080
```

### Cách 3: Check tất cả Chrome windows
- Nhấn **Alt + Tab** để xem tất cả windows
- Tìm Chrome window mới
- Hoặc nhấn **Windows + Tab** để xem Task View

---

## ❌ KHÔNG DÙNG CÁC URL NÀY:

Đây là debug service URLs, **KHÔNG PHẢI APP URL**:
- ❌ http://127.0.0.1:62362 (Debug service)
- ❌ ws://127.0.0.1:62362/... (WebSocket)
- ❌ http://127.0.0.1:9100 (DevTools)

---

## ✅ URL ĐÚNG:

Sau khi app khởi động xong:
- ✅ **http://localhost:8080** ← MỞ CÁI NÀY!

Hoặc Chrome tự mở 1 tab mới với URL này.

---

## 🔍 Kiểm tra App đang chạy:

Trong terminal bạn sẽ thấy:
```
Flutter run key commands.
r Hot reload.
...
```

Nếu thấy dòng này = App đã chạy thành công!

Bây giờ CHỈ CẦN tìm Chrome window hoặc mở http://localhost:8080

---

## 🐛 Nếu vẫn không thấy:

### Debug bằng cách:
1. Mở Chrome thủ công
2. Gõ: `chrome://version/` để check Chrome có đang chạy
3. Mở tab mới và gõ: `http://localhost:8080`
4. Chờ 5-10 giây để page load

### Hoặc restart app:
1. Trong terminal gõ: `q` (để quit)
2. Chạy lại:
   ```powershell
   C:\src\flutter\bin\flutter.bat run -d chrome --web-hostname=localhost --web-port=8080
   ```
3. Ngay khi thấy "Flutter run key commands", mở Chrome và vào `http://localhost:8080`

---

## 📱 Khi đã thấy App:

Bạn sẽ thấy giao diện:

```
┌─────────────────────────────────────┐
│  Smart IP Camera Viewer         [≡] │
├─────────────────────────────────────┤
│                                     │
│         📹                          │
│    Chưa có camera nào               │
│                                     │
│  Nhấn nút bên dưới để thêm camera   │
│                                     │
│   [ Thêm Camera Đầu Tiên ]          │
│                                     │
└─────────────────────────────────────┘
              
              [+] (Floating button)
```

Nếu thấy màn hình này = THÀNH CÔNG! 🎉

---

## 🎯 Thử ngay:

1. Click nút **[+]** hoặc **"Thêm Camera Đầu Tiên"**
2. Nhập:
   - Tên: `Demo Camera`
   - Loại: `RTSP`
   - URL: `rtsp://wowzaec2demo.streamlock.net/vod/mp4:BigBuckBunny_115k.mp4`
3. Click **"Lưu"**
4. Click vào camera card để xem video!

---

## 💡 Tip:

Nếu Chrome không tự mở:
- Mở Chrome thủ công
- Gõ `localhost:8080`
- Bookmark URL này để dùng lại

**App đang chạy trong terminal, chỉ cần mở Chrome!** 🚀
