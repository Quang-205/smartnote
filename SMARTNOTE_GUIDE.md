# 📝 SmartNote - Ứng dụng Ghi Chú Thông Minh

Ứng dụng Flutter cho phép tạo, chỉnh sửa, và quản lý các ghi chú cá nhân với lưu trữ offline trên thiết bị.

## ✨ Tính Năng

### 1. **Màn Hình Chính (Home Screen)**
- **AppBar**: Hiển thị "Smart Note - [Tên Sinh Viên] - [Mã SV]"
- **Thanh Tìm Kiếm**: Lọc ghi chú theo tiêu đề real-time
- **Danh Sách Ghi Chú**: 
  - Hiển thị dạng lưới 2 cột với thiết kế kiểu Masonry
  - Mỗi thẻ ghi chú hiển thị: tiêu đề, nội dung tóm tắt (3 dòng), thời gian
  - Bo góc, đổ bóng nhẹ
- **Empty State**: Hình ảnh minh họa và thông báo khi không có ghi chú
- **FAB**: Nút + để tạo ghi chú mới

### 2. **Màn Hình Soạn Thảo (Edit Screen)**
- Giao diện tối giản giống trang giấy trắng
- Ô nhập tiêu đề (1 dòng)
- Ô nhập nội dung (đa dòng, tự động giãn chiều cao)
- **Auto-save**: Tự động lưu khi nhấn nút Back

### 3. **Thao Tác Xóa**
- Vuốt sang trái để xóa ghi chú
- Hiển thị nền đỏ với icon thùng rác
- Dialog xác nhận trước khi xóa

### 4. **Lưu Trữ Dữ Liệu**
- Offline-only, lưu trên SharedPreferences
- Dữ liệu được mã hóa JSON
- Dữ liệu tồn tại ngay cả sau khi đóng ứng dụng hoặc khởi động lại

## 🚀 Cách Sử Dụng

### Chạy Ứng Dụng
```bash
flutter pub get
flutter run
```

### Thay Đổi Thông Tin Sinh Viên
Sửa trong [lib/main.dart](lib/main.dart):
```dart
home: HomeScreen(
  storageService: storageService,
  studentName: 'Tên Sinh Viên',  // ← Thay đổi tên
  studentId: '20240001',          // ← Thay đổi mã SV
),
```

## 📁 Cấu Trúc Project

```
lib/
├── main.dart                 # Điểm vào ứng dụng
├── models/
│   └── note.dart            # Model ghi chú
├── services/
│   └── storage_service.dart  # Quản lý lưu trữ
└── screens/
    ├── home_screen.dart      # Màn hình chính
    └── edit_screen.dart      # Màn hình soạn thảo
```

## 🔧 Dependencies

- **flutter**: SDK chính
- **shared_preferences**: Lưu trữ dữ liệu cục bộ
- **intl**: Định dạng ngày giờ
- **uuid**: Tạo ID duy nhất cho ghi chú

## ✅ Kiểm Thử

Để kiểm tra độ ổn định, bạn có thể:

1. **Tạo vài ghi chú**
2. **Thoát ứng dụng** (Kill hoặc đóng)
3. **Mở lại** - dữ liệu phải vẫn còn

```bash
flutter test
```

## 📋 Luồng Ứng Dụng

1. **Khởi động** → Đọc dữ liệu từ SharedPreferences
2. **Nếu rỗng** → Hiến màn hình trống
3. **Nếu có dữ liệu** → Hiển thị danh sách
4. **Nhấn +** → Tạo ghi chú mới
5. **Gõ và Back** → Tự động lưu
6. **Vuốt** → Xóa với xác nhận

---

**Phiên bản**: 1.0.0  
**Tác giả**: SmartNote Team
