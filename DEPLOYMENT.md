# Triển khai V1.0
1. GitHub Settings > Pages > Deploy from a branch > main > / (root). Chủ repository cần thực hiện nếu cộng tác viên không có quyền quản trị.
2. Tạo dự án Supabase riêng cho gia phả, không dùng GDC/The Wolves. Chạy database/setup.sql một lần trên dự án mới. Tắt đăng ký công khai trong Authentication nếu dùng chế độ mời riêng.
3. Tạo tài khoản được xác minh qua Authentication, gán UUID vào gp_access bằng SQL Editor (admin/member). Không cấp quyền qua metadata người dùng.
4. Mở trang Pages, chọn giả lập để thử hoặc nhập URL dự án và publishable key, email, mật khẩu để đăng nhập. Không sử dụng service_role/secret key. Phiên đăng nhập chỉ giữ trong bộ nhớ; tải lại trang cần đăng nhập lại.
5. Kiểm thử: khách không có quyền đọc; tài khoản chưa được duyệt không đọc được; member được đọc nhưng không ghi; admin thêm/sửa hồ sơ và sự kiện; kiểm tra vòng lặp cha mẹ, ngày sinh/mất; kiểm tra sao lưu và màn hình điện thoại. Chưa dùng dữ liệu thật trước khi hoàn tất kiểm thử.
6. Chỉ nhúng hoặc đặt liên kết Pages vào Google Sites sau khi xác nhận quyền riêng tư và hoạt động thực tế.
## Phạm vi
V1.0: tổng quan, cây theo cha/mẹ, hồ sơ, lọc chi, sự kiện dương lịch, xuất JSON, phân quyền máy chủ. Chế độ giả lập không lưu dữ liệu. Chưa có PWA, ảnh, vợ/chồng, tự đăng ký/phê duyệt qua giao diện, lịch âm tự động, nhập dữ liệu cũ hoặc phục hồi JSON. Không đưa dữ liệu thật lên GitHub.
