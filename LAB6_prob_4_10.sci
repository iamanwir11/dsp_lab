clc;
clear;
close;

// -------------------------------------------------------------------------
// Câu (a): Bộ lọc chắn dải lý tưởng (Bandstop filter)
// X(w) = 1 khi w_0 <= |w| <= pi; X(w) = 0 khi |w| < w_0 (chọn w_0 = pi/3)
// IDTFT lý thuyết: x(n) = delta(n) - sin(w_0 * n) / (pi * n)
// -------------------------------------------------------------------------
w0 = %pi / 3;
n_vec = -15:15;
x_a = zeros(n_vec);
for idx = 1:length(n_vec)
    n_val = n_vec(idx);
    if n_val == 0 then
        x_a(idx) = 1.0 - w0 / %pi; // x(0) = 1 - 1/3 = 2/3
    else
        x_a(idx) = -sin(w0 * n_val) / (%pi * n_val);
    end
end

// -------------------------------------------------------------------------
// Câu (b): Phổ X(w) = cos^2(w) = 0.25*exp(j*2*w) + 0.5 + 0.25*exp(-j*2*w)
// IDTFT lý thuyết: x(n) = 0.25*delta(n+2) + 0.5*delta(n) + 0.25*delta(n-2)
// -------------------------------------------------------------------------
n_b = -5:5;
x_b = zeros(n_b);
for idx = 1:length(n_b)
    n_val = n_b(idx);
    if n_val == -2 then
        x_b(idx) = 0.25;
    elseif n_val == 0 then
        x_b(idx) = 0.50;
    elseif n_val == 2 then
        x_b(idx) = 0.25;
    end
end

// -------------------------------------------------------------------------
// Câu (c): Bộ lọc thông dải lý tưởng (Bandpass filter)
// X(w) = 1 khi w0 - dw/2 <= |w| <= w0 + dw/2 (chọn w0 = pi/2, dw = pi/4)
// IDTFT: x(n) = 2 * sin(dw*n/2) * cos(w0*n) / (pi*n), với x(0) = dw/pi
// -------------------------------------------------------------------------
w0_bp = %pi / 2;
dw_bp = %pi / 4;
x_c = zeros(n_vec);
for idx = 1:length(n_vec)
    n_val = n_vec(idx);
    if n_val == 0 then
        x_c(idx) = dw_bp / %pi;
    else
        x_c(idx) = 2 * sin(dw_bp * n_val / 2) * cos(w0_bp * n_val) / (%pi * n_val);
    end
end

// -------------------------------------------------------------------------
// Câu (d): Tín hiệu phổ bậc thang Hình P4.10
// x(0) = 7/8; x(n) = [sin(pi*n/8) + sin(3*pi*n/8) - sin(6*pi*n/8) - sin(7*pi*n/8)] / (pi*n)
// -------------------------------------------------------------------------
x_d = zeros(n_vec);
for idx = 1:length(n_vec)
    n_val = n_vec(idx);
    if n_val == 0 then
        x_d(idx) = 7 / 8;
    else
        x_d(idx) = (sin(%pi*n_val/8) + sin(3*%pi*n_val/8) - sin(6*%pi*n_val/8) - sin(7*%pi*n_val/8)) / (%pi * n_val);
    end
end

// Khởi tạo đồ thị
f_p410 = figure(410);
f_p410.figure_name = "Proakis Problem 4.10: Inverse DTFT Reconstruction";
f_p410.background = 8;

// Phổ X(w) câu (a)
subplot(4, 2, 1);
w = linspace(-%pi, %pi, 1000);
X_ideal = double(abs(w) >= w0);
plot(w, X_ideal, "b-", "LineWidth", 2);
xgrid(1, 1, 7);
title("(a) Phổ thông cao lý tưởng: X(\omega) = 1 khi |\omega| > \pi/3", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("X(\omega)", "fontsize", 2);

// Tín hiệu thời gian x(n) câu (a)
subplot(4, 2, 2);
plot2d3(n_vec, x_a, 5);
plot(n_vec, x_a, "ro", "MarkerSize", 4, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("(a) x(n) = \delta(n) - \sin(\omega_0 n)/(\pi n)", "fontsize", 2);
xlabel("n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

// Phổ X(w) = cos^2(w) câu (b)
subplot(4, 2, 3);
X_cos2 = cos(w).^2;
plot(w, X_cos2, "m-", "LineWidth", 2);
xgrid(1, 1, 7);
title("(b) Phổ X(\omega) = \cos^2(\omega)", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("X(\omega)", "fontsize", 2);

// Tín hiệu thời gian x(n) câu (b)
subplot(4, 2, 4);
plot2d3(n_b, x_b, 3);
plot(n_b, x_b, "go", "MarkerSize", 5, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("(b) x(-2)=0.25, x(0)=0.5, x(2)=0.25", "fontsize", 2);
xlabel("n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

// Phổ X(w) câu (c)
subplot(4, 2, 5);
X_bp = double((abs(w) >= (w0_bp - dw_bp/2)) & (abs(w) <= (w0_bp + dw_bp/2)));
plot(w, X_bp, "c-", "LineWidth", 2);
xgrid(1, 1, 7);
title("(c) Phổ thông dải lý tưởng (\omega_0=\pi/2, \delta\omega=\pi/4)", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("X(\omega)", "fontsize", 2);

// Tín hiệu thời gian x(n) câu (c)
subplot(4, 2, 6);
plot2d3(n_vec, x_c, 2);
plot(n_vec, x_c, "bo", "MarkerSize", 4, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("(c) x(n) = 2\sin(\delta\omega n/2)\cos(\omega_0 n)/(\pi n)", "fontsize", 2);
xlabel("n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);

// Phổ X(w) câu (d)
subplot(4, 2, 7);
aw = abs(w);
X_d = 2*double(aw < %pi/8) + 1*double(aw >= %pi/8 & aw < 3*%pi/8) + ...
      1*double(aw >= 6*%pi/8 & aw < 7*%pi/8) + 2*double(aw >= 7*%pi/8);
plot(w, X_d, "k-", "LineWidth", 2);
xgrid(1, 1, 7);
title("(d) Phổ bậc thang Hình P4.10", "fontsize", 2);
xlabel("\omega (rad)", "fontsize", 2); ylabel("X(\omega)", "fontsize", 2);

// Tín hiệu thời gian x(n) câu (d)
subplot(4, 2, 8);
plot2d3(n_vec, x_d, 6);
plot(n_vec, x_d, "mo", "MarkerSize", 4, "LineWidth", 1.5);
xgrid(1, 1, 7);
title("(d) Tín hiệu x(n) khôi phục từ Hình P4.10", "fontsize", 2);
xlabel("n", "fontsize", 2); ylabel("x(n)", "fontsize", 2);
