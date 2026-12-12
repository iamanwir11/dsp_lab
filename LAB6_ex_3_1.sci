clc;
clear;
close;

// Thiết lập dải tần số góc rời rạc w trong đoạn [-pi, pi]
N_points = 1000;
w = linspace(-%pi, %pi, N_points);

// Biểu thức biến đổi Fourier thời gian rời rạc (DTFT):
// x_1(n) = (0.1)^n * u(n)
// X_1(w) = sum_{n=0}^{inf} (0.1)^n * exp(-j*w*n) = 1 / (1 - 0.1 * exp(-j*w))
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

// Tính phổ biên độ và phổ pha
X1_mag = abs(X1);
X1_phase = atan(imag(X1), real(X1)); // Pha tính theo radian

// Khởi tạo cửa sổ đồ thị
f3_1 = figure(31);
f3_1.figure_name = "DSP Lab 6 - Exercise 3.1: Spectrum of x_1(n) = (0.1)^n u(n)";
f3_1.background = 8; // Nền trắng

// 1. Vẽ phổ biên độ (Amplitude Spectrum)
subplot(2, 1, 1);
plot(w, X1_mag, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ biên độ: |X_1(\omega)| = 1 / \sqrt{1.01 - 0.2\cos(\omega)}"; ...
       "Cực đại tại \omega = 0: |X_1(0)| \approx 1.111; Cực tiểu tại \omega = \pm\pi: |X_1(\pm\pi)| \approx 0.909"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Biên độ |X_1(\omega)|", "fontsize", 2);

// 2. Vẽ phổ pha (Phase Spectrum)
subplot(2, 1, 2);
plot(w, X1_phase, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ pha: \angle X_1(\omega) = -\arctan(\frac{0.1\sin(\omega)}{1 - 0.1\cos(\omega)})"; ...
       "Hàm pha lẻ, phản đối xứng qua gốc tọa độ"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Góc pha (rad)", "fontsize", 2);
