# The CompanyS - **Version 1.5.17**

[Tiếng Việt](README_VN.md) | [English](README_EN.md)

**The CompanyS** là ứng dụng desktop native viết bằng **Go** với giao diện **Fyne** hiện đại (hỗ trợ **Windows**, **macOS** và **Linux**, cài đặt gọn sạch và tự động cập nhật nền), hợp nhất **2 tính năng lớn** phục vụ lập trình viên làm việc với AI trong cùng một không gian duy nhất:

1. **Company (`CEO-Kit` — Phòng Kỹ thuật Phần mềm):** Bộ máy điều phối đa tác nhân AI chuẩn hóa (`ceo-kit` CLI + MCP Server) tích hợp sẵn hướng dẫn vận hành tương tác ngay trong ứng dụng.
2. **Accounts Manager:** Hệ thống quản lý đa tài khoản, theo dõi quota thời gian thực và tự động chuyển đổi tài khoản không gián đoạn cho các AI IDE (**Antigravity, ChatGPT app, Claude Code, ...**).

![Giao diện chính The CompanyS](assets/readme/app_home.png)

---

## Chi tiết Tính năng

### 1. Company (`CEO-Kit` — Điều phối Đa Tác nhân AI)

Tổ chức công việc phát triển phần mềm bằng AI theo mô hình phòng ban kỷ luật, minh bạch và kiểm chứng độc lập, mở đầu với **Phòng Kỹ thuật Phần mềm — Software Engineering Room (`CEO-Kit`)** và sẵn sàng mở rộng thêm các phòng ban chuyên môn khác.

- **Tích hợp sẵn `ceo-kit` CLI & Máy chủ MCP:**
  - Được đóng gói sẵn trực tiếp bên trong bộ cài **The CompanyS** trên Windows, macOS và Linux, không cần cài đặt rời.
  - Tự động thiết lập cấu hình MCP `"ceo-kit"` (với 4 công cụ chuẩn: `ceo_kit`, `get_lane_skill`, `get_lane_reference`, `ceo_command`) cho các IDE/CLI hỗ trợ: **Antigravity**, **Codex**, **Cursor**, **Claude Desktop** và **Claude Code**.
  - Tự động khởi tạo và đồng bộ ngữ cảnh vận hành `AGENTS.md` / `CLAUDE.md` từ nguồn chân lý duy nhất (SSOT) nhúng trong binary; nâng cấp ứng dụng an toàn mà không làm gián đoạn các phiên MCP đang chạy trên IDE.
- **Đội hình 9 Vai trò Chuyên biệt (Lanes) & Bàn giao Zero-Trust:**
  - Tách bạch rõ trách nhiệm giữa **Owner**, **CEO Command Hub**, nhánh **Chiến lược** (`System Architect`, `Strategic Planner`) và chuỗi **6 tầng Thực thi chuyên biệt** (`Engineer → Coder → QA → Supervisor → Mechanical Planner → Release`).
  - Mỗi tác vụ được giao theo hợp đồng rõ ràng, thi công chính xác theo phạm vi khóa, kiểm thử runtime thực tế và kiểm toán độc lập bởi `Supervisor` theo nguyên tắc Zero-Trust; tích hợp cơ chế cảnh báo và ứng cứu khẩn cấp **FAST BLOCK / FAST REJECT** khi gặp sự cố chặn luồng.
- **Không gian hướng dẫn tương tác `Company → Software Room` ngay trong ứng dụng:**
  - Gồm 4 mục tài liệu song ngữ Việt – Anh đồng bộ theo giao diện hiện tại:
    1. **Tổng quan & Kiến trúc:** Sơ đồ đội hình tác chiến và kiến trúc điều phối (bấm để phóng to trực tiếp).
    2. **Khởi động & Prompt mẫu:** Prompt bổ nhiệm CEO chuẩn cho lần đầu setup repository và các phiên làm việc tiếp theo, kèm nút **Sao chép** 1 chạm.
    3. **Quy trình 5 bước Kiến trúc sư:** Quy trình thảo luận kiến trúc, xuất đặc tả, kiểm tra chéo codebase đến khi không còn sai lệch trước khi bàn giao thi công.
    4. **Danh mục Lanes & Lệnh:** Bảng tra cứu đầy đủ 9 vai trò, 4 MCP tools và các lệnh CLI tham khảo.

