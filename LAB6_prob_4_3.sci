clc;
clear;
close;

// Tham số: Bán kỳ xung tau = 1 s, Chu kỳ tuần hoàn T_p = 4 s (Tp >= 2*tau)
tau = 1.0;
Tp = 4.0;
F_cont = linspace(-3, 3, 2000);

// 1. Biến đổi Fourier của xung tam giác đơn lẻ:
//    X_a(F) = tau * [sin(pi*F*tau) / (pi*F*tau)]^2 = tau * sinc^2(F*tau)
Xa = zeros(F_cont);
for idx = 1:length(F_cont)
    f_val = F_cont(idx);
    if abs(f_val) < 1e-7 then
        Xa(idx) = tau;
    else
        Xa(idx) = tau * (sin(%pi * f_val * tau) / (%pi * f_val * tau))^2;
    end
end

// 2. Hệ số chuỗi Fourier của sóng tam giác tuần hoàn:
//    c_k = (tau / T_p) * [sin(pi*k*tau / T_p) / (pi*k*tau / T_p)]^2
//    Quan hệ: c_k = (1 / T_p) * X_a(k / T_p)
k_harmonics = -12:12;
F_k = k_harmonics / Tp; // Tần số của từng vạch hài
c_k = zeros(k_harmonics);
for idx = 1:length(k_harmonics)
    k_val = k_harmonics(idx);
    if k_val == 0 then
        c_k(idx) = tau / Tp;
    else
        arg_val = %pi * k_val * tau / Tp;
        c_k(idx) = (tau / Tp) * (sin(arg_val) / arg_val)^2;
    end
end

f_p43 = figure(43);
f_p43.figure_name = "Proakis Problem 4.3: Pulse Spectrum vs Periodic Line Spectrum";
f_p43.background = 8;

// Đồ thị phủ chồng (Envelope vs Discrete Lines)
subplot(2, 1, 1);
plot(F_cont, Xa / Tp, "b-", "LineWidth", 2); // Đường bao bao gồm hệ số tỷ lệ 1/Tp
plot2d3(F_k, c_k, 5); // Các vạch phổ chuỗi Fourier c_k
plot(F_k, c_k, "ro", "MarkerSize", 6, "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Đối chiếu biến đổi Fourier và chuỗi Fourier: c_k = \frac{1}{T_p} X_a(k / T_p)"; ...
       "Đường cong xanh: \frac{1}{T_p}X_a(F) (đường bao liên tục); Vạch đỏ: Hệ số chuỗi Fourier c_k"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2);
ylabel("Biên độ phổ", "fontsize", 2);
legend(["Đường bao: (1/T_p) X_a(F)", "Hệ số Fourier c_k"]);

// Đồ thị dạng logarit biểu diễn các búp sóng phụ
subplot(2, 1, 2);
plot(F_cont, 20*log10(abs(Xa) / max(abs(Xa)) + 1e-6), "b-", "LineWidth", 1.5);
xgrid(1, 1, 7);
title(["Phổ biên độ chuẩn hóa theo thang Decibel: 20\cdot log_{10}|X_a(F)/X_a(0)|"; ...
       "Điểm triệt tiêu đầu tiên tại F = \pm 1/\tau = \pm 1.0 Hz; Độ suy giảm búp phụ thứ nhất \approx -26.5 dB"], "fontsize", 2);
xlabel("Tần số F (Hz)", "fontsize", 2);
ylabel("Biên độ (dB)", "fontsize", 2);
