---
name: viet-sach-lap-trinh
description: Biên tập, kiểm thử và cập nhật sách lập trình tiếng Việt trong repo này; dùng khi sửa chương, code mẫu, lệnh cài đặt, phiên bản hoặc bản HTML/PDF.
---

# Biên tập sách từ góc nhìn người học

1. Đọc chương trước/sau, nguồn Markdown và ví dụ liên quan từ checkout. Mở bản HTML như người đọc. Chọn một câu hỏi thực tế để mở mỗi phần. Sau giải thích, cho một đoạn nhỏ có thể chạy hoặc một bài tự kiểm; nói kết quả kỳ vọng và cách xử lý lỗi hay gặp. Viết tiếng Việt tự nhiên, xưng “bạn” nhất quán. Giải nghĩa thuật ngữ lần đầu; không rút bản thảo thành danh sách tính năng, không thêm câu chuyện hoặc số liệu không có căn cứ.
2. Tách lệnh **tạo project mới** khỏi **chạy project trong repo**. Trước mỗi lệnh, ghi rõ thư mục, SDK tối thiểu, hệ điều hành hoặc dịch vụ cần có. Không trình bày nhiều lệnh thay thế bằng dấu pipe trong block có thể sao chép.
3. Phân loại block: chạy được, cố ý báo lỗi, đoạn trích cần ngữ cảnh, hoặc minh họa lý thuyết. Chạy đúng lệnh hiển thị, đối chiếu stdout/exit/diagnostic. Test code mẫu không thay việc xác minh các nhận định trong văn bản.
4. Thông tin dễ đổi phải có nguồn chính thức cạnh nhận định và mốc ngày rà. Phân biệt **phiên bản dùng cho sách**, **phiên bản còn hỗ trợ** và **phiên bản mới phát hành**. Không tự đổi toolchain, nâng dependency hoặc tuyên bố các chapter cũ tương thích nếu chưa kiểm.
5. Dựng lại HTML từ nguồn, kiểm liên kết trang-mã, mục lục và màn hình hẹp. PDF dựng riêng; chỉ ghi “đã cập nhật PDF” khi thực sự dựng và xác minh PDF. Không thay đổi artifact lớn không liên quan.
6. Khi duyệt, báo commit, toolchain, lệnh thực chạy, số nhóm đạt và phần bỏ qua. Nếu chỉ kiểm smoke thì ghi đúng “smoke”, không tuyên bố chạy cả sách. Không commit/push/release nếu tác giả chưa yêu cầu.

## Hiểu cấu trúc C#

- Tập 1: `book/`, `code/`, `dist/`; tập sau: `tap2/` đến `tap4/` có bố cục riêng. Không chép hướng dẫn Volume 1 sang tập khác mà không kiểm câu lệnh và folder.
- Mốc ví dụ: `net10.0`; mặc định C# 14. Đối chiếu thông tin thay đổi với [Microsoft Learn cho .NET](https://learn.microsoft.com/dotnet/) và [lịch hỗ trợ](https://dotnet.microsoft.com/en-us/platform/support/policy).
- `npm ci` rồi chạy `npm run build` hoặc `npm run build:tap2`, `npm run build:tap3`, `npm run build:tap4` theo tập sửa. `bash tools/smoke-code.sh` kiểm lệnh nhập môn và một ca bất đồng bộ trong Tập 1; ứng dụng Web/API và test integration là phạm vi riêng. Với ví dụ AI, không dùng API key thật hoặc dữ liệu cá nhân; nói rõ mock khác kiểm thử LLM thật.
