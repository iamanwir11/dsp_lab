clc;
clear;
close;

// -------------------------------------------------------------------------
// 1. Khảo sát tín hiệu 1: Xung tam giác đối xứng
//    x_1(t) = 1 - |t|/tau khi |t| <= tau; 0 khi |t| > tau
//    Biến đổi Fourier lý thuyết: X_1(F) = tau * sinc^2(F * tau)
// -------------------------------------------------------------------------
tau = 2.0; // Độ rộng bán kỳ xung tam giác
F = linspace(-3, 3, 2000); // Tần số Hertz [-3, 3]

// Tính biến đổi Fourier lý thuyết
// sinc(u) = sin(pi*u)/(pi*u)
X1_theory = zeros(F);
for k = 1:length(F)
    if abs(F(k)) < 1e-7 then
        X1_theory(k) = tau;
    else
        X1_theory(k) = tau * (sin(%pi * F(k) * tau) / (%pi * F(k) * tau))^2;
    end
end

f1 = figure(1);
f1.figure_name = "DSP Lab 6 - Exercise 1: Continuous-Time Fourier Transform";
f1.background = 8; // Nền trắng

subplot(2, 2, 1);
t = linspace(-4, 4, 1000);
x1_t = zeros(t);
for k = 1:length(t)
    if abs(t(k)) <= tau then
        x1_t(k) = 1 - abs(t(k))/tau;
    end
end
plot(t, x1_t, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title("Tín hiệu miền thời gian: $x_1(t)$ (Xung tam giác $\tau = 2$)", "fontsize", 2);
xlabel("Thời gian $t$ (s)", "fontsize", 2);
ylabel("$x_1(t)$", "fontsize", 2);

subplot(2, 2, 2);
plot(F, abs(X1_theory), "r-", "LineWidth", 2);
xgrid(1, 1, 7);
title("Phổ biên độ: $|X_1(F)| = \tau \cdot \mathrm{sinc}^2(F\tau)$", "fontsize", 2);
xlabel("Tần số $F$ (Hz)", "fontsize", 2);
ylabel("$|X_1(F)|$", "fontsize", 2);

// -------------------------------------------------------------------------
// 2. Khảo sát tín hiệu 2: Sóng điều hòa phức
//    x_2(t) = exp(j * omega_0 * t)
//    Biến đổi Fourier theo tần số F: X_2(F) = delta(F - F_0)
// -------------------------------------------------------------------------
subplot(2, 2, 3);
t2 = linspace(0, 2, 1000);
f0 = 5; // f0 = 5 Hz
omega_0 = 2 * %pi * f0; // omega_0 = 10*pi rad/s
x2_real = cos(omega_0 * t2);
x2_imag = sin(omega_0 * t2);
plot(t2, x2_real, "b-", "LineWidth", 1.5);
plot(t2, x2_imag, "g--", "LineWidth", 1.5);
xgrid(1, 1, 7);
title("$x_2(t) = e^{j\omega_0 t}$ ($\omega_0 = 10\pi\text{ rad/s}, f_0 = 5\text{ Hz}$)", "fontsize", 2);
xlabel("Thời gian $t$ (s)", "fontsize", 2);
ylabel("Biên độ", "fontsize", 2);
legend(["Phần thực: $\cos(\omega_0 t)$", "Phần ảo: $\sin(\omega_0 t)$"]);

subplot(2, 2, 4);
F_axis = linspace(0, 10, 500);
plot(F_axis, zeros(F_axis), "r-", "LineWidth", 1.5); // Vẽ đường nền y = 0
plot([f0, f0], [0, 1], "r-", "LineWidth", 3); // Xung Dirac tại F0 = 5 Hz, trọng số = 1
plot(f0, 1, "r^", "MarkerSize", 8, "LineWidth", 2); // Mũi tên đỉnh xung Dirac
xgrid(1, 1, 7);
a = gca();
a.data_bounds = [0, -0.1; 10, 1.3]; // Mở rộng trục tung để thấy rõ đỉnh xung tại y = 1
title("Phổ Fourier suy rộng: $X_2(F) = \delta(F - F_0)$", "fontsize", 2);
xlabel("Tần số $F$ (Hz)", "fontsize", 2);
ylabel("Trọng số xung $|X_2(F)|$", "fontsize", 2);
