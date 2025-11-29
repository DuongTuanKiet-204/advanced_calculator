Duong Tuan Kiet
mssv: 2224801030271
Project: Lab 3 – Advanced Calculator
Overview

Advanced Calculator là ứng dụng máy tính nâng cao được xây dựng với Flutter, gồm 3 chế độ:

Basic Calculator
Scientific Calculator
Programmer Calculator

Ứng dụng hỗ trợ tính toán biểu thức phức tạp, lưu lịch sử, điều chỉnh cài đặt, đổi theme, và bao gồm hệ thống kiểm thử đầy đủ (unit test + widget test).

lib/
 ├── providers/
 │     ├── calculator_provider.dart
 │     ├── history_provider.dart
 │     ├── settings_provider.dart
 │     └── theme_provider.dart
 │
 ├── screens/
 │     ├── calculator_screen.dart
 │     ├── settings_screen.dart
 │     └── history_screen.dart
 │
 ├── utils/
 │     ├── calculator_logic.dart
 │     ├── expression_parser.dart
 │     └── constants.dart
 │
 ├── widgets/
 │     ├── button_grid.dart
 │     ├── calculator_button.dart
 │     ├── display_area.dart
 │     └── mode_selector.dart
 │
 └── main.dart

test/
 ├── calculator_screen_test.dart
 ├── unit_test_logic.dart

1. Basic Functions
Cộng / Trừ / Nhân / Chia
CE, C
Toggle ±
Percentage %
![Basic Mode](screenshots/basic1.1.png)
![Basic Mode](screenshots/basic1.2.png)

2. Scientific Mode
 Tự động xử lý PEMDAS
 Dấu ngoặc
 Implicit multiplication (2π → 2×π)
 Hàm toán học:

sin, cos, tan (DEG/RAD)
ln, log₁₀
sqrt, x², x³, xʸ
π, e
n!
![Scientific Mode](screenshots/scientific2.1.png)
![Scientific Mode](screenshots/scientific2.2.png)
![Scientific Mode](screenshots/scientific2.3.png)
![Scientific Mode](screenshots/scientific2.4.png)
![Scientific Mode](screenshots/scientific2.5.png)
![Scientific Mode](screenshots/scientific2.6.png)

3. Programmer Mode
Binary / Octal / Decimal / Hex
Base conversion (BIN ⇆ OCT ⇆ DEC ⇆ HEX)
Input validator

Input: 255
![Programmer Mode](screenshots/programmer3.1.png)
[DEC]
Output: 255 
![Programmer Mode](screenshots/programmer3.2.png)
Chuyển → HEX
Output: FF
![Programmer Mode](screenshots/programmer3.3.png)
Chuyển → BIN
Output: 11111111
![Programmer Mode](screenshots/programmer3.4.png)

4. History System
Lưu 50 phép tính gần nhất
Tap để load lại vào input
Nút xóa toàn bộ
Lưu bằng SharedPreferences

5. Settings Screen

Theme: Light / Dark / System
![Settings](screenshots/settings5.1.png)
![Settings](screenshots/settings5.2.png)
Decimal Precision: 2–10
![Settings](screenshots/settings5.3.png)
Angle Mode
Haptic Feedback
![Settings](screenshots/settings5.3.png)
Sound
History Size
![Settings](screenshots/settings5.3.png)
Clear All History
![Settings](screenshots/settings5.3.png)

7. Animations
Nút bấm scale animation
Transition giữa các mode
Display fade-in
Error shake

8. Unit Tests
Basic arithmetic
PEMDAS
Scientific functions
Edge cases: divide by zero, sqrt(-4)