![Đội hình Tác chiến — Ma trận Điều phối Lane CEO](assets/readme/ceo_workflow.png)

![Sơ đồ Kiến trúc Điều phối Chi tiết CEO-Kit](assets/readme/ceo_architecture.png)

---

### 2. Accounts Manager (Quản lý Đa Tài khoản & Tự động Chuyển đổi)

Nếu bạn có 1 tài khoản cá nhân, 1 tài khoản công ty, 1 tài khoản để làm dự án bên ngoài; mỗi khi chuyển tài khoản để làm việc cứ phải sign in/out mất thời gian thì tính năng này chính là dành cho bạn.

#### **Khi tài khoản được chuyển tự động, tất cả công việc đang làm vẫn tiếp tục bình thường, tuyệt đối không bị gián đoạn, không cần can thiệp thủ công.**

#### **An toàn vì tuân thủ theo cơ chế chuyển đổi tài khoản được các IDEs cho phép. Không can thiệp mã nguồn của IDEs (Antigravity, ChatGPT app, Claude Code, ...), không dùng cơ chế bọc API.**

Tích hợp toàn diện hệ thống **Chuyển Đổi Tài Khoản Tự Động (Autonomous Multi-Account Switcher & Failover Daemon)** với đường ống 3 giai đoạn nâng cao kèm bộ lọc chống nhảy tài khoản lặp (**Anti-Thrashing Guard**). Bạn có thể linh hoạt chọn giữa chuyển tài khoản thủ công (bằng nút **`[Chuyển]`** trên GUI) và chuyển đổi tự động hoàn toàn (**AutoSwitch**). Khi bật chế độ tự động, hệ thống giám sát quota liên tục, phát hiện cạn kiệt tài nguyên, thử lại an toàn trong bộ nhớ, sàng lọc ứng viên sạch và tự động chọn tài khoản dự phòng tối ưu nhất theo thuật toán **Burn-down Sorter** mà không làm gián đoạn dòng công việc.

![Giao diện Accounts Manager — Quản lý Đa Tài khoản & Theo dõi Quota](assets/readme/accounts_manager.jpg)

- **Đồng bộ Quota tức thì khi khởi động (Initial Sync tại t = 0):**
  - Xóa bỏ độ trễ khi mở ứng dụng, tự động kéo dữ liệu quota mới nhất từ hệ thống của các IDEs hỗ trợ (**Antigravity, ChatGPT app, Claude Code, ...**) ngay trong giây đầu tiên.
  - Hoạt động tức thì bất kể công tắc **Tự động** đang BẬT hay TẮT, cập nhật ngay số liệu quota lên toàn bộ thẻ tài khoản.
  - Tự động kích hoạt chuyển đổi tài khoản ngay khi mở app nếu phát hiện tài khoản đang dùng đã cạn kiệt, đảm bảo chuyển dự phòng tức thì không cần thao tác tay.
- **Thuật toán AutoSwitch 3 Giai đoạn Thông minh:**
  - **Giai đoạn 1 (Phát hiện):** Giám sát liên tục để phát hiện cạn kiệt quota thời gian thực qua mã lỗi `429`, thông báo chạm trần hạn mức và đánh giá telemetry chu kỳ nền chủ động.
  - **Giai đoạn 2 (Lọc ứng viên & Chống nhảy lặp Thrashing):** Áp dụng ngưỡng hạn mức tuần an toàn nghiêm ngặt **> 2%** (loại bỏ hoàn toàn tài khoản `<= 2%`) cùng điều kiện "VÀ" bắt buộc (**5h > 2% VÀ Tuần > 2%**), triệt tiêu hiện tượng nhảy tài khoản liên tục (**Thrashing / Flapping Loop**); tự động giữ chế độ chờ (**Standby**) khi các tài khoản dự phòng tạm thời đang hồi hạn mức.
  - **Giai đoạn 3 (Sắp xếp Burn-down & Preflight an toàn):** Luân chuyển đến tài khoản dự phòng tối ưu nhất theo nguyên tắc Burn-down (ưu tiên hạn mức tuần thấp nhất trước `w1 < w2`), thực hiện kiểm tra preflight quota thực tế trước khi chốt chuyển đổi.
