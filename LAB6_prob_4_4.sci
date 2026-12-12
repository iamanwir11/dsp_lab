clc;
clear;
close;

// Tín hiệu tuần hoàn chu kỳ N = 6
// x(n) = {..., 1, 0, 1, 2, 3, 2, 1, 0, 1, ...}
// Xét 1 chu kỳ từ n = 0 đến 5: x(n) = [3, 2, 1, 0, 1, 2]
N = 6;
n = 0:(N-1);
x = [3, 2, 1, 0, 1, 2];

// 1. Tính hệ số DTFS qua định nghĩa:
//    c_k = (1/N) * sum_{n=0}^{N-1} x(n) * exp(-j * 2*pi*k*n / N)
k_idx = 0:(N-1);
c_k = zeros(k_idx);
for k = 1:N
    c_k(k) = (1 / N) * sum(x .* exp(-%i * 2 * %pi * (k - 1) * n / N));
end

// 2. Tính công suất theo miền thời gian P_t:
//    P_t = (1/N) * sum_{n=0}^{N-1} |x(n)|^2
P_t = (1 / N) * sum(abs(x).^2);

// 3. Tính công suất theo miền tần số P_f:
//    P_f = sum_{k=0}^{N-1} |c_k|^2
P_f = sum(abs(c_k).^2);

// Hiển thị kết quả ra Console
mprintf("=== KẾT QUẢ TÍNH TOÁN PROAKIS 4.4 ===\n");
for k = 0:(N-1)
    mprintf("c_%d = %.4f + j(%.4f)  => |c_%d| = %.4f\n", k, real(c_k(k+1)), imag(c_k(k+1)), k, abs(c_k(k+1)));
end
mprintf("Công suất miền thời gian P_t = 19/6 = %.5f W\n", P_t);
mprintf("Công suất miền tần số    P_f = 19/6 = %.5f W\n", P_f);
mprintf("Sai số Parseval |P_t - P_f| = %.2e\n", abs(P_t - P_f));

f_p44 = figure(44);
f_p44.figure_name = "Proakis Problem 4.4: DTFS Line Spectrum & Parseval Theorem";
f_p44.background = 8;

// Đồ thị tín hiệu thời gian
subplot(2, 2, 1);
n_ext = -6:11;
x_ext = [x, x, x]; // Vẽ 3 chu kỳ tuần hoàn
plot2d3(n_ext, x_ext, 2);
plot(n_ext, x_ext, "bo", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("Tín hiệu tuần hoàn chu kỳ N = 6: x(n) = [3, 2, 1, 0, 1, 2]", "fontsize", 2);
xlabel("Chỉ số mẫu n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

// Phổ biên độ vạch DTFS
subplot(2, 2, 2);
plot2d3(k_idx, abs(c_k), 5);
plot(k_idx, abs(c_k), "ro", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Phổ biên độ DTFS: |c_k|"; ...
       "c_0 = 1.5; c_1 = c_5 = 2/3; c_2 = c_4 = 0; c_3 = 1/6"], "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("|c_k|", "fontsize", 2);

// Phổ phân bố công suất từng hài
subplot(2, 2, 3);
plot2d3(k_idx, abs(c_k).^2, 3);
plot(k_idx, abs(c_k).^2, "go", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("Phân bố công suất từng hài: |c_k|^2 (W)", "fontsize", 2);
xlabel("Chỉ số hài k", "fontsize", 2); ylabel("|c_k|^2", "fontsize", 2);

// Biểu đồ thanh đối chiếu định lý Parseval
subplot(2, 2, 4);
bar([1, 2], [P_t, P_f], 0.4, "blue");
xgrid(1, 1, 7);
title(msprintf("Nghiệm đúng định lý Parseval: P_t = P_f = %.4f W", P_t), "fontsize", 2);
xlabel("1: Miền thời gian P_t  |  2: Miền tần số P_f", "fontsize", 2);
ylabel("Công suất (W)", "fontsize", 2);
