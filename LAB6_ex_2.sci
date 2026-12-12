clc;
clear;
close;

// Dải tần số góc rời rạc [-pi, pi]
omega = linspace(-%pi, %pi, 1000);

// -------------------------------------------------------------------------
// 1. Tín hiệu x_1(n) = u(n) - u(n-6) (Xung chữ nhật độ dài 6)
//    X_1(w) = exp(-j*2.5*w) * sin(3*w) / sin(w/2)
// -------------------------------------------------------------------------
X1_num = sin(3 * omega);
X1_den = sin(omega / 2);
X1_mag = zeros(omega);
for k = 1:length(omega)
    if abs(omega(k)) < 1e-7 then
        X1_mag(k) = 6.0;
    else
        X1_mag(k) = abs(sin(3 * omega(k)) / sin(omega(k) / 2));
    end
end

// -------------------------------------------------------------------------
// 2. Tín hiệu x_2(n) = 2^n * u(-n) (Dãy phản nhân quả)
//    X_2(w) = 2 / (2 - exp(j*w))
// -------------------------------------------------------------------------
X2 = 2 ./ (2 - exp(%i * omega));
X2_mag = abs(X2);

// -------------------------------------------------------------------------
// 3. Tín hiệu x_3(n) = (1/4)^n * u(n+4)
//    X_3(w) = 256 * exp(j*4*w) / (1 - 0.25*exp(-j*w))
// -------------------------------------------------------------------------
X3 = (256 * exp(%i * 4 * omega)) ./ (1 - 0.25 * exp(-%i * omega));
X3_mag = abs(X3);

// -------------------------------------------------------------------------
// 4. Tín hiệu x_4(n) = 2 - 0.5*n khi |n| <= 4
// -------------------------------------------------------------------------
n4 = -4:4;
x4 = 2 - 0.5 * n4;
X4 = zeros(omega);
for k = 1:length(omega)
    X4(k) = sum(x4 .* exp(-%i * omega(k) * n4));
end
X4_mag = abs(X4);

// -------------------------------------------------------------------------
// 5. Tín hiệu x_5(n) = a^n * sin(w_0 * n) * u(n) (|a| < 1)
//    Chọn a = 0.8, w_0 = pi/4
// -------------------------------------------------------------------------
a_val = 0.8;
w0_val = %pi / 4;
X5 = (a_val * sin(w0_val) * exp(-%i * omega)) ./ ...
     (1 - 2 * a_val * cos(w0_val) * exp(-%i * omega) + a_val^2 * exp(-%i * 2 * omega));
X5_mag = abs(X5);

// Khởi tạo cửa sổ đồ thị
f2 = figure(2);
f2.figure_name = "DSP Lab 6 - Exercise 2: DTFT Magnitude Spectrums";
f2.background = 8;

subplot(3, 2, 1);
plot(omega, X1_mag, "b-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("x_1(n) = u(n) - u(n-6): |X_1(\omega)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 2);
plot(omega, X2_mag, "r-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("x_2(n) = 2^n u(-n): |X_2(\omega)| = 2/\sqrt{5 - 4cos(\omega)}", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 3);
plot(omega, X3_mag, "g-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("x_3(n) = (1/4)^n u(n+4): |X_3(\omega)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 4);
plot(omega, X4_mag, "m-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("x_4(n) = (2 - 0.5n), |n|\le 4: |X_4(\omega)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);

subplot(3, 2, 5);
plot(omega, X5_mag, "k-", "LineWidth", 1.8);
xgrid(1, 1, 7);
title("x_5(n) = 0.8^n sin(\pi n/4) u(n): |X_5(\omega)|", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("Biên độ", "fontsize", 2);