- **Giao diện lưới thẻ tài khoản trực quan:** Hiển thị gọn gàng với các trạng thái và nút thao tác rõ ràng:
  - `[✔ Đang dùng]`: Tài khoản đang hoạt động trong IDE tương ứng (**Antigravity, ChatGPT app, Claude Code, ...**).
  - `[Chuyển]`: Đổi sang tài khoản này nhanh chóng chỉ với 1 thao tác bấm.
  - `[Cần OAuth]`: Tài khoản chưa xác thực OAuth — đăng nhập tài khoản đó vào IDE hoặc bấm trực tiếp trên thẻ để hoàn tất xác thực OAuth qua trình duyệt mà không ảnh hưởng phiên đang chạy.
- **Dashboard theo dõi Quota chi tiết & Làm mới tức thì:** Theo dõi trực quan phần trăm quota còn lại theo cả chu kỳ **5h** và chu kỳ **Tuần**; thanh tiến trình tự đổi màu theo mức độ khả dụng (xanh: dồi dào, vàng: trung bình, đỏ: sắp cạn); hỗ trợ làm mới toàn bộ danh sách hoặc từng tài khoản trong tích tắc.
- **Điều khiển linh hoạt & Bảo vệ thao tác:** Công tắc **Tự động** (`AutoSwitch`), chế độ **Ẩn tài khoản** (`Mask Accounts`), **Nút xóa an toàn** kèm hộp thoại xác nhận Danger chống xóa nhầm tài khoản đang hoạt động, và **Thanh trạng thái thời gian thực** (`IDLE`, `EVALUATING`, `SWITCHING`, `SWITCHED`...).

---

### 3. Trải nghiệm Ứng dụng Thống nhất

- **Chuyển mô-đun nhanh bằng phím nổi 3D:** Dễ dàng chuyển đổi mượt mà giữa màn hình chính **The CompanyS**, **Company** và **Accounts Manager** mà vẫn giữ nguyên trạng thái hoạt động nền.
- **Cửa sổ không viền mượt mà & Hộp thoại đóng ứng dụng:** Hỗ trợ cơ chế cửa sổ gốc trên Windows (phản hồi ngay cú bấm đầu tiên, Aero Snap, kéo viền đổi kích thước, hỗ trợ cả máy ảo không có GPU phần cứng), kèm hộp thoại khi đóng để chọn **Thu nhỏ xuống Tray** (khay hệ thống động) hoặc **Tắt hoàn toàn** mà vẫn lưu sạch cấu hình.
- **3 chủ đề giao diện & Song ngữ Việt – Anh:** Chuyển đổi tức thì giữa **Dark**, **Light**, **Warm** và giữa **VN / EN** trên toàn bộ ứng dụng.
- **Tiện ích đi kèm:** Ghim **Always-on-Top**, dải câu trích dẫn `the_life` tự tạm dừng thông minh khi thu nhỏ/ẩn tray, và nút truy cập nhanh cộng đồng **Hỗ trợ** Telegram ngay trên thanh tiêu đề.

---

## Cài đặt & Khởi chạy

### 1. Bản phát hành chính thức

**The CompanyS** được phát hành chính thức qua **GitHub Releases** kèm bảng mã kiểm tra `checksums.txt` và cơ chế tự động cập nhật nền:

- **Windows (Bộ cài MSI):**
  - Tải `The_CompanyS_<version>-windows-amd64.msi` từ trang **Releases** chính thức và đối chiếu mã kiểm tra trong `checksums.txt`.
  - Chạy bộ cài để cài đặt trải nghiệm Zero-Console (giữ nguyên tài khoản và cấu hình khi nâng cấp) và khởi chạy ứng dụng.
