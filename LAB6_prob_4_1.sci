clc;
clear;
close;

// Tín hiệu tuần hoàn chu kỳ T_p: x_a(t) = A * sin(pi*t/T_p) với 0 <= t <= T_p
// Hệ số chuỗi Fourier lý thuyết:
// c_k = 2*A / [pi * (1 - 4*k^2)]
A = 2.0;
Tp = 1.0;
k_vec = -8:8;

c_k = zeros(k_vec);
for idx = 1:length(k_vec)
    k = k_vec(idx);
    c_k(idx) = 2 * A / (%pi * (1 - 4 * k^2));
end

// Mật độ công suất PSD: P_k = |c_k|^2
P_k = abs(c_k).^2;

// Tính tổng công suất qua 17 hài đầu
P_sum_harmonics = sum(P_k);
P_total_theory = A^2 / 2; // Công suất trung bình lý thuyết = 2 W

f_p41 = figure(41);
f_p41.figure_name = "Proakis Problem 4.1: Fourier Series & Power Spectral Density";
f_p41.background = 8;

// 1. Phổ biên độ vạch |c_k|
subplot(2, 2, 1);
plot2d3(k_vec, abs(c_k), 2);
plot(k_vec, abs(c_k), "bo", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Phổ biên độ chuỗi Fourier: |c_k| = \frac{2A}{\pi |1 - 4k^2|}"; ...
       "Hài cơ bản c_0 = 4/\pi \approx 1.273; c_{\pm 1} = -4/(3\pi) \approx -0.424"], "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("|c_k|", "fontsize", 2);

// 2. Phổ pha \angle c_k
subplot(2, 2, 2);
c_k_phase = zeros(k_vec);
for idx = 1:length(k_vec)
    if c_k(idx) < 0 then
        c_k_phase(idx) = %pi; // Pha pi khi hệ số âm
    else
        c_k_phase(idx) = 0.0;
    end
end
plot2d3(k_vec, c_k_phase, 5);
plot(k_vec, c_k_phase, "ro", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("Phổ pha chuỗi Fourier: \angle c_k (rad)", "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("\angle c_k (rad)", "fontsize", 2);

// 3. Phổ mật độ công suất (PSD)
subplot(2, 2, 3);
plot2d3(k_vec, P_k, 3);
plot(k_vec, P_k, "go", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Phổ mật độ công suất PSD: P_k = |c_k|^2"; ...
       "P_0 \approx 1.621 W chiếm 81% tổng công suất"], "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("P_k (W)", "fontsize", 2);

// 4. Đối chiếu định lý Parseval
subplot(2, 2, 4);
t_cont = linspace(0, 3*Tp, 1000);
x_t = abs(A * sin(%pi * t_cont / Tp)); // Chỉnh lưu toàn kỳ
plot(t_cont, x_t, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title(["Tín hiệu thời gian tuần hoàn x_a(t)"; ...
       msprintf("Parseval: P_{tong} = %.4f W; Tong cac hai k=-8..8: %.4f W", P_total_theory, P_sum_harmonics)], "fontsize", 2);
xlabel("Thời gian t (s)", "fontsize", 2); ylabel("x_a(t)", "fontsize", 2);
