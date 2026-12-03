# Checklist kiểm thử thủ công — Danh sách bài tập (`/Problems/Default.aspx`)

- **Phạm vi:** `F-10` (danh sách, lọc, tìm kiếm, phân trang), `F-11` (trạng thái Đã giải / Đã thử), `F-12` (tỉ lệ AC), `GĐ-09` (ẩn bài Draft/Archived), `GĐ-25` (bỏ qua query string độ khó không hợp lệ).
- **Điều kiện trước:** Đã chạy migration/seed dữ liệu mẫu (hoặc có ≥ 21 bài `Published` để kiểm tra trang 2).

| # | Kịch bản kiểm thử | Thao tác thực hiện | Kết quả mong đợi | Đạt |
|---|---|---|---|---|
| 1 | Hiển thị danh sách công khai | Mở `/Problems/Default.aspx` với Guest | Chỉ thấy bài `Published` (≤ 20 bài/trang); không thấy bài `Draft` hoặc `Archived`; không thấy cột **Trạng thái** | [ ] |
| 2 | Lọc theo độ khó | Chọn `Dễ (Easy)` rồi bấm **Lọc** | URL đổi thành `?difficulty=Easy`; mọi dòng hiển thị đều có badge **Dễ** | [ ] |
| 3 | Lọc kết hợp Tag + Tìm kiếm | Nhập Tag `Array`, Từ khóa `sum`, bấm **Lọc** | URL chứa `tag=Array&q=sum`; chỉ hiển thị bài có tiêu đề chứa `sum` và gắn tag `Array` | [ ] |
| 4 | Chia sẻ link bộ lọc | Copy URL `?difficulty=Easy&q=sum` mở ở tab mới | Bộ lọc tự điền lại đúng giá trị trên form và hiển thị đúng danh sách lọc | [ ] |
| 5 | Query string không hợp lệ (`GĐ-25`) | Mở `/Problems/Default.aspx?difficulty=Abc` | Trang không báo lỗi; bộ lọc độ khó bị bỏ qua như không lọc | [ ] |
| 6 | Kết quả rỗng | Tìm `q=khongtontai123` | Hiển thị thông báo `"Không có bài nào."` | [ ] |
| 7 | Phân trang `DataPager` | Bấm trang `2` trên `DataPager` | URL có `?page=2`; hiển thị tối đa 20 bài tiếp theo, nút trang 2 được highlight | [ ] |
| 8 | Trạng thái User (`F-11`) & Tỉ lệ AC (`F-12`) | Đăng nhập bằng tài khoản User đã có Submit AC và Submit WA | Hiện cột **Trạng thái** (`✓` cho bài Đã giải, `•` cho bài Đã thử); bài chỉ chạy thử (`Run`) không tính vào `✓`/`•` hay tỉ lệ AC | [ ] |
| 9 | Điều hướng sang chi tiết | Bấm vào tiêu đề một bài tập | Chuyển tới `/Problems/Detail.aspx?slug=<slug>` | [ ] |