- **macOS & Linux (`install.sh`):**
  - Tải và chạy script cài đặt `install.sh` từ trang **Releases** chính thức (cài đặt trong không gian người dùng, không cần quyền `sudo`, tự động tải đúng gói kiến trúc `darwin-arm64/amd64` hoặc `linux-amd64/arm64` kèm kiểm tra SHA-256).
  - *Lưu ý:* Tính năng kết nối trực tiếp với ứng dụng desktop trên macOS hiện đang chờ kiểm chứng trên máy Mac thật.

### 2. Hướng dẫn sử dụng nhanh

#### Sử dụng `Company` (`CEO-Kit`)
1. **Khởi động lại IDE:** Sau khi cài đặt hoặc nâng cấp **The CompanyS**, khởi động lại các IDE đang mở để IDE nạp cấu hình MCP `"ceo-kit"` mới nhất.
2. **Mở hướng dẫn trong app:** Chọn tab **Company** (`Phòng Kỹ thuật Phần mềm — CEO-Kit`) để xem sơ đồ kiến trúc và bấm **Sao chép** prompt bổ nhiệm CEO chuẩn.
3. **Bắt đầu vận hành:** Dán prompt vào khung chat AI trong repository dự án của bạn và áp dụng **Quy trình 5 bước Kiến trúc sư** ngay trong ứng dụng.

#### Sử dụng `Accounts Manager`

Chỉ cần cài đặt và mở **The CompanyS** lên (có shortcut trên màn hình Desktop), sau đó chọn tab **Accounts Manager**:

- **Môi trường Antigravity:**
  1. Đăng nhập các tài khoản dùng Antigravity vào **Chrome**.
  2. Bấm nút **Thêm** (`Add`), chọn **Quét Chrome** (`Scan Chrome`), rồi nhấn **Thêm** (`Add`) các tài khoản muốn dùng.
  3. Nếu tài khoản nào chưa OAuth sẽ hiển thị **`[Cần OAuth]`** (`[Need OAuth]`), nghĩa là cần đăng nhập tài khoản đó vào Antigravity (hoặc bấm trực tiếp nút **`[Cần OAuth]`** trên thẻ để xác thực nhanh qua trình duyệt). Phần mềm sẽ tự nhận diện những tài khoản đã đăng nhập.
  4. Muốn thêm tài khoản mới thì đăng xuất (**Sign out**) khỏi Antigravity và đăng nhập tài khoản mới, lặp lại như vậy cho đến khi thêm hết tất cả tài khoản muốn dùng.
  5. Gạt bật nút **Tự động** (`Auto Switch`) là xong *(hoặc bấm **`[Chuyển]`** trên thẻ nếu muốn chuyển thủ công)*.
- **Môi trường Codex:** Quy trình về cơ bản tương tự — chuyển sang tab **Codex**, bấm **+ Thêm tài khoản Codex** (hoặc mở Codex để đồng bộ phiên đang dùng), thêm các tài khoản dự phòng rồi bật **Tự động** (`Auto Switch`).

---

## An toàn, Bảo mật & Bản quyền

- **Bảo mật dữ liệu cục bộ:** Toàn bộ dữ liệu phiên và OAuth tài khoản được lưu trữ an toàn ngay trên máy tính cá nhân của bạn, không gửi lên bất kỳ máy chủ bên thứ 3 nào. Kết nối mạng chỉ phục vụ kiểm tra quota với hệ thống chính thức và tự động cập nhật phiên bản mới qua GitHub Releases.
- **Tuân thủ chuẩn mực:** Cơ chế chuyển đổi tuân thủ đúng quy chuẩn được các IDEs cho phép (**Antigravity, ChatGPT app, Claude Code, ...**), không can thiệp mã nguồn của IDEs và không dùng cơ chế bọc API.
- **Bản quyền thương mại:** Copyright (c) 2026 Tam Nguyen / CheapApp. All Rights Reserved. Đây là phần mềm thương mại độc quyền (không phải mã nguồn mở hoặc phần mềm miễn phí). Xem chi tiết tại [`LICENSE`](LICENSE).
