# cmp_sort4_ip – Đề tài 9
Hoàng Anh Tú · DT070154 · Thiết kế hệ thống nhúng

Mạng 5 khối so sánh đổi chỗ qua 3 tầng sắp xếp tăng dần 4 số nguyên không dấu 16 bit. Ví dụ 25, 8, 40, 12 → 8, 12, 25, 40.

## Mô phỏng không cần kit
1. Tải cả kho về đường dẫn ngắn. Giữ Vivado và Mo_phong cùng cấp.
2. Mở Vivado/sort9.xpr bằng Vivado 2019.2. Cài board files Arty A7-35 nếu cần.
3. Chọn Run Simulation → Run Behavioral Simulation với top tb_cmp_sort4_ip. Chọn Run All để xem PASS: 5142 tests.
4. Để chạy cả ba testbench, chỉnh biến V trong Mo_phong/run.bat theo thư mục bin của Vivado rồi chạy tệp này.

## Chạy trên Arty A7-35T
Nạp Vivado_Vitis/sort9.bit bằng Vivado Hardware Manager. Dùng Vitis 2019.2 và Vivado_Vitis/sort9.xsa để tạo nền tảng MicroBlaze standalone. Chạy Vitis9/sortdemo/Debug/sortdemo.elf trong Vivado_Vitis hoặc tạo ứng dụng từ main.c. Vitis9 chỉ chứa các tệp đã chọn.

Mở UART 115200 baud, 8N1, tắt Local Echo. Nhập lần lượt bốn số từ 0 đến 65535 và nhấn Enter sau mỗi số. Kết quả gồm dãy đã sắp xếp, MIN, MAX và PASS hoặc FAIL.

## Tài liệu
- Bao_cao chứa báo cáo PDF.
- Ket_qua chứa báo cáo tài nguyên, thời gian và nhật ký UART.
- Mo_phong/result*.log lưu kết quả các lần mô phỏng trước.
