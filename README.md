# Cờ tướng online với Supabase (không cần máy chủ riêng, không cần đăng nhập)

Trang tĩnh: dữ liệu các bàn và đồng bộ thời gian thực do Supabase đảm nhiệm.

## 1. Tạo dự án Supabase
1. Vào supabase.com, tạo project mới (gói Free là đủ).
2. Mở **SQL Editor**, dán toàn bộ nội dung `supabase.sql` rồi **Run**.
3. Mở **Project Settings > API**, copy **Project URL** và **anon public key** vào `config.js`.

## 2. Đưa lên git
```
git init
git add .
git commit -m "Cờ tướng online (Supabase)"
git branch -M main
git remote add origin https://github.com/<tên-bạn>/co-tuong-supabase.git
git push -u origin main
```

## 3. Triển khai (chọn một)
Đây là trang tĩnh, không có bước build, thư mục xuất bản là thư mục gốc.
- **GitHub Pages**: Settings > Pages > Deploy from branch > `main` / root.
- **Netlify / Vercel / Cloudflare Pages**: import repo, để trống Build command, Output directory là `.`

Gửi link cho bạn bè là chơi được.

## Ghi chú
- Ai có link đều đọc/ghi được các bàn (chính sách RLS mở cho vai trò `anon`). Phù hợp chơi với bạn bè; muốn chặt hơn cần thêm đăng nhập.
- Giờ được từng máy tự đếm và ghi lại sau mỗi nước, nên không chính xác tuyệt đối như bản dùng máy chủ WebSocket. Nếu cả hai người cùng đóng trang, ván tạm dừng cho tới khi có người mở lại.
- Mỗi nước đi được ghi kèm số phiên bản (`v`) nên hai máy ghi cùng lúc thì chỉ một bên được nhận.

## Thêm / sửa / xóa bàn
- **Thêm**: điền form "Tạo bàn mới" rồi bấm **Tạo bàn**.
- **Sửa**: ở bàn bạn đang ngồi, bấm **Sửa**, form sẽ nạp sẵn thông tin. Đổi tên bàn, số phút, số giây cộng thêm rồi bấm **Lưu thay đổi** (bàn đang chơi chỉ đổi được tên).
- **Xóa**: bấm **Xóa**, bấm lần nữa để xác nhận. Bàn biến mất với mọi người, người đang ở trong bàn được đưa về sảnh.
