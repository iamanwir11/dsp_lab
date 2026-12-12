clc;
clear;
close;

// Thiết lập dải tần số góc rời rạc w trong đoạn [-pi, pi]
N_points = 1000;
w = linspace(-%pi, %pi, N_points);

// 1. Biến đổi Fourier của đáp ứng xung: H(w) = 1 + exp(-j*w)
H = 1 + exp(-%i * w);

// 2. Biến đổi Fourier của ngõ vào: X(w) = 1 / (1 - 0.5*exp(-j*w))
X = 1 ./ (1 - 0.5 * exp(-%i * w));

// 3. Biến đổi Fourier của ngõ ra theo định lý tích chập:
//    Y(w) = X(w) * H(w) = (1 + exp(-j*w)) / (1 - 0.5*exp(-j*w))
Y = X .* H;

// Tính phổ biên độ và phổ pha
H_mag = abs(H);      H_phase = atan(imag(H), real(H));
X_mag = abs(X);      X_phase = atan(imag(X), real(X));
Y_mag = abs(Y);      Y_phase = atan(imag(Y), real(Y));

// Khởi tạo cửa sổ đồ thị
f5 = figure(5);
f5.figure_name = "DSP Lab 6 - Exercise 5: System Output Analysis via DTFT";
f5.background = 8; // Nền trắng

// Vẽ so sánh phổ biên độ
subplot(2, 2, 1);
plot(w, X_mag, "b-", "LineWidth", 1.5);
plot(w, H_mag, "g--", "LineWidth", 1.5);
plot(w, Y_mag, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title("So sánh phổ biên độ: |Y(\omega)| = |X(\omega)| \cdot |H(\omega)|", "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Biên độ", "fontsize", 2);
legend(["Ngõ vào |X(\omega)|", "Hệ thống |H(\omega)|", "Ngõ ra |Y(\omega)|"]);

// Vẽ so sánh phổ pha
subplot(2, 2, 2);
plot(w, X_phase, "b-", "LineWidth", 1.5);
plot(w, H_phase, "g--", "LineWidth", 1.5);
plot(w, Y_phase, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title("So sánh phổ pha: \angle Y(\omega) = \angle X(\omega) + \angle H(\omega)", "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Góc pha (rad)", "fontsize", 2);
legend(["Pha ngõ vào \angle X", "Pha hệ thống \angle H", "Pha ngõ ra \angle Y"]);

// Vẽ phổ biên độ chi tiết ngõ ra |Y(w)|
subplot(2, 2, 3);
plot(w, Y_mag, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ biên độ ngõ ra: |Y(\omega)| = 2\cos(\omega/2) / \sqrt{1.25 - \cos(\omega)}"; ...
       "|Y(0)| = 4.0; Triệt tiêu hoàn toàn tại \omega = \pm\pi: |Y(\pm\pi)| = 0"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("|Y(\omega)|", "fontsize", 2);

// Mô phỏng tín hiệu miền thời gian: y(n) = delta(n) + 3*(0.5)^n * u(n-1)
subplot(2, 2, 4);
n_vec = 0:12;
y_theory = zeros(n_vec);
for idx = 1:length(n_vec)
    n_val = n_vec(idx);
    if n_val == 0 then
        y_theory(idx) = 1.0;
    else
        y_theory(idx) = 3.0 * (0.5)^n_val;
    end
end
plot2d3(n_vec, y_theory, 5); // Đồ thị dạng thân cây (màu đỏ)
plot(n_vec, y_theory, "ro", "MarkerSize", 8, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Tín hiệu ngõ ra miền thời gian y(n) = \mathcal{F}^{-1}\{Y(\omega)\}"; ...
       "y(0) = 1, y(1) = 1.5, y(2) = 0.75, y(3) = 0.375, ..."], "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2);
ylabel("y(n)", "fontsize", 2);
