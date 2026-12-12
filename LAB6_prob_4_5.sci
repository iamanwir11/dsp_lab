clc;
clear;
close;

// Tín hiệu tuần hoàn chu kỳ N = 8:
// x(n) = 2 + 2*cos(pi*n/4) + cos(pi*n/2) + 0.5*cos(3*pi*n/4)
N = 8;
n = 0:(N-1);
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);

// 1. Tính hệ số DTFS c_k theo công thức phân tích
k_idx = 0:(N-1);
c_k = zeros(k_idx);
for k = 1:N
    c_k(k) = (1 / N) * sum(x .* exp(-%i * 2 * %pi * (k - 1) * n / N));
end

// 2. Tính công suất toàn phần: P = sum |c_k|^2
P_harmonics = abs(c_k).^2;
P_total = sum(P_harmonics);
P_time = (1 / N) * sum(abs(x).^2);

mprintf("=== KẾT QUẢ TÍNH TOÁN PROAKIS 4.5 ===\n");
for k = 0:(N-1)
    mprintf("c_%d = %.4f (Lý thuyết: c_0=2, c_1=c_7=1, c_2=c_6=0.5, c_3=c_5=0.25, c_4=0)\n", ...
            k, abs(c_k(k+1)));
end
mprintf("Tổng công suất P = 53/8 = %.4f W\n", P_total);

f_p45 = figure(45);
f_p45.figure_name = "Proakis Problem 4.5: Discrete Harmonic Series & Power";
f_p45.background = 8;

// Đồ thị dạng sóng thời gian x(n)
subplot(2, 2, 1);
n_ext = 0:23;
x_ext = [x, x, x];
plot2d3(n_ext, x_ext, 2);
plot(n_ext, x_ext, "b.", "MarkerSize", 10);
xgrid(1, 1, 7);
title("Tín hiệu thời gian x(n) qua 3 chu kỳ (N = 8)", "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

// Phổ biên độ vạch DTFS |c_k|
subplot(2, 2, 2);
plot2d3(k_idx, abs(c_k), 5);
plot(k_idx, abs(c_k), "ro", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Phổ biên độ vạch DTFS: |c_k|"; ...
       "c_0 = 2; c_1 = c_7 = 1; c_2 = c_6 = 0.5; c_3 = c_5 = 0.25; c_4 = 0"], "fontsize", 2);
xlabel("Chỉ số hài k (0 \le k \le 7)", "fontsize", 2); ylabel("|c_k|", "fontsize", 2);

// Phổ phân bố công suất P_k = |c_k|^2
subplot(2, 2, 3);
plot2d3(k_idx, P_harmonics, 3);
plot(k_idx, P_harmonics, "go", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("Phổ mật độ công suất từng hài: |c_k|^2 (W)", "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("|c_k|^2 (W)", "fontsize", 2);

// Tỷ trọng đóng góp công suất của từng hài (%)
subplot(2, 2, 4);
P_percent = (P_harmonics / P_total) * 100;
bar(k_idx, P_percent, 0.5, "cyan");
xgrid(1, 1, 7);
title(["Tỷ trọng đóng góp công suất từng hài (%)"; ...
       msprintf("Thành phần DC (k=0) chiếm %.1f%%; Hài bậc 1 (k=1,7) chiếm %.1f%%", P_percent(1), P_percent(2)*2)], "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("Tỷ trọng (%)", "fontsize", 2);
