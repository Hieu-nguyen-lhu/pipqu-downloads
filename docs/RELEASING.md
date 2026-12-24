# Phát hành phiên bản mới · Release checklist

Repo này là nguồn chính thức của nút cập nhật trong Pipqu. Một commit hoặc tag Git **chưa đủ** để thông báo cho người dùng; bộ kiểm tra đọc **GitHub Releases**.

1. Tăng phiên bản của ứng dụng, tài nguyên EXE, Setup và tài liệu cho khớp. Dựng, kiểm tra rồi đóng gói trên Windows x64. Thử cả bộ cài lẫn portable, xác minh chữ ký nếu có và tính lại SHA-256.
2. Tạo **draft Release** trên đúng kho này, với tag semver mới, ví dụ `vX.Y.Z` (thay X, Y, Z bằng số). Không thay thế gói dưới tag đã phát hành. Với beta, đánh dấu **Pre-release** để bản stable không nhận nhầm.
3. Đính kèm `Pipqu-X.Y.Z-Setup.exe`, `Pipqu-X.Y.Z-Portable.zip` và `Pipqu-X.Y.Z-SHA256SUMS.txt`. Điền ghi chú thay đổi và hướng dẫn nâng cấp. Gói phải được tải lên GitHub Releases, không chỉ là liên kết trong phần mô tả. Không đưa mã nguồn riêng, bộ nhớ đệm, nhật ký QA hay khóa truy cập vào repo này.
4. Khi tất cả tệp đã sẵn sàng, xuất bản Release. Đặt các link README và landing page về gói của phiên bản mới (hoặc giữ cơ chế tự chọn gói nếu trang đã có). Với beta, **không** dùng đường dẫn `/releases/latest` thay cho trang **/releases**. Kiểm tra tải thật và so sánh hash từ bên ngoài.
5. Mở bản Pipqu cũ có chức năng cập nhật, bật kiểm tra khi mở, tắt mic/đầu ra, đóng hướng dẫn rồi kiểm tra ở **Giới thiệu**. Bản cũ phải báo mới; bản vừa phát hành không được tự nhắc lại chính nó.

**Đường đọc của ứng dụng:** [10 bản phát hành gần đây](https://api.github.com/repos/Hieu-nguyen-lhu/pipqu-downloads/releases?per_page=10). Ứng dụng đối chiếu tag/phiên bản, trạng thái public (không phải draft), tên gói Windows chính xác, kích thước khác 0 và URL tải chính thức. Beta nhận beta và stable mới phù hợp. Bản cũ không có updater sẽ phải được cập nhật thủ công.

**English.** Build, test and hash the Windows installer and portable ZIP. Stage both as release assets in a **draft** at a new semver tag, mark beta builds as prereleases, then publish after upload. Never replace bytes under an existing release tag. Refresh public download links and verify them from outside the account. An older compatible build should offer the published version, while the new version should recognize itself as current. Pushing code alone does not trigger update prompts.

## Công cụ hỗ trợ · Maintainer tool

[Publish-PipquBeta.ps1](../scripts/Publish-PipquBeta.ps1) dành cho nhà phát hành. Mặc định chỉ kiểm tra bộ cài, phiên bản PE, ZIP, mã băm và thành phần đúng trên máy, không dùng mạng.

```powershell
# Thay 0.9.6 bằng số của bản mới đã dựng / example version only.
pwsh ./scripts/Publish-PipquBeta.ps1 -Version 0.9.6 -Dist "./dist"
# Chỉ khi ghi chú và các gói đã sẵn sàng / explicitly publish after preflight:
pwsh ./scripts/Publish-PipquBeta.ps1 -Version 0.9.6 -Dist "./dist" -ReleaseNotes "./notes.md" -Publish
```

Chế độ xuất bản cần PowerShell 7 và GitHub CLI đã đăng nhập vào đúng tài khoản kho. Script không cài phần mềm, không sửa mã nguồn, không tự thay đường dẫn gắn phiên bản trong landing page. / Publishing requires PowerShell 7 and GitHub CLI signed in as the repository owner. The tool never installs the app or rewrites pinned site download links.
