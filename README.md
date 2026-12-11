# Nhà Vui 2050 — Hướng dẫn triển khai GitHub Pages & Supabase

## 1. Cấu hình Supabase
1. Mở **Supabase SQL Editor** và chạy toàn bộ nội dung tệp `supabase_schema.sql`.
2. Vào **Project Settings → API** để lấy `Project URL` và `anon / publishable key`.
3. Bạn có thể điền trực tiếp 2 giá trị này vào phần `DEFAULT_SUPABASE_CONFIG` trong `index.html`, hoặc nhập trực tiếp trong mục **Cài đặt đồng bộ** trên màn hình đăng nhập của ứng dụng.

## 2. Đẩy lên GitHub Pages
1. Tạo repository mới trên GitHub (ví dụ: `nep-nha-2050`).
2. Tải lên toàn bộ các tệp: `index.html`, `manifest.json`, `sw.js`, `icon-180.png`, `icon-192.png`, `icon-512.png`, `og-preview.png`.
3. Vào **Settings → Pages → Deploy from a branch (`main` / root)** và lưu lại.

## 3. Cài đặt lên điện thoại (iOS / Android)
- Mở đường dẫn GitHub Pages bằng Safari (iOS) hoặc Chrome (Android).
- Chọn **Thêm vào màn hình chính (Add to Home Screen)**.
- Đăng nhập lần đầu bằng **Khởi tạo Phòng Gia Đình** (tài khoản Quản trị đầu tiên), sau đó các thành viên khác đăng ký bằng SĐT + PIN và chờ Quản trị viên duyệt.

- Mở mục **Cài đặt sử dụng trên điện thoại** ngay trên màn hình đăng nhập (hoặc biểu tượng chuông sau khi vào app) để cài đặt 1 chạm (Android), xem hướng dẫn iOS và bật thông báo/chấm đỏ icon.

- **Hiển thị ảnh xem trước khi gửi link qua Zalo:** Thẻ `og:image` đã trỏ sẵn tới `./og-preview.png` (1200×630). Để Zalo hiển thị ảnh ổn định nhất, bạn có thể thay `./og-preview.png` trong `index.html` bằng đường dẫn đầy đủ `https://<ten-github>.github.io/<ten-repo>/og-preview.png`.
