# Cập nhật

Một mục menu duy nhất giữ mọi thứ luôn cập nhật: _Update > Omarchy_ trong menu Omarchy (`Super + Space`), hoặc `omarchy update` trong terminal. Nó cập nhật chính Omarchy và mọi gói trên hệ thống, đồng thời tạo [ảnh chụp nhanh](48-system-snapshots.md) trước, vì vậy một bản cập nhật lỗi không bao giờ cách việc được hoàn tác quá một lần khởi động lại.

Khi có bản phát hành mới, một biểu tượng mũi tên vòng tròn xuất hiện ở bên phải đồng hồ của bạn. Nhấp vào nó và quá trình cập nhật sẽ bắt đầu.

![Biểu tượng cập nhật bên cạnh đồng hồ trên thanh trên cùng](images/update-available.webp)

### Bản cập nhật làm gì

Chính Omarchy được cài đặt dưới dạng các gói pacman thông thường (pacman là trình quản lý gói của Arch) từ [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs). Một bản cập nhật:

1. Tạo ảnh chụp nhanh của hệ thống ở trạng thái hiện tại.
2. Cài đặt [bản phát hành Omarchy mới nhất](https://github.com/omacom/omarchy/releases) và cập nhật tất cả các gói hệ thống từ [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Chạy mọi migration đang chờ, những script nhỏ đưa thiết lập hiện có của bạn theo kịp bản phát hành mới.
4. Cập nhật các gói từ [AUR](https://aur.archlinux.org/), nếu bạn đã cài bất kỳ gói nào.

### Đừng cập nhật trực tiếp bằng pacman hoặc yay

Nếu bạn đã quen với Arch, bạn có thể bị cám dỗ chỉ chạy `pacman -Syu` hoặc `yay -Syu` cho xong. Nhưng khi đó bạn sẽ bỏ lỡ ảnh chụp nhanh, các migration và các bản cập nhật cấu hình mà Omarchy chạy cùng với các gói mới. Đó là lý do Omarchy chặn việc nâng cấp hệ thống trực tiếp và thay vào đó chỉ bạn đến `omarchy update`. (Nếu bạn thực sự biết mình đang làm gì, cơ chế chặn này sẽ cho bạn biết cách bỏ qua nó cho một giao dịch duy nhất.)

### Khôi phục sau bản cập nhật lỗi

Nếu bạn gặp sự cố sau một bản cập nhật, hãy khôi phục hệ thống về ảnh chụp nhanh được tạo ngay trước đó. Chọn _System > Snapshots_ trong menu Omarchy, hoặc giữ `Space` trong khi máy khởi động, và chọn ảnh chụp nhanh từ trước bản cập nhật. Trên các bản cài đặt cũ hơn khởi động bằng Limine, nhấn bất kỳ phím nào khi Limine bắt đầu và chọn ảnh chụp nhanh tại đó. Xem [ảnh chụp nhanh hệ thống](48-system-snapshots.md) để biết quy trình đầy đủ, bao gồm cả việc cần làm khi máy hoàn toàn không khởi động được.

Nếu chính các tệp cấu hình của bạn bị hỏng chứ không phải bản cập nhật, hãy xem [đặt lại về mặc định](44-dotfiles.md#resetting-to-the-defaults).

### Cập nhật firmware

Các gói của bạn không phải là thứ duy nhất trở nên lỗi thời. Nhiều laptop và thiết bị ngoại vi cung cấp firmware cho BIOS, SSD và dock thông qua Linux Vendor Firmware Service, và _Update > Firmware_ trong menu Omarchy sẽ tải về và cài đặt bất cứ thứ gì phần cứng của bạn đang chờ. Nó cài đặt `fwupd` vào lần đầu tiên bạn chạy nó. Rất nhiều firmware chỉ có thể được ghi trong lúc khởi động lại, vì vậy đừng ngạc nhiên khi được yêu cầu khởi động lại.

Khi bạn cần thay đổi một cài đặt trong chính BIOS, hãy giữ `Alt` trong menu hệ thống (`Super + Escape`) và _Reboot_ sẽ biến thành _Reboot to BIOS_, khởi động lại thẳng vào phần thiết lập firmware mà không phải canh đúng phím khi khởi động. Từ terminal, lệnh đó là `omarchy system firmware`.

### Chuyển đổi kernel

Kernel là phần cốt lõi của Linux, phần giao tiếp với phần cứng của bạn. Omarchy khởi động kernel `linux-omarchy` của riêng nó, nhưng bạn có thể giữ các kernel khác được cài đặt bên cạnh nó, như kernel Arch gốc `linux` hoặc một bản dựng thử nghiệm mà bạn đang kiểm tra.

Khi có nhiều hơn một kernel, _Update > Kernel_ trong menu Omarchy liệt kê chúng với một dấu kiểm bên cạnh kernel khởi động theo mặc định. Chọn một kernel khác, nhập mật khẩu của bạn một lần, và nó sẽ khởi động sau lần khởi động lại tiếp theo. Các kernel khác vẫn ở trong menu khởi động, vì vậy bạn vẫn có thể chọn một kernel bằng tay nếu kernel mặc định mới gây rắc rối cho bạn.

Trong terminal:

- `omarchy kernel` hiển thị kernel mặc định hiện tại.
- `omarchy kernel list` hiển thị những gì đã được cài đặt.
- `omarchy kernel set <kernel>` chuyển đổi.
