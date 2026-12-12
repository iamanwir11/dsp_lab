clc;
clear;
close;

// Thiết lập dải tần số góc rời rạc w trong đoạn [-pi, pi]
N_points = 1000;
w = linspace(-%pi, %pi, N_points);

// Biến đổi Fourier của phương trình sai phân:
// Y(w) + 0.1*exp(-j*w)*Y(w) + 0.2*exp(-j*2*w)*Y(w) = X(w)
// => H(w) = Y(w) / X(w) = 1 / [1 + 0.1*exp(-j*w) + 0.2*exp(-j*2*w)]
Den = 1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w);
H = 1 ./ Den;

// Tính phổ biên độ và phổ pha
H_mag = abs(H);
H_phase = atan(imag(H), real(H)); // Pha theo radian

// Khởi tạo cửa sổ đồ thị
f4 = figure(4);
f4.figure_name = "DSP Lab 6 - Exercise 4: Frequency Response of LTI System";
f4.background = 8; // Nền trắng

// 1. Phổ biên độ (Magnitude Response)
subplot(2, 2, 1);
plot(w, H_mag, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ biên độ: |H(\omega)|"; ...
       "|H(0)| = 1/1.3 \approx 0.7692; |H(\pm\pi)| = 1/1.1 \approx 0.9091"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Biên độ |H(\omega)|", "fontsize", 2);

// 2. Phổ biên độ theo decibel (Magnitude in dB)
subplot(2, 2, 2);
H_dB = 20 * log10(H_mag);
plot(w, H_dB, "m-", "LineWidth", 2);
xgrid(1, 1, 7);
title("Đáp ứng biên độ theo dB: 20\cdot log_{10}|H(\omega)|", "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Biên độ (dB)", "fontsize", 2);

// 3. Phổ pha (Phase Response)
subplot(2, 2, 3);
plot(w, H_phase, "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Phổ pha: \angle H(\omega) = \arctan(\frac{0.1\sin\omega + 0.2\sin 2\omega}{1 + 0.1\cos\omega + 0.2\cos 2\omega})"; ...
       "\angle H(0) = 0 rad, \angle H(\pm\pi) = 0 rad"], "fontsize", 2);
xlabel("Tần số góc \omega (rad/sample)", "fontsize", 2);
ylabel("Góc pha (rad)", "fontsize", 2);

// 4. Mô phỏng đáp ứng xung h(n) trong miền thời gian (20 mẫu đầu tiên)
subplot(2, 2, 4);
n_imp = 0:20;
delta = zeros(n_imp);
delta(1) = 1.0;
h_n = zeros(n_imp);
h_n(1) = delta(1);
h_n(2) = delta(2) - 0.1 * h_n(1);
for n_idx = 3:length(n_imp)
    h_n(n_idx) = delta(n_idx) - 0.1 * h_n(n_idx - 1) - 0.2 * h_n(n_idx - 2);
end
plot2d3(n_imp, h_n, 2); // Vẽ đồ thị dạng thân cây (stem)
plot(n_imp, h_n, "r.", "MarkerSize", 10);
xgrid(1, 1, 7);
title("Đáp ứng xung h(n) của hệ thống", "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2);
ylabel("h(n)", "fontsize", 2);
