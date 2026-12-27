<p align="center"><img src="assets/pipqu.png" width="84" height="84" alt="Pipqu" /></p>
<h1 align="center">Pipqu (Pipqu Studio)</h1>
<p align="center"><b>Avatar 2D chuyển động theo giọng nói của bạn</b><br/>Windows x64 · Việt / English · Beta</p>
<p align="center"><a href="https://pipqu-studio.pages.dev/">Trang chủ</a> &nbsp;|&nbsp; Tiếng Việt · <a href="README.en.md">English</a> &nbsp;|&nbsp; <a href="https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases">Các bản phát hành</a> &nbsp;|&nbsp; <a href="https://github.com/Hieu-nguyen-lhu/pipqu-downloads/issues">Góp ý</a></p>

**Pipqu Studio là phần mềm PNGTuber miễn phí cho Windows và OBS.** [Hướng dẫn PNGTuber miễn phí bằng tiếng Việt](https://pipqu-studio.pages.dev/huong-dan-pngtuber-mien-phi/) · [Xem video demo](https://pipqu-studio.pages.dev/video/).

Chọn nhân vật, bật mic rồi nói thử một câu: Pipqu đo âm lượng ngay trên máy để avatar mở miệng theo giọng bạn. Cửa sổ phát chỉ chứa nhân vật để bạn đưa vào OBS, không cần webcam hay tài khoản Pipqu.

![Phòng phát Pipqu: xem trước avatar, chọn nhân vật, biểu cảm và điều chỉnh micro](assets/vi-dark-page0.png)

## Tải Pipqu cho Windows

| Chọn bản nào? | Tải 0.9.5 Beta |
| :--- | :--- |
| **Bộ cài** · cài cho tài khoản Windows hiện tại, tạo lối tắt | [Tải bộ cài (.exe)](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-Setup.exe) |
| **Portable** · giải nén vào thư mục riêng rồi chạy `Pipqu.exe` | [Tải bản portable (.zip)](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-Portable.zip) |

[Xem ghi chú 0.9.5](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/tag/v0.9.5) · [Mã SHA-256](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases/download/v0.9.5/Pipqu-0.9.5-SHA256SUMS.txt) · [Tất cả phiên bản](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases)

> Bản beta này dành cho **Windows x64**. Bộ cài và ứng dụng **chưa có chữ ký số Authenticode**, nên Windows có thể cảnh báo nhà phát hành chưa xác minh. Chỉ tải từ kho chính thức này. Bạn có thể đối chiếu mã tệp bằng `Get-FileHash .\Pipqu-0.9.5-Setup.exe -Algorithm SHA256` trong PowerShell. Đây không phải bản Microsoft Store.

## Đưa nhân vật lên hình

1. **Chọn nhân vật và biểu cảm.** Khi mở lần đầu, đi theo hướng dẫn 5 bước. Nút **?** hoặc **F1** mở lại hướng dẫn.
2. **Chọn mic rồi bật.** Nói bình thường và chỉnh **Ngưỡng mở miệng** cho tới khi nhân vật phản ứng lúc bạn nói nhưng im khi phòng yên. Trong **Cài đặt → Âm thanh** có bước cân chỉnh 5 giây. Mic tắt khi khởi động mới.
3. **Mở cửa sổ phát.** Trong OBS, thêm nguồn **Window Capture** và chọn chính xác **Pipqu • Output**, không chọn bảng điều khiển Pipqu. Nếu nền trong suốt không được thu đúng, dùng nền xanh và bộ lọc **Chroma Key**.
4. **Thêm giọng nói trong OBS.** Mic của Pipqu chỉ điều khiển khuôn miệng. Dùng **Mic/Aux** hoặc **Audio Input Capture** trong OBS để khán giả nghe tiếng; đừng thêm cùng mic hai lần. Ghi thử 10 giây trước buổi phát.

| Hướng dẫn lần đầu | Thiết lập âm thanh |
| :---: | :---: |
| ![Hướng dẫn lần đầu ở giao diện sáng](assets/vi-light-guide1.png) | ![Chọn và cân chỉnh mic trong phần Âm thanh](assets/vi-dark-page1.png) |

## Khi đang ghi hình

- **12 nhân vật dựng sẵn**, biểu cảm thủ công hoặc tự động. Đổi nhanh bằng **Ctrl + Alt + F1…F12**.
- Khóa vị trí cửa sổ phát để chuột đi xuyên qua avatar. Tùy chọn nền trong suốt, xanh lá hoặc xanh dương.
- **Ctrl + Alt + M** bật/tắt mic của Pipqu; **Ctrl + Alt + O** hiện/ẩn đầu ra. **Ctrl + Alt + H** ẩn nhanh đầu ra và tắt mic Pipqu, *không* tắt mic của OBS.
- Đổi tiếng Việt/Anh và giao diện sáng/tối ngay trên thanh công cụ. Bấm biểu tượng Pipqu trong khay Windows nếu đã ẩn bảng điều khiển.

## Cập nhật và hỗ trợ

Khi có bản tương thích mới trên [GitHub Releases](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/releases), Pipqu sẽ kiểm tra trong lần mở app tiếp theo nếu có mạng và đang bật **Tự kiểm tra cập nhật khi mở**. Hộp thoại đợi lúc bạn không dùng mic/cửa sổ phát. **Tải cập nhật** mở trang phát hành để bạn chọn bộ cài hoặc portable; **Để sau** bỏ qua lần nhắc đó. Pipqu không âm thầm tải, cài đặt hay khởi động lại. Để kiểm tra thủ công, mở **Cài đặt → Giới thiệu → Kiểm tra cập nhật**.

Trước khi thay phiên bản, nhấp phải biểu tượng Pipqu ở khay Windows và chọn **Thoát hoàn toàn**. Chạy bộ cài mới, hoặc giải nén gói portable mới vào thư mục riêng. Hai bản dùng chung thiết lập trên máy. Với bản cũ không có bộ kiểm tra cập nhật, tải bản hiện tại thủ công một lần.

- [Báo lỗi hoặc đề xuất tính năng](https://github.com/Hieu-nguyen-lhu/pipqu-downloads/issues/new/choose). Nêu phiên bản Windows, Pipqu, cách tái hiện và kết quả mong đợi. Đừng gửi nhật ký chưa xem lại hoặc thông tin cá nhân.
- [Quyền riêng tư](docs/PRIVACY.md) · [Thông báo thư viện bên thứ ba](docs/THIRD-PARTY-NOTICES.txt) · [Quy trình tạo bản phát hành](docs/RELEASING.md).

Kho này dành cho các bản tải chính thức và phản hồi của người dùng, không chứa mã nguồn riêng của ứng dụng.
