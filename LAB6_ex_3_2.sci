clc;
clear;
close;

// Thiết lập dải tần số góc rời rạc w trong đoạn [-pi, pi]
N_points = 1000;
w = linspace(-%pi, %pi, N_points);

// Biểu thức biến đổi Fourier thời gian rời rạc (DTFT):
// x_2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// X_2(w) = 1 + exp(-j*w) + exp(-j*2*w) + exp(-j*3*w)
// Dạng rút gọn: X_2(w) = exp(-j * 1.5 * w) * [sin(2*w) / sin(w/2)]
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);

// Tính phổ biên độ và phổ pha
X2_mag = abs(X2);
X2_phase = atan(imag(X2), real(X2)); // Pha chính chuẩn [-pi, pi]

// Khởi tạo cửa sổ đồ thị
f3_2 = figure(32);
f3_2.figure_name = "DSP Lab 6 - Exercise 3.2: Spectrum of 4-point Rectangular Pulse";
f3_2.background = 8; // Nền trắng

// 1. Vẽ phổ biên độ (Amplitude Spectrum)
subplot(2, 1, 1);
plot(w, X2_mag, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ biên độ: |X_2(\omega)| = | \sin(2\omega) / \sin(\omega/2) |"; ...
       "Cực đại chính tại \omega = 0: |X_2(0)| = 4; Các điểm không tại \omega = \pm\pi/2, \pm\pi"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Biên độ |X_2(\omega)|", "fontsize", 2);

// 2. Vẽ phổ pha (Phase Spectrum)
subplot(2, 1, 2);
plot(w, X2_phase, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ pha: \angle X_2(\omega) = -1.5\omega + k\pi"; ...
       "Đặc tính pha tuyến tính từng đoạn với độ dốc -1.5 (trễ nhóm \tau_g = 1.5 mẫu)"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Góc pha (rad)", "fontsize", 2);